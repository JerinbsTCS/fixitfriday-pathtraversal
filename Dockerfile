FROM eclipse-temurin:17-jdk-alpine

WORKDIR /app

ARG RUN_AS_ROOT=false

COPY target/*.jar app.jar

RUN echo "flag{P4th_Tr4v3r5s4l_Bug_F0und!}" > /flag.txt

RUN if [ "$RUN_AS_ROOT" = "true" ]; then \
        chmod 644 /flag.txt; \
    else \
        chmod 600 /flag.txt; \
    fi

RUN mkdir -p /app/src/main/resources/static && echo "This is a safe file." > /app/src/main/resources/static/public.txt

RUN addgroup -S appgroup && adduser -S appuser -G appgroup

RUN chown -R appuser:appgroup /app

USER ${RUN_AS_ROOT#true} root
USER ${RUN_AS_ROOT#false} appuser

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
