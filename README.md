# S3 Bucket Project with Pulumi (TypeScript)

This project creates an S3 bucket using Pulumi and TypeScript, configured for LocalStack development environment.

## Prerequisites

- [Pulumi CLI](https://www.pulumi.com/docs/get-started/install/)
- [Node.js 18+](https://nodejs.org/)
- [LocalStack](http://localhost:4566) running (optional, for local testing)

## Configuration

The project reads AWS credentials from `.env.pulumi`:

```bash
AWS_ACCESS_KEY_ID=dev
AWS_SECRET_ACCESS_KEY=dev
AWS_ENDPOINT_URL=http://localhost:4566
AWS_DEFAULT_REGION=us-east-1
PULUMI_BACKEND_URL=file://./.pulumi
PULUMI_CONFIG_PASSPHRASE=password
```

## Setup

1. Install dependencies:
   ```bash
   npm install
   ```

2. Initialize Pulumi (if needed):
   ```bash
   pulumi login file://./.pulumi
   ```

## Usage

Before running Pulumi commands, export the environment variables from `.env.pulumi`:

```bash
export AWS_ACCESS_KEY_ID=dev
export AWS_SECRET_ACCESS_KEY=dev  
export AWS_ENDPOINT_URL=http://localhost:4566
export AWS_DEFAULT_REGION=us-east-1
export PULUMI_CONFIG_PASSPHRASE=password
```

**Initialize the project:**
```bash
pulumi stack init dev
```

**Preview changes:**
```bash
pulumi preview
```

**Deploy to create resources:**
```bash
pulumi up
```

**Destroy all resources:**
```bash
pulumi destroy
```

## Exports

After deployment, the following outputs are available:
- `bucket_name`: The name of the created S3 bucket
- `bucket_arn`: The ARN of the created S3 bucket
- `endpoint_url`: The configured AWS endpoint URL
