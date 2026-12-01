{
  description = "ITE-439 labs: Flutter dev shell with Android SDK and emulator";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          android_sdk.accept_license = true;
        };
      };

      # The SDK is read-only, so Gradle can't install missing parts.
      # When a build names a platform, build-tools or NDK version it needs,
      # add it here. Defaults below match Flutter 3.50 (compileSdk 36,
      # AGP 9.3, NDK from FlutterExtension.kt). A system image is fetched for
      # every platform listed, so add platforms sparingly.
      buildToolsVersion = "36.0.0";
      android = pkgs.androidenv.composeAndroidPackages {
        platformVersions = [ "36" ];
        buildToolsVersions = [ buildToolsVersion ];
        includeEmulator = true;
        includeSystemImages = true;
        systemImageTypes = [ "google_apis" ];
        abiVersions = [ "x86_64" ];
        includeNDK = true;
        ndkVersions = [ "28.2.13676358" ];
      };
      sdk = "${android.androidsdk}/libexec/android-sdk";
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        # flutter bundles its own Dart SDK, so `dart` comes with it
        packages = [
          pkgs.flutter
          android.androidsdk
          pkgs.jdk17
          pkgs.just
        ];

        ANDROID_HOME = sdk;
        ANDROID_SDK_ROOT = sdk;
        JAVA_HOME = pkgs.jdk17.home;
        # Gradle's aapt2 from Maven is a dynamically linked binary; use the SDK's
        GRADLE_OPTS = "-Dorg.gradle.project.android.aapt2FromMavenOverride=${sdk}/build-tools/${buildToolsVersion}/aapt2";
      };
    };
}
