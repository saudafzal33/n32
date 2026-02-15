# NutriWalk AI (Codemagic Build-From-Scratch Repo)

This repository is intentionally minimal: it contains only `pubspec.yaml`, `lib/`, and `assets/`.
Codemagic generates a fresh Flutter Android project during CI and injects these sources before building.

Why? Because it avoids the common "unsupported Gradle project" and desugaring issues and makes builds reproducible.
