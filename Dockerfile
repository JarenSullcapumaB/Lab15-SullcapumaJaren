FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY backend/pom.xml backend/pom.xml
COPY backend/.mvn backend/.mvn
COPY backend/mvnw backend/mvnw
RUN chmod +x backend/mvnw
RUN --mount=type=cache,target=/root/.m2 ./backend/mvnw -f backend/pom.xml -B -DskipTests dependency:go-offline
COPY backend/src backend/src
RUN --mount=type=cache,target=/root/.m2 ./backend/mvnw -f backend/pom.xml -B -DskipTests clean package

FROM eclipse-temurin:21-jre
WORKDIR /app
RUN addgroup --system app && adduser --system --ingroup app app
COPY --from=build --chown=app:app /app/backend/target/*.jar app.jar
USER app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
