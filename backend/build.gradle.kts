import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

plugins {
    alias(libs.plugins.kotlin.jvm)
    alias(libs.plugins.kotlin.serialization)
    alias(libs.plugins.ktor)
}

group = "com.azathoth.website"
version = "1.0.0-SNAPSHOT"
description = "Azathoth Website - Backend API Server (Ktor)"

repositories {
    mavenCentral()
}

tasks.withType<KotlinCompile>().configureEach {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_25)
        freeCompilerArgs.addAll(
            "-Xjsr305=strict",
            "-Xcontext-receivers"
        )
    }
}

tasks.withType<JavaCompile>().configureEach {
    sourceCompatibility = "25"
    targetCompatibility = "25"
}

tasks.withType<Test>().configureEach {
    useJUnitPlatform()
}

dependencies {
    // Kotlin Standard Library
    implementation(libs.kotlin.stdlib)
    implementation(libs.kotlin.coroutines.core)

    // Ktor Server
    implementation(libs.bundles.ktor.server)

    // Ktor Client (for external API calls)
    implementation(libs.ktor.client.core)
    implementation(libs.ktor.client.cio)
    implementation(libs.ktor.client.content.negotiation)

    // Database
    implementation(libs.bundles.database)
    implementation(libs.mongodb.driver)

    // Redis for sessions and caching
    implementation(libs.lettuce)

    // Logging
    implementation(libs.bundles.logging)

    // Coroutines
    implementation(libs.kotlin.coroutines.jdk8)
    implementation(libs.kotlin.coroutines.reactive)

    // Testing
    testImplementation(libs.kotlin.test)
    testImplementation(libs.junit.jupiter)
    testImplementation(libs.mockk)
}

application {
    mainClass.set("io.ktor.server.netty.EngineMain")
}

tasks.named<JavaExec>("run") {
    // 本地开发时使用 application-local.conf
    val localConfig = file("src/main/resources/application-local.conf")
    if (localConfig.exists()) {
        systemProperty("config.resource", "application-local.conf")
    }
}

ktor {
    fatJar {
        archiveFileName.set("azathoth-website-backend.jar")
    }
}
