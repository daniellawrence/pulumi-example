# S3 Bucket Project with Pulumi (TypeScript)

This project creates an S3 bucket using Pulumi and TypeScript, configured for LocalStack development environment.


## Setup

1. Install dependencies:
   ```bash
   npm install
   ```

2. Initialize Pulumi (if needed):
   ```bash
   bin/pulumi login file://./.pulumi
   ```

## Usage

```bash
just -l
Available recipes:
    install-pulumi   # fetch the required binaries for pulumi
    pulumi-preview   # preview changes without applying them
    pulumi-up        # deploy the S3 bucket to LocalStack
    start-localstack # start localstack (aws emulation)
    stop-localstack  # stop localstack (aws emulation)
```

# notes

## pro/con
- not bound to the limits of hcl
- multiple languages

## pro
- secret manager built in