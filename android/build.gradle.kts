// Top-level build file where you can add configuration options common to all sub-projects/modules.

plugins {
    // Don't specify version here — Flutter already manages it internally
    id("com.android.application") apply false
    id("org.jetbrains.kotlin.android") apply false
    // Google services plugin (needed for Firebase)
    id("com.google.gms.google-services") version "4.3.15" apply false
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
