FROM eclipse-temurin:17-jre

WORKDIR /app

COPY target/*.jar smsmarketdataservice.jar


EXPOSE 9010

ENTRYPOINT ["java","-javaagent:/app/opentelemetry-javaagent.jar","-jar","smsmarketdataservice.jar"]