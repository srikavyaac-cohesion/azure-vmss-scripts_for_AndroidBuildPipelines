#!/bin/bash

set -e

echo "Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

echo "Installing dependencies..."
sudo apt-get install -y openjdk-11-jdk unzip wget curl git zip lib32stdc++6 lib32z1 libc6-i386 lib32gcc-s1 lib32ncurses6 lib32z1 libglu1-mesa

echo "Installing Gradle..."
wget https://services.gradle.org/distributions/gradle-8.4-bin.zip -P /tmp
sudo unzip -d /opt/gradle /tmp/gradle-8.4-bin.zip
echo 'export PATH=$PATH:/opt/gradle/gradle-8.4/bin' >> ~/.bashrc
source ~/.bashrc

echo "Installing Android SDK Command Line Tools..."
ANDROID_SDK_ROOT="/opt/android-sdk"
sudo mkdir -p $ANDROID_SDK_ROOT/cmdline-tools
cd $ANDROID_SDK_ROOT
wget https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip -O cmdline-tools.zip
sudo unzip cmdline-tools.zip -d cmdline-tools
sudo mv cmdline-tools/cmdline-tools cmdline-tools/latest

echo "Setting environment variables..."
echo "export ANDROID_HOME=$ANDROID_SDK_ROOT" >> ~/.bashrc
echo "export PATH=\$PATH:\$ANDROID_HOME/cmdline-tools/latest/bin:\$ANDROID_HOME/platform-tools:\$ANDROID_HOME/emulator" >> ~/.bashrc
source ~/.bashrc

echo "Installing Android SDK components..."
yes | sdkmanager --sdk_root=${ANDROID_SDK_ROOT} --licenses
sdkmanager --sdk_root=${ANDROID_SDK_ROOT} \
  "platform-tools" \
  "platforms;android-34" \
  "build-tools;34.0.0" \
  "ndk;25.2.9519653" \
  "cmake;3.22.1"

echo "Installing Node.js (for React Native or JS tooling)..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

echo "✅ Android build environment setup complete."
