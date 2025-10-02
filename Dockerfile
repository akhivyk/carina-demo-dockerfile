FROM openjdk:11-jdk-slim

ARG MAVEN_VERSION=3.9.6
ARG MAVEN_HOME=/opt/maven

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    tar \
    ca-certificates \
    git \
 && rm -rf /var/lib/apt/lists/*

RUN wget -q https://archive.apache.org/dist/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.tar.gz -O /tmp/maven.tar.gz \
 && mkdir -p ${MAVEN_HOME} \
 && tar -xzf /tmp/maven.tar.gz -C ${MAVEN_HOME} --strip-components=1 \
 && rm /tmp/maven.tar.gz

ENV MAVEN_HOME=${MAVEN_HOME}
ENV PATH=${MAVEN_HOME}/bin:${PATH}

WORKDIR /app

COPY pom.xml /app/
RUN mvn -B dependency:go-offline

COPY . /app

CMD ["mvn", "test", "-B"]