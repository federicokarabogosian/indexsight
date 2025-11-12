rootProject.name = "indexsight"

// Include all modules
include("lambdas:document-processor")
include("lambdas:data-api")

// Configure version catalogs
@Suppress("UnstableApiUsage")
dependencyResolutionManagement {
    versionCatalogs {
        create("libs") {
            // Common versions
            version("aws-sdk", "2.20.0")
            version("spring-boot", "3.2.0")
            version("awslambda", "1.0.1")
            
            // AWS SDK
            library("aws-sdk-s3", "software.amazon.awssdk", "s3").versionRef("aws-sdk")
            library("aws-textract", "software.amazon.awssdk", "textract").versionRef("aws-sdk")
            library("aws-dynamodb", "software.amazon.awssdk", "dynamodb").versionRef("aws-sdk")
            
            // AWS Lambda
            library("awslambda-core", "com.amazonaws", "aws-lambda-java-core").versionRef("awslambda")
            library("awslambda-events", "com.amazonaws", "aws-lambda-java-events").version("3.11.0")
            
            // Logging
            library("slf4j-api", "org.slf4j", "slf4j-api").version("2.0.7")
            library("logback-core", "ch.qos.logback", "logback-core").version("1.4.7")
            
            // Testing
            library("junit-jupiter", "org.junit.jupiter", "junit-jupiter").version("5.9.2")
            library("mockito-core", "org.mockito", "mockito-core").version("5.3.1")
            library("testcontainers", "org.testcontainers", "testcontainers").version("1.18.3")
        }
    }
}
