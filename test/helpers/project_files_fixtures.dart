import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/storage/upload_source.dart';
import 'package:yougc/design_system/components/timed_player.dart';

import 'f2_fixtures.dart';
import 'f4_fixtures.dart';
import 'fakes.dart';
import 'pump_yougc.dart';

/// Lecteur factice : un bouton qui « avance » à 12 s et l'enregistrement des
/// déplacements demandés (le vrai lecteur a besoin d'une plateforme).
class StubPlayer extends StatefulWidget {
  const new({
    required this.url,
    required this.handle,
    required this.seeks,
    super.key,
  });

  final String url;
  final PlaybackHandle handle;
  final List<Duration> seeks;

  @override
  State<StubPlayer> createState() => _StubPlayerState();
}

class _StubPlayerState extends State<StubPlayer> {
  @override
  void initState() {
    super.initState();
    widget.handle.seekRequest.addListener(_onSeek);
  }

  void _onSeek() {
    final target = widget.handle.seekRequest.value;
    if (target == null) return;
    widget.seeks.add(target);
    widget.handle.seekRequest.value = null;
  }

  @override
  void dispose() {
    widget.handle.seekRequest.removeListener(_onSeek);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text('lecteur ${widget.url}'),
      TextButton(
        onPressed: () =>
            widget.handle.position.value = const Duration(seconds: 12),
        child: const Text('Avancer à 12 s'),
      ),
    ],
  );
}

/// Remplace le lecteur réel par [StubPlayer] ; [seeks] reçoit les déplacements.
Override stubPlayer(List<Duration> seeks) =>
    timedPlayerBuilderProvider.overrideWithValue(
      (context, {required url, required handle, required audioOnly}) =>
          StubPlayer(url: url, handle: handle, seeks: seeks),
    );

/// Un fichier à envoyer, déjà en mémoire.
UploadSource sampleUpload(String name, {String? contentType}) =>
    UploadSource.fromBytes(
      name,
      Uint8List.fromList(List.filled(2048, 7)),
      contentType: contentType,
    );

