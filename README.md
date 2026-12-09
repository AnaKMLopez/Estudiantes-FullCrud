# Estudiante - FULLCRUD

![Swift](https://img.shields.io/badge/Swift-5-F05138?style=flat&logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS-007AFF?style=flat&logo=apple&logoColor=white)
![Core Data](https://img.shields.io/badge/Persistencia-Core%20Data-4A90E2?style=flat)
![Combine](https://img.shields.io/badge/Reactividad-Combine-7B61FF?style=flat)
![Arquitectura](https://img.shields.io/badge/Arquitectura-MVVM%20%2B%20Store-2EA44F?style=flat)

Aplicación móvil para iOS desarrollada con **SwiftUI**, **Combine** y **Core Data** que implementa un flujo de inicio de sesión con validación reactiva en tiempo real y un **CRUD completo** para la gestión de estudiantes con persistencia local.

---

## Características

### Inicio de sesión reactivo (`LoginView`)
- Validación en tiempo real mediante pipelines de **Combine** (`LoginViewModel`).
- Reglas de validación con indicadores visuales (tachado e íconos dinámicos al cumplirse cada requisito):
  - **Usuario:** mínimo 4 caracteres.
  - **Contraseña:** mínimo 8 caracteres y al menos una letra mayúscula (`.*[A-Z]+.*`).
- Presentación modal automática (`.sheet`) cuando no existe una sesión activa y alerta de error ante credenciales inválidas.

### Gestión CRUD de Estudiantes
- **Crear (`EstudianteNuevoView`):** formulario modal accesible desde el botón **Agregar** para registrar nombre, apellido, carrera, GPA y créditos.
- **Leer (`EstudianteListaView`):** listado dinámico cargado de forma asíncrona desde Core Data con indicador visual de carga (`Cargando`).
- **Actualizar (`EstudianteDetalleView`):** vista de detalle editable al seleccionar cualquier registro de la lista, sincronizando los cambios en Core Data.
- **Eliminar (`EstudianteListaView`):** eliminación por gesto *swipe-to-delete* (`.onDelete`) con indicador visual de estado (`Borrando`).

---

## Arquitectura y tecnologías

El proyecto sigue una arquitectura **MVVM + Store** desacoplada con inyección de dependencias centralizada:

- **Inyección de entorno (`EJ2026FULLCRUDApp.swift`):** la extensión `LoadAppEnviroment()` inicializa `MainStore`, `PersistenceController`, `EstudianteStore` y los ViewModels principales, inyectándolos mediante `.environmentObject()` y `.environment(\.managedObjectContext, ...)`.
- **Stores (`MainStore`, `EstudianteStore`):** encapsulan el estado compartido de sesión y las operaciones de persistencia en Core Data (`NSFetchRequest`, `save`, `delete`).
- **Concurrencia moderna:** operaciones de lectura, inserción, actualización y borrado marcadas con `@MainActor` y `async/await`.
- **Componentes reutilizables (`FormComponents.swift`):** campos de texto estándar/seguro y filas de requisitos de validación reutilizados en múltiples vistas.

---

## Estructura del proyecto

```text
EJ2026FULLCRUD/
├── EJ2026FULLCRUD.xcodeproj/
├── README.md
├── .gitignore
└── EJ2026FULLCRUD/
    ├── Assets.xcassets/
    ├── crudviewmodel.xcdatamodeld/      # Modelo de Core Data (EstudianteDTO)
    ├── EJ2026FULLCRUDApp.swift          # Punto de entrada e inyección de dependencias
    ├── ContentView.swift
    ├── FormComponents.swift             # Componentes reutilizables de formulario
    ├── LoginView.swift                  # Pantalla de inicio de sesión
    ├── LoginViewModel.swift             # Validación reactiva con Combine
    ├── MainStore.swift                  # Estado global del usuario autenticado
    ├── MainView.swift                   # Menú principal y navegación
    ├── MainViewModel.swift              # Lógica de sesión para MainView
    ├── PersistenceController.swift      # Configuración de NSPersistentContainer
    └── Estudiante/
        ├── Estudiante.swift                 # Modelo de dominio (Identifiable)
        ├── EstudianteStore.swift            # Operaciones CRUD sobre Core Data
        ├── EstudianteListaView.swift        # Listado de estudiantes y swipe-to-delete
        ├── EstudianteListaViewModel.swift   # Estado de lista, carga y borrado
        ├── EstudianteNuevoView.swift        # Formulario modal de alta
        ├── EstudianteNuevoViewModel.swift   # Lógica de creación
        ├── EstudianteDetalleView.swift      # Formulario de edición
        └── EstudianteDetalleViewModel.swift # Lógica de actualización
```

---

## Modelo de datos (Core Data)

La persistencia local se gestiona a través del contenedor `crudviewmodel` definido en `PersistenceController.swift`, mapeando la entidad **`EstudianteDTO`** al struct `Estudiante`:

| Atributo    | Core Data (`EstudianteDTO`) | Modelo Swift (`Estudiante`) | Descripción |
|-------------|-----------------------------|-----------------------------|-------------|
| `id`        | `UUID`                      | `UUID`                      | Identificador único |
| `firstName` | `String`                    | `String`                    | Nombre del estudiante |
| `lastName`  | `String`                    | `String`                    | Apellido del estudiante |
| `major`     | `String`                    | `String`                    | Carrera |
| `gpa`       | `Double`                    | `Double`                    | Promedio académico |
| `credits`   | `Integer 32`                | `Int`                       | Créditos cursados |

---

## Flujo de la aplicación

1. Al abrir la app, `MainView` detecta que `needsLogin` es `true` y despliega `LoginView`.
2. Al ingresar un usuario y contraseña válidos, se guarda la sesión en `MainStore` y se muestra el saludo junto al acceso a **Estudiantes**.
3. Dentro de **Estudiantes** se listan los registros almacenados en Core Data, permitiendo agregar nuevos registros, tocar cualquiera para editarlo o deslizar a la izquierda para eliminarlo.

---

## Requisitos

- macOS con **Xcode 15** o superior.
- **iOS 16+** (Simulador de iPhone o dispositivo físico).

## Instalación y ejecución

1. Clona el repositorio:
   ```bash
   git clone [https://github.com/](https://github.com/)<tu-usuario>/EJ2026FULLCRUD.git
   cd EJ2026FULLCRUD
   ```
2. Abre el proyecto en Xcode:
   ```bash
   open EJ2026FULLCRUD.xcodeproj
   ```
3. Selecciona un simulador de iPhone en la barra superior de Xcode.
4. Compila y ejecuta con **`Cmd + R`**.

