#!/usr/bin/env bash
# Lance le backend (copie hors OneDrive C:\build\UGC-Backend) avec le faux Stripe et des limites de débit relevées.
# À lancer après `node tool/demo/mock_stripe.mjs`. Voir README.md.
cd /c/build/UGC-Backend || exit 1
export JAVA_HOME="C:/Program Files/Java/jdk-21.0.12"
export S3_ENDPOINT='http://[::1]:9000'
export STRIPE_SECRET_KEY=sk_test_demo STRIPE_WEBHOOK_SECRET=whsec_demo STRIPE_API_BASE=http://localhost:12111
export ADMIN_EMAIL=admin@yougc.test ADMIN_PASSWORD='Admin1234!Yougc'
export YOUGC_RATELIMIT_LOGINLIMIT=5000 YOUGC_RATELIMIT_REGISTERLIMIT=5000 YOUGC_RATELIMIT_RECOVERYLIMIT=5000 YOUGC_RATELIMIT_REFRESHLIMIT=5000 YOUGC_RATELIMIT_APILIMIT=50000
exec ./mvnw -B -q spring-boot:run -Dspring-boot.run.jvmArguments="-XX:TieredStopAtLevel=1"
