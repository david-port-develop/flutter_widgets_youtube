# YouTube Music UI Clone con Flutter

Este proyecto es una maqueta de la interfaz de usuario (UI) de la aplicación de escritorio/web de YouTube Music, desarrollada con Flutter. El objetivo es demostrar cómo estructurar una aplicación de escritorio compleja y crear componentes de UI reutilizables.



## 🚀 Características

- **Diseño de 3 Paneles:** Replica la estructura principal de YouTube Music con:
  - Una barra de navegación vertical a la izquierda.
  - Un área de contenido principal desplazable.
  - Una barra de reproducción fija en la parte inferior.
- **Navegación Vertical:** Uso de `NavigationRail` para los enlaces principales de la aplicación (Inicio, Explorar, Biblioteca).
- **Contenido Dinámico:** El área principal muestra carruseles de contenido generados programáticamente.
- **Componentes Reutilizables:** El widget `ContentCarousel` se puede usar para mostrar cualquier tipo de lista de contenido horizontal.
- **Estilo Personalizado:** Fondos con gradientes, íconos personalizados y un tema oscuro general para imitar la apariencia de la aplicación original.
- **Barra de Reproducción Fija:** Una barra inferior persistente con controles de reproducción, información de la canción y un control de volumen.

## 📂 Estructura del Proyecto

El proyecto está organizado en varios widgets, cada uno responsable de una parte específica de la interfaz:

- `lib/`
  - `main.dart`: El punto de entrada de la aplicación. Configura `MaterialApp` y el tema global.
  - `youtube_music_scaffold.dart`: El widget principal que ensambla la estructura de la aplicación (nav rail, contenido, barra de reproducción).
  - `left_nav_rail.dart`: Define la barra de navegación vertical de la izquierda.
  - `main_content_area.dart`: Contiene la barra de búsqueda y los carruseles de contenido. Es el área central y desplazable.
  - `content_carousel.dart`: Un widget reutilizable para mostrar una fila horizontal de elementos (por ejemplo, álbumes).
  - `bottom_player_bar.dart`: La barra de reproducción fija en la parte inferior de la pantalla.

## 🛠️ Widgets Clave Utilizados

- `Scaffold`: Como esqueleto principal de la página.
- `Column` y `Row`: Para la disposición general de los paneles.
- `Expanded`: Para permitir que el área de contenido principal ocupe el espacio disponible.
- `NavigationRail`: Para la barra de navegación lateral.
- `ListView.builder`: Para crear las listas de contenido horizontales de manera eficiente.
- `BoxDecoration` (con `LinearGradient`): Para crear el sutil fondo degradado en el área de contenido.
- `Stack`: Utilizado en los ítems del carrusel para superponer elementos (aunque en este código no se usa, es común para poner un botón de "play" sobre la imagen).
- `Slider`: Para el control de volumen.

## 🏃‍♂️ Cómo Ejecutar el Proyecto

1.  **Clona el repositorio:**
    ```bash
    git clone <URL_DEL_REPOSITORIO>
    ```

2.  **Navega al directorio del proyecto:**
    ```bash
    cd flutter_widgets_airbnb
    ```

3.  **Instala las dependencias:**
    ```bash
    flutter pub get
    ```

4.  **Ejecuta la aplicación:**
    Asegúrate de tener un dispositivo conectado o un emulador en ejecución (para web, puedes usar `chrome`).
    ```bash
    flutter run
    ```
    Para ejecutar específicamente en un dispositivo de escritorio:
    ```bash
    flutter run -d windows  # o macos, o linux
    ```