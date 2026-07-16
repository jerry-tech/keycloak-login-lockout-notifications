import org.gradle.kotlin.dsl.compileOnly

plugins {
    id("java")
}

group = "org.lockout"
version = "1.0-SNAPSHOT"

repositories {
    mavenCentral()
}

java {
    sourceCompatibility = JavaVersion.VERSION_21
    targetCompatibility = JavaVersion.VERSION_21
}

dependencies {
    testImplementation(platform("org.junit:junit-bom:5.10.0"))
    testImplementation("org.junit.jupiter:junit-jupiter")

    compileOnly("org.keycloak:keycloak-server-spi:25.0.6") //based in the Keycloak version you are using
    compileOnly("org.keycloak:keycloak-server-spi-private:25.0.6")
    compileOnly("org.keycloak:keycloak-services:25.0.6")

    // For REST endpoint implementation
    implementation("javax.ws.rs:javax.ws.rs-api:2.1.1")

    // For logging
    implementation("org.slf4j:slf4j-api:2.0.16")
    runtimeOnly("org.apache.logging.log4j:log4j-slf4j2-impl:2.24.3")
}

tasks.test {
    useJUnitPlatform()
}