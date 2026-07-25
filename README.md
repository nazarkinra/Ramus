# Ramus

Ramus is a powerful and versatile application originally created by Vitaliy Yakovchuk.

## Updating the application

This fork of the Ramus application has been updated from Java 8 / Gradle 2.2 to support modern Java versions (e.g. Java 21) and Gradle 8.5.

The original codebase relied on several Java APIs that have since been removed, such as:
- `Thread.stop()`
- `javax.xml.bind.DatatypeConverter`
- `java.util.jar.Pack200`

These APIs have been replaced with modern equivalents (e.g. `java.util.Base64` or custom implementations for Hex encoding) to ensure full compatibility while maintaining original application functionality and data compatibility.

## How to build and run

1.  **Install Java JDK**: Make sure you have a modern JDK installed (Java 11, 17, or 21 is recommended).
2.  **Build the application**:
    ```bash
    ./gradlew build
    ```
3.  **Run the application**:
    ```bash
    ./gradlew runLocal
    ```
    (Or run the main class `com.ramussoft.Startup` inside the `startup` module).
