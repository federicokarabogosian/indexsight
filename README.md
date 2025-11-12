# IndexSight

Serverless platform to extract and interpret mortgage index data from PDF documents using AWS Textract and Java 17 Lambdas.

## 🏗️ Project Structure

```
indexsight/
├── .github/                      # GitHub Actions workflows
├── infrastructure/               # Terraform infrastructure as code
├── lambdas/                      # Lambda functions
│   ├── document-processor/       # Processes PDFs with Textract
│   └── data-api/                 # Provides API access to processed data
└── web/                          # Frontend application (future)
```

## 🚀 Getting Started

### Prerequisites

- Java 21
- Terraform >= 1.5.0
- AWS CLI configured with appropriate permissions
- Gradle 8.0+

### Local Development

1. **Clone the repository**
   ```bash
   git clone https://github.com/federicokarabogosian/indexsight.git
   cd indexsight
   ```

2. **Build the project**
   ```bash
   ./gradlew build
   ```

3. **Deploy infrastructure** (requires AWS credentials)
   ```bash
   cd infrastructure/environments/dev
   terraform init
   terraform plan
   terraform apply
   ```

## 🛠️ Components

### Document Processor Lambda
Processes PDF documents from S3 using AWS Textract and stores the extracted data in DynamoDB.

### Data API Lambda
Provides a REST API to query the processed document data.

## 🏗️ Infrastructure

Managed with Terraform, including:
- AWS Lambda functions
- API Gateway
- S3 buckets
- DynamoDB tables
- IAM roles and policies

## 📦 Deployment

Deployment is handled through GitHub Actions. Push to the following branches to trigger deployments:

- `main` → Production
- `develop` → Development

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📧 Contact

Your Name - your.email@example.com

Project Link: [https://github.com/federicokarabogosian/indexsight](https://github.com/federicokarabogosian/indexsight)
