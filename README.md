# Generador de Códigos QR para WiFi y Texto

Este proyecto es una aplicación sencilla en SwiftUI que permite generar códigos QR tanto para texto libre (o URLs) como para configuraciones de redes WiFi (siguiendo el estándar `WIFI:S:SSID;T:TYPE;P:PASS;;`).

## Características
- **Generación de QR para Texto/URL**: Convierte cualquier cadena de texto en un código QR.
- **Configuración WiFi**: Genera códigos QR que los smartphones pueden escanear para conectarse automáticamente a una red.
- **Vista Previa en Tiempo Real**: El QR se actualiza a medida que escribes.
- **Alta Calidad**: Utiliza interpolación nula y escalado para asegurar que el código sea nítido.
