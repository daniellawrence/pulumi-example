import * as pulumi from "@pulumi/pulumi";
import { S3Client, CreateBucketCommand } from "@aws-sdk/client-s3";

// Get AWS configuration from environment
const region = process.env.AWS_DEFAULT_REGION || "us-east-1";
const endpointUrl = process.env.AWS_ENDPOINT_URL;
const accessKey = process.env.AWS_ACCESS_KEY_ID || "dev";
const secretKey = process.env.AWS_SECRET_ACCESS_KEY || "dev";

// Create S3 client configured for LocalStack
const s3Client = new S3Client({
    region: region,
    endpoint: endpointUrl,
    forcePathStyle: true,  // Required for LocalStack compatibility
});

// Create bucket name with project and stack identifiers
const bucketName = `${pulumi.getProject()}-s3-bucket-${pulumi.getStack()}`;

async function createBucket(): Promise<string> {
    const command = new CreateBucketCommand({ Bucket: bucketName });
    await s3Client.send(command);
    return bucketName;
}

// Export outputs - use output to make it a Pulumi resource reference
export const bucketNameOutput = pulumi.output(createBucket());
export const endpointUrlExport = endpointUrl || "Not configured";
