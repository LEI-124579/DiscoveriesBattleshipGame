# ---- Estágio de build (Maven + JDK) ----
FROM docker.io/library/maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copia o pom.xml primeiro para aproveitar a cache de dependências
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copia o código-fonte e compila
COPY src ./src
RUN mvn clean package -Dmaven.test.skip=true -B

# ---- Estágio de execução (apenas JRE, imagem final pequena) ----
FROM docker.io/library/eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copia o jar gerado no estágio anterior
COPY --from=build /app/target/battleship-game.jar app.jar

# Se a aplicação for uma consola interativa, não precisa de EXPOSE.
# Se for uma aplicação web, descomente e ajuste a porta:
# EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
