FROM openjdk:8
WORKDIR /
RUN apt update && apt install maven -y
COPY . .
RUN mvn clean install -DskipTests
EXPOSE 8080
CMD ["java", "-jar", "/target/demo-0.0.1-SNAPSHOT.war"]

