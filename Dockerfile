FROM dhi.io/eclipse-temurin:25-alpine3.24@sha256:e2566acd4d0cf29dcb6a29cff2045d1b6a15e7861f9fc8a0c645ac656220f0c3

EXPOSE 8080

USER nonroot
COPY --chown=nonroot:nonroot build/libs/*.jar /app.jar

ENTRYPOINT ["java", "-XX:MaxRAMPercentage=70.0", "-Duser.timezone=Europe/Oslo", "-jar", "/app.jar"]
