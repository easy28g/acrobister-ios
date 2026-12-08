// ═══════════════════════════════════════════════════════════════════
//  ЭТО ФАЙЛ:  android/build.gradle.kts   (ВЕРХНИЙ, НЕ в папке app)
//  Здесь общие настройки проекта. Блоков android{}, applicationId,
//  compileSdk, kotlin{} тут НЕТ — они только в app/build.gradle.kts
// ═══════════════════════════════════════════════════════════════════

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}