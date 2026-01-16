# To-Do App iOS (SwiftUI)

App minimalista de lista de tareas para iPhone, creada con SwiftUI y MVVM.

## Funcionalidades
- Agregar, editar, completar y eliminar tareas
- Persistencia local con `UserDefaults`
- UI minimalista con microinteracciones sutiles

## Estructura
- `Models/` modelo de datos
- `ViewModels/` lógica de negocio y estado
- `Views/` interfaz de usuario
- `Utilities/` persistencia y tema

## Requisitos
- Xcode 15+
- iOS 17+

## Cómo correrlo en tu Mac (desde código)
1. Abre Xcode → `File > New > Project...`
2. Elige **iOS > App**.
3. Interface: **SwiftUI**, Language: **Swift**.
4. Guarda el proyecto dentro de esta carpeta del repo.
5. Elimina los archivos creados por el template (`ContentView.swift` y el `App`).
6. Arrastra `Models`, `ViewModels`, `Views`, `Utilities` y `TodoApp.swift` al proyecto.
7. Selecciona un simulador y presiona `Run` (⌘R).
