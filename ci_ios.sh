# THIS FILE IS CHANGING OUR TIME WHEN BUILD AND CLEAN CACHE ON IOS
# FROM
cd ios &&
rm -rf build && rm -rf Pods && rm -rf Podfile.lock && rm -rf ~/.pub-cache/hosted/pub.dartlang.org/ &&
pod cache clean --all && flutter clean && flutter pub get &&
pod repo update && pod install
# TO
# THIS

#!/bin/bash

# Path to the iOS Info.plist file
# INFO_PLIST="ios/Runner/Info.plist"

# # New version and build numbers
# NEW_VERSION=1.0.0
# # NEW_BUILD=$1

# # Prompt user for new version and build numbers
# # read -p "Enter new version (e.g., 1.2.3): " NEW_VERSION
# read -p "Enter new build number (ex. 45): " NEW_BUILD

# # Check if build number is provided and is an integer
# if ! [[ "$NEW_BUILD" =~ ^[0-9]+$ ]]; then
#   echo "Build number must be an integer."
#   exit 1
# fi

# # Check if both version and build numbers are provided
# if [ -z "$NEW_BUILD" ]; then
#   echo "Usage: $0 1.0.0 <new_build>"
#   exit 1
# fi

# # Prompt user to choose SIT or UAT
# echo "Choose build for SIT or UAT:"
# echo "1. SIT"
# echo "2. UAT"

# # Read a single character input from the user
# read -n 1 -p "Enter your choice (1/2): " BUILD_CHOICE
# echo # move to a new line after reading the input

# # Validate and set environment variable based on build choice
# case $BUILD_CHOICE in
#   1)
#     BUILD_TYPE="SIT"
#     ;;
#   2)
#     BUILD_TYPE="UAT"
#     ;;
#   *)
#     echo "Invalid choice. Please enter 1 or 2."
#     exit 1
#     ;;
# esac

# # Prompt user for Tester Group based on SIT or UAT choice
# echo "Choose a Tester Group for $BUILD_TYPE:"
# echo "1. Internal"
# echo "2. External"

# # Read a single character input from the user
# read -n 1 -p "Enter your choice (1/2): " TESTER_CHOICE
# echo # move to a new line after reading the input

# # Validate and set environment variable based on Tester Group choice
# case $TESTER_CHOICE in
#   1)
#     case $BUILD_TYPE in
#       "SIT")
#         EXPORT_OPTION="Hibank Internal SIT"
#         ;;
#       "UAT")
#         EXPORT_OPTION="Hibank Internal UAT"
#         ;;
#     esac
#     ;;
#   2)
#     case $BUILD_TYPE in
#       "SIT")
#         EXPORT_OPTION="Hibank External SIT"
#         ;;
#       "UAT")
#         EXPORT_OPTION="Hibank External UAT"
#         ;;
#     esac
#     ;;
#   *)
#     echo "Invalid choice. Please enter 1 or 2."
#     exit 1
#     ;;
# esac

# # Print the export option for debugging
# echo "Export option set to: $EXPORT_OPTION"

# # Export the option as an environment variable
# export FL_EXPORT_OPTION=$EXPORT_OPTION

# # Update CFBundleShortVersionString (Version)
# plutil -replace CFBundleShortVersionString -string "$NEW_VERSION" "$INFO_PLIST"

# # Update CFBundleVersion (Build)
# plutil -replace CFBundleVersion -string "$NEW_BUILD" "$INFO_PLIST"

# echo "Updated iOS app version to $NEW_VERSION ($NEW_BUILD)"

# # Clean up build environment
# echo "Cleaning up build environment..."
# rm -rf build

# # Navigate to ios directory
# cd ios

# # Clean up CocoaPods
# rm -rf Pods
# rm -rf Podfile.lock
# pod cache clean --all

# # Navigate back to the root directory
# cd ..

# # Clear Flutter package cache
# rm -rf ~/.pub-cache/hosted/pub.dartlang.org/

# # Clean and get Flutter packages
# flutter clean
# flutter pub get

# # Navigate to ios directory and update/install pods
# cd ios
# pod repo update
# pod install

# echo "Build environment cleaned and dependencies reinstalled."

# fastlane ios beta  --verbose 