# Github-Android-Action

Android GitHub Action that builds Android projects, sets up **JDK 17**, runs unit tests, and generates debug APKs.

## Usage
```yaml
- name: Run Android Build & Test
  uses: vukan-markovic/Github-Android-Action@main
  with:
    args: ./gradlew build
```
