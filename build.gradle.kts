// Top-level build file for common configurations
plugins {
    id("java")
    id("io.spring.dependency-management") version "1.1.0"
}

allprojects {
    group = "com.indexsight"
    version = "0.1.0-SNAPSHOT"
    
    repositories {
        mavenCentral()
        maven { url = uri("https://repo.spring.io/milestone") }
    }
    
    tasks.withType<JavaCompile> {
        sourceCompatibility = JavaVersion.VERSION_21.toString()
        targetCompatibility = JavaVersion.VERSION_21.toString()
    }
    
    tasks.withType<Test> {
        useJUnitPlatform()
    }
}

// Common configurations for all subprojects
subprojects {
    apply(plugin = "java")
    apply(plugin = "io.spring.dependency-management")
    
    
    dependencies {
        // Common dependencies for all subprojects
        implementation("org.slf4j:slf4j-api:2.0.7")
        
        // Test dependencies
        testImplementation("org.junit.jupiter:junit-jupiter:5.9.2")
        testImplementation("org.mockito:mockito-core:5.5.0")
    }
    
    dependencyManagement {
        imports {
            mavenBom("org.springframework.boot:spring-boot-dependencies:3.2.0")
        }
    }
}

// Specific configurations for Lambda modules
project(":lambdas:document-processor") {
    dependencies {
        implementation("software.amazon.awssdk:s3:2.20.56")
        implementation("software.amazon.awssdk:textract:2.20.56")
        implementation("software.amazon.awssdk:dynamodb:2.20.56")
        implementation("com.amazonaws:aws-lambda-java-core:1.2.2")
        implementation("com.amazonaws:aws-lambda-java-events:3.11.1")
    }
}

project(":lambdas:data-api") {
    dependencies {
        implementation("software.amazon.awssdk:dynamodb:2.20.56")
        implementation("com.amazonaws:aws-lambda-java-core:1.2.2")
        implementation("com.amazonaws:aws-lambda-java-events:3.11.1")
    }
}
