# Headless Android emulator on PRTS; watch it from the laptop with scrcpy.

avd := "pixel"
image := "system-images;android-36;google_apis;x86_64"

default:
    @just --list

# Create the AVD (again after a flake update changes the SDK's store path)
avd:
    echo no | avdmanager create avd --force -n {{avd}} -d pixel_7 -k "{{image}}"

# Start the emulator headless (adb device emulator-5554)
emu gpu="swiftshader_indirect":
    emulator -avd {{avd}} -no-window -no-audio -no-boot-anim -gpu {{gpu}}

# Wait until the emulator has booted
wait:
    adb wait-for-device shell 'while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 1; done'