/// Backend des fichiers de projet de la réservation `bk1`, avec état en mémoire.
class FakeProjectFilesBackend {
  new(this.server) {
    server
      ..on('GET /api/v1/bookings/bk1', (_) {
        return jsonResponse(
          200,
          bookingJson(
            'bk1',
            status: 'CONFIRMED',
            members: [memberJson('m1', invite: 'ACCEPTED')],
          ),
        );
      })
      ..on(
        'GET /api/v1/bookings/bk1/project/files',
        (_) =>
            listFailure ??
            jsonResponse(200, [for (final f in files) _fileView(f)]),
      )
      ..on('POST /api/v1/bookings/bk1/project/files/presign', (r) {
        presigns.add(server.bodyOf(r));
        final key = 'bookings/bk1/project/u1/up${presigns.length}.mp4';
        return jsonResponse(200, {
          'uploadUrl': 'https://storage.test/yougc/$key?sig=1',
          'method': 'PUT',
          'headers': {'Content-Type': 'video/mp4'},
          'storageKey': key,
          'expiresAt': '2026-12-12T11:00:00Z',
        });
      })
      ..on('PUT https://storage.test/yougc/bookings/bk1/project/*', (r) {
        puts.add(r);
        return jsonResponse(200, null);
      })
      ..on('POST /api/v1/bookings/bk1/project/files', (r) {
        final body = server.bodyOf(r);
        calls.add(('create', body));
        if (writeFailure != null) return writeFailure!;
        final f = _File('f${files.length + 1}', body['name'] as String)
          ..addVersion(note: body['note'] as String?);
        files.add(f);
        return jsonResponse(201, _fileView(f));
      });
    for (var n = 1; n <= 4; n++) {
      final fid = 'f$n';
      final base = 'bk1/project/files/$fid';
      server
        ..on('GET /api/v1/bookings/$base/versions', (_) {
          final f = _byId(fid);
          return f == null
              ? problem(404, 'RESOURCE_NOT_FOUND')
              : jsonResponse(200, [
                  for (final v in f.versions.reversed) _versionView(v),
                ]);
        })
        ..on('POST /api/v1/bookings/$base/versions', (r) {
          final body = server.bodyOf(r);
          calls.add(('addVersion', body));
          if (writeFailure != null) return writeFailure!;
          final v = _byId(fid)!.addVersion(note: body['note'] as String?);
          return jsonResponse(201, _versionView(v));
        })
        ..on('DELETE /api/v1/bookings/$base', (_) {
          calls.add(('delete', {'id': fid}));
          files.removeWhere((f) => f.id == fid);
          return jsonResponse(204, null);
        });
      for (var v = 1; v <= 6; v++) {
        final vid = '${fid}v$v';
        server.on('DELETE /api/v1/bookings/$base/versions/$vid', (_) {
          calls.add(('deleteVersion', {'id': vid}));
          if (writeFailure != null) return writeFailure!;
          final f = _byId(fid);
          if (f == null || f.versions.length < 2) {
            return problem(409, 'LAST_VERSION');
          }
          f.versions.removeWhere((x) => x.id == vid);
          commentsByVersion.remove(vid);
          return jsonResponse(204, null);
        });
        final vbase = '$base/versions/$vid/comments';
        server
          ..on(
            'GET /api/v1/bookings/$vbase',
            (_) => jsonResponse(200, [
              for (final c in _comments(vid)) _commentView(c),
            ]),
          )
          ..on('POST /api/v1/bookings/$vbase', (r) {
            final body = server.bodyOf(r);
            calls.add(('comment', body));
            if (writeFailure != null) return writeFailure!;
            final c =
                _Comment(
                    'c${++commentSeq}',
                    vid,
                    body['message'] as String,
                    body['timecodeMs'] as int?,
                  )
                  ..pageNumber = body['pageNumber'] as int?
                  ..pinX = body['pinX'] as int?
                  ..pinY = body['pinY'] as int?;
            commentsByVersion.putIfAbsent(vid, () => []).add(c);
            return jsonResponse(201, _commentView(c));
          });
        for (var c = 1; c <= 6; c++) {
          final cid = 'c$c';
          server
            ..on('POST /api/v1/bookings/$vbase/$cid/resolve', (_) {
              calls.add(('resolve', {'id': cid}));
              _comment(vid, cid).resolved = true;
              return jsonResponse(200, _commentView(_comment(vid, cid)));
            })
            ..on('POST /api/v1/bookings/$vbase/$cid/reopen', (_) {
              calls.add(('reopen', {'id': cid}));
              _comment(vid, cid).resolved = false;
              return jsonResponse(200, _commentView(_comment(vid, cid)));
            })
            ..on('DELETE /api/v1/bookings/$vbase/$cid', (_) {
              calls.add(('deleteComment', {'id': cid}));
              commentsByVersion[vid]?.removeWhere((x) => x.id == cid);
              return jsonResponse(204, null);
            });
        }
      }
    }
  }

  final FakeServer server;
  final files = <_File>[];
  final commentsByVersion = <String, List<_Comment>>{};
  final presigns = <Map<String, dynamic>>[];
  final puts = <RequestOptions>[];
  final calls = <(String, Map<String, dynamic>)>[];
  ResponseBody? writeFailure;
  ResponseBody? listFailure;
  int commentSeq = 0;

  /// Ce que le serveur répond à « puis-je supprimer ceci ? » (fichiers,
  /// versions, commentaires).
  bool deletable = true;

  _File? _byId(String id) => files.where((f) => f.id == id).firstOrNull;

  List<_Comment> _comments(String vid) => commentsByVersion[vid] ?? [];

  _Comment _comment(String vid, String cid) =>
      _comments(vid).firstWhere((c) => c.id == cid);

  /// Un fichier déjà présent côté serveur, avec [versions] versions.
  void seedFile(
    String name, {
    int versions = 1,
    String media = 'VIDEO',
    String scan = 'CLEAN',
  }) {
    final f = _File('f${files.length + 1}', name);
    for (var i = 0; i < versions; i++) {
      f.addVersion(
        note: i == 0 ? null : 'Retouches numéro $i',
        media: media,
        scan: scan,
      );
    }
    files.add(f);
  }

