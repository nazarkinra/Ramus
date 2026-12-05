# Ramus

Ramus is a powerful and versatile application originally created by **Vitaliy Yakovchuk**. 

This repository is a modernized fork of the original project. The core application logic remains unchanged; the primary focus of this fork is updating the codebase to run smoothly on contemporary environments.

## 📥 Download and Installation

You can quickly install the application using the pre-compiled Debian package provided directly in this repository.

👉 [**Download Ramus (.deb)**](./ramus-2.0.deb) 

Once downloaded, you can install it via terminal:
```bash
sudo apt install ./ramus-2.0.deb

```

## 🔄 Technical Updates in This Fork

The application has been upgraded from Java 8 and Gradle 2.2 to support **modern Java versions (e.g., Java 21)** and **Gradle 8.5**.

The original codebase relied on several Java APIs that have since been deprecated and removed. To ensure full compatibility while maintaining the original functionality and data integrity, these were replaced with modern equivalents:

* `Thread.stop()` usage has been refactored.
* `javax.xml.bind.DatatypeConverter` has been replaced (now using `java.util.Base64` or custom implementations for Hex encoding).
* Removed reliance on `java.util.jar.Pack200`.

## 🛠️ How to compile from sources

1. **Install Java JDK**: Make sure you have a modern JDK installed (Java 11, 17, or 21 is recommended).
2. **Build the application**:
```bash
./gradlew build

```


3. **Run the application**:
```bash
./gradlew runLocal

```

## 📄 License

Ramus is distributed under the [GNU General Public License v3.0](LICENSE) (GPL-3.0-only),
the same license as the original project (as declared in the application's About dialog).

Original work Copyright © 2005–2017 Oleksiy Chizhevskiy, Vitaliy Yakovchuk
([ramussoftware.com](http://ramussoftware.com/)). This repository is a fork and preserves
the original license: you may use, modify and distribute it, provided derivative works
remain open under the same GPL-3.0 license.
