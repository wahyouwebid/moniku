cd ios &&
rm -rf build && rm -rf Pods && rm -rf Podfile.lock && rm -rf ~/.pub-cache/hosted/pub.dartlang.org/ &&
pod cache clean --all && flutter clean && flutter pub get &&
pod repo update && pod install