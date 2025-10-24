// android/build.gradle.kts

import org.gradle.api.tasks.Delete
import org.gradle.kotlin.dsl.*

buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        // Ajusta la versión según la compatibilidad de tu Flutter
        classpath("com.android.tools.build:gradle:8.2.1")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Redirigir directorios de build
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Asegura que los subproyectos se evalúen después del módulo app
subprojects {
    project.evaluationDependsOn(":app")
}

// Tarea de limpieza personalizada
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
