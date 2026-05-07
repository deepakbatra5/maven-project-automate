# Test Automation Live

A Maven-based REST API test automation project using JUnit 5, REST Assured, and WireMock, containerized with Docker and automated with GitHub Actions and Jenkins CI/CD.

## Quick Start

### Local Testing
```bash
# Build and run tests locally
mvn clean test

# Or run with Maven directly
mvn verify
```

### Docker Execution
```bash
# Build the Docker image
docker build -t testautomationlive .

# Run tests inside the container
docker run --rm testautomationlive

# Verbose output
docker run --rm testautomationlive mvn clean test -X
```

## Project Structure
```
TestAutomationLive1/
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   └── test/
│       └── java/
│           └── ApiTests.java       # Test suite
├── pom.xml                         # Maven configuration
├── Dockerfile                      # Container definition
├── Jenkinsfile                     # Jenkins pipeline
├── .github/
│   └── workflows/
│       └── ci.yml                  # GitHub Actions workflow
├── README.md                       # This file
└── README_CICD.md                  # CI/CD setup guide
```

## Test Suite

The project includes four REST API tests:

1. **testGetUsers()** - GET request to retrieve all users
2. **testGetSingleUser()** - GET request for a single user
3. **testCreateUser()** - POST request to create a new user
4. **testDeleteUser()** - DELETE request to remove a user

All tests use **WireMock** to mock HTTP responses and **REST Assured** for assertions.

## Technologies

- **Java 21** - Language
- **Maven 3.9.9** - Build tool
- **JUnit 5.10.2** - Test framework
- **REST Assured 5.4.0** - REST API testing
- **WireMock 2.35.0** - HTTP mocking
- **Docker** - Containerization
- **GitHub Actions** - CI/CD
- **Jenkins** - Alternative CI/CD

## CI/CD Setup

For detailed CI/CD configuration with GitHub Actions and Jenkins, see [README_CICD.md](./README_CICD.md).

### Quick Setup
1. Push code to GitHub
2. Add Docker Hub credentials to GitHub Secrets
3. GitHub Actions will automatically build, test, and push the image

## Build Status

[Add workflow status badge here after pushing to GitHub]

## License

MIT

## Support

For issues or questions, please create an issue in the repository.

