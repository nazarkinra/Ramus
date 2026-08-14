#!/bin/bash

# Ensure we fail on any error
set -e

echo "Assembling distribution with Gradle..."
./gradlew copyFiles

echo "Preparing Debian directory structure..."
mkdir -p deb/ramus-2.0/DEBIAN
mkdir -p deb/ramus-2.0/usr/share/ramus/bin
mkdir -p deb/ramus-2.0/usr/share/ramus/lib/ramus
mkdir -p deb/ramus-2.0/usr/share/ramus/lib/thirdparty
mkdir -p deb/ramus-2.0/usr/share/applications
mkdir -p deb/ramus-2.0/usr/bin

echo "Copying files to Debian directory structure..."
cp -r dest/full/bin/* deb/ramus-2.0/usr/share/ramus/bin/
cp -r dest/full/lib/ramus/* deb/ramus-2.0/usr/share/ramus/lib/ramus/
cp -r dest/full/lib/thirdparty/* deb/ramus-2.0/usr/share/ramus/lib/thirdparty/
cp icon.png deb/ramus-2.0/usr/share/ramus/icon.png

echo "Creating launcher script..."
cat << 'LAUNCHER' > deb/ramus-2.0/usr/bin/ramus
#!/bin/bash
cd /usr/share/ramus
java -jar bin/ramus-startup.jar "$@"
LAUNCHER
chmod +x deb/ramus-2.0/usr/bin/ramus

echo "Creating .desktop file..."
cat << 'DESKTOP' > deb/ramus-2.0/usr/share/applications/ramus.desktop
[Desktop Entry]
Name=Ramus
Comment=Ramus Educational
StartupWMClass=com-ramussoft-local-Main
Exec=/usr/bin/ramus
Icon=/usr/share/ramus/icon.png
Terminal=false
Type=Application
Categories=Education;Graphics;
DESKTOP

echo "Creating control file..."
cat << 'CONTROL' > deb/ramus-2.0/DEBIAN/control
Package: ramus
Version: 2.0-1
Section: education
Priority: optional
Architecture: all
Depends: bash, default-jre
Maintainer: Vitaliy Yakovchuk <vitaliy.yakovchuk@gmail.com>
Description: Ramus Educational
 A tool for creating business process models using IDEF0.
CONTROL

echo "Building Debian package..."
dpkg-deb --build deb/ramus-2.0

echo "Done! The .deb package is at deb/ramus-2.0.deb"