  /// Un commentaire déjà présent sur la version [versionId].
  void seedComment(
    String versionId,
    String message, {
    int? timecodeMs,
    bool resolved = false,
    int? pageNumber,
    int? pinX,
    int? pinY,
  }) {
    commentsByVersion
        .putIfAbsent(versionId, () => [])
        .add(
          _Comment('c${++commentSeq}', versionId, message, timecodeMs)
            ..resolved = resolved
            ..pageNumber = pageNumber
            ..pinX = pinX
            ..pinY = pinY,
        );
  }

  Map<String, Object?> _fileView(_File f) {
    final v = f.versions.last;
    final open = _comments(v.id).where((c) => !c.resolved).length;
    return {
      'id': f.id,
      'name': f.name,
      'currentVersion': v.number,
      'versionCount': f.versions.length,
      'currentVersionId': v.id,
      'mediaType': v.media,
      'sizeBytes': 3_400_000,
      'scanStatus': v.scan,
      'downloadUrl': v.scan == 'CLEAN' ? 'https://cdn.test/${v.id}' : null,
      'uploadedByName': 'Léa Martin',
      'openCommentCount': open,
      'canDelete': deletable,
      'updatedAt': '2026-12-12T10:00:00Z',
    };
  }

  Map<String, Object?> _versionView(_Version v) => {
    'id': v.id,
    'versionNumber': v.number,
    'mediaType': v.media,
    'mimeType': switch (v.media) {
      'IMAGE' => 'image/png',
      'DOCUMENT' => 'application/pdf',
      _ => 'video/mp4',
    },
    'sizeBytes': 3_400_000,
    'scanStatus': v.scan,
    'downloadUrl': v.scan == 'CLEAN' ? 'https://cdn.test/${v.id}' : null,
    'note': v.note,
    'uploadedByName': 'Léa Martin',
    'uploadedByRole': 'CREATOR',
    'commentCount': _comments(v.id).length,
    'openCommentCount': _comments(v.id).where((c) => !c.resolved).length,
    'canDelete': deletable,
    'createdAt': '2026-12-12T10:00:00Z',
  };

  Map<String, Object?> _commentView(_Comment c) => {
    'id': c.id,
    'versionId': c.versionId,
    'message': c.message,
    'timecodeMs': c.timecodeMs,
    'pageNumber': c.pageNumber,
    'pinX': c.pinX,
    'pinY': c.pinY,
    'canDelete': deletable,
    'resolved': c.resolved,
    'authorName': 'Acme',
    'authorRole': 'BRAND',
    'createdAt': '2026-12-12T10:00:00Z',
  };
}

class _File {
  new(this.id, this.name);

  final String id;
  String name;
  final versions = <_Version>[];

  _Version addVersion({
    String? note,
    String media = 'VIDEO',
    String scan = 'CLEAN',
  }) {
    final v = _Version(
      '${id}v${versions.length + 1}',
      versions.length + 1,
      note,
      media,
      scan,
    );
    versions.add(v);
    return v;
  }
}

class _Version {
  new(this.id, this.number, this.note, this.media, this.scan);

  final String id;
  final int number;
  final String? note;
  final String media;
  final String scan;
}

class _Comment {
  new(this.id, this.versionId, this.message, this.timecodeMs);

  final String id;
  final String versionId;
  final String message;
  final int? timecodeMs;
  int? pageNumber;
  int? pinX;
  int? pinY;
  bool resolved = false;
}

/// La marque connectée, avec les fichiers du projet.
(FakeServer, FakeProjectFilesBackend) brandFiles() {
  final server = brandServer();
  return (server, FakeProjectFilesBackend(server));
}

/// Un créateur de l'équipe connecté, avec les fichiers du projet.
(FakeServer, FakeProjectFilesBackend) creatorFiles() {
  final server = creatorServer();
  return (server, FakeProjectFilesBackend(server));
}
