#!/usr/bin/env just
# Install Pulumi into ./bin/pulumi

PULUMI_VERSION := "v3.227.0"
PULUMI_OS := "linux"
PULUMI_ARCH := "x64"

# fetch the required binaries for pulumi
install-pulumi:
	curl -fsSL https://get.pulumi.com/releases/sdk/pulumi-{{PULUMI_VERSION}}-{{PULUMI_OS}}-{{PULUMI_ARCH}}.tar.gz | tar xz -C ./bin --strip-components=1

# start localstack (aws emulation)
start-localstack:
	docker-compose up -d

# stop localstack (aws emulation)
stop-localstack:
	docker-compose down

# preview changes without applying them
pulumi-preview:
   @export AWS_ACCESS_KEY_ID=dev && \
   export AWS_SECRET_ACCESS_KEY=dev && \
   export AWS_ENDPOINT_URL=http://localhost:4566 && \
   export AWS_DEFAULT_REGION=us-east-1 && \
   export PULUMI_CONFIG_PASSPHRASE=password && \
   ./bin/pulumi preview

# deploy the S3 bucket to LocalStack
pulumi-up:
   @export AWS_ACCESS_KEY_ID=dev && \
   export AWS_SECRET_ACCESS_KEY=dev && \
   export AWS_ENDPOINT_URL=http://localhost:4566 && \
   export AWS_DEFAULT_REGION=us-east-1 && \
   export PULUMI_CONFIG_PASSPHRASE=password && \
   ./bin/pulumi up