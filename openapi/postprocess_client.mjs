// Post-traitement du client généré (packages/yougc_api). Idempotent ; à lancer deux fois :
// avant `build_runner` (modèles .dart) puis après (fichiers .g.dart).
//
// Deux contournements de défauts de `dart-dio` / `json_serializable` autour de
// `enumUnknownDefaultCase: true` (une valeur d'enum inconnue, ajoutée par un backend plus récent,
// doit devenir `unknownDefaultOpenApi` au lieu de faire planter l'app) :
//
// 1. Modèles : pour une LISTE d'enums le générateur écrit
//      unknownEnumValue: List<FooEnum>.unknownDefaultOpenApi        (Dart invalide)
//    La forme correcte est  unknownEnumValue: FooEnum.unknownDefaultOpenApi.
//
// 2. Fichiers .g.dart : `json_serializable` n'applique PAS cette valeur aux ÉLÉMENTS d'une liste :
//      .map((e) => $enumDecode(_$FooEnumMap, e))      -> lève sur une valeur inconnue
//    On ajoute  unknownValue: Foo.unknownDefaultOpenApi.  (Un test de contrat le vérifie.)
//
// Usage : node openapi/postprocess_client.mjs <dossier du client>
import { existsSync, readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const root = process.argv[2];
if (!root) {
  console.error('Usage : node postprocess_client.mjs <dossier du client>');
  process.exit(2);
}

const modelDir = join(root, 'lib', 'src', 'model');
const annotation = /unknownEnumValue:\s*(?:List|Set)<(\w+)>\.unknownDefaultOpenApi/g;
// `$enumDecode(_$FooEnumMap, e)` : seuls les éléments de liste utilisent la variable `e`
// (les champs simples portent déjà `unknownValue:` et ne sont pas touchés).
const elementDecode = /\$enumDecode\(\s*_\$(\w+?)EnumMap,\s*e\s*\)/g;

let modelFixes = 0;
let generatedFixes = 0;

for (const name of readdirSync(modelDir)) {
  const path = join(modelDir, name);
  if (name.endsWith('.g.dart')) {
    const before = readFileSync(path, 'utf8');
    const after = before.replace(elementDecode, (_, enumName) => {
      generatedFixes++;
      return `$enumDecode(_$${enumName}EnumMap, e, unknownValue: ${enumName}.unknownDefaultOpenApi)`;
    });
    if (after !== before) writeFileSync(path, after);
  } else if (name.endsWith('.dart')) {
    const before = readFileSync(path, 'utf8');
    const after = before.replace(annotation, (_, enumName) => {
      modelFixes++;
      return `unknownEnumValue: ${enumName}.unknownDefaultOpenApi`;
    });
    if (after !== before) writeFileSync(path, after);
  }
}

const hasGenerated = existsSync(modelDir) && readdirSync(modelDir).some((f) => f.endsWith('.g.dart'));
console.log(
  `Client corrigé : ${modelFixes} annotation(s) de modèle, ${generatedFixes} décodage(s) de liste` +
    (hasGenerated ? '' : ' (.g.dart pas encore générés)') +
    '.',
);
