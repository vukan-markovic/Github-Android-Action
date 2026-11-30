FROM debian:12-slim

LABEL "com.github.actions.name"="Android Github Action"
LABEL "com.github.actions.description"="Android Github Action that builds Android project, sets up JDK 17, runs unit tests and builds debug APK."
LABEL "com.github.actions.icon"="box"
LABEL "com.github.actions.color"="green"

LABEL "repository"="https://github.com/vukan-markovic/Github-Android-Action"
LABEL "homepage"="https://github.com/vukan-markovic/Github-Android-Action"
LABEL "maintainer"="Vukan-Markovic <vukan.markovic97@gmail.com>"

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    openjdk-17-jdk \
    && rm -rf /var/lib/apt/lists/*

ADD entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
