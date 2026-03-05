//
//  ContentView.swift
//  wifiqr
//
//  Created by rdvt on 04/03/26.
//

import SwiftUI

/// Vista principal de la aplicación que gestiona la interfaz de usuario para la generación de códigos QR.
struct ContentView: View {
    /// Selección del modo de generación (0 para Texto, 1 para WiFi).
    @State private var selection: Int = 0
    /// Almacena el texto o URL introducido por el usuario.
    @State private var rawText: String = ""
    /// Objeto de configuración para los datos de la red WiFi.
    @State private var wifi = WiFiConfig()
    
    /// Instancia del generador de lógica de códigos QR.
    private let generator = QRCodeGenerator()
    
    ///genera la cadena de texto final que se convertirá en QR basándose en la selección actual.
    var currentQRString: String {
        selection == 0 ? rawText : wifi.qrString
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Tipo de Contenido")) {
                    Picker("Modo", selection: $selection) {
                        Text("Texto / URL").tag(0)
                        Text("Configurar WiFi").tag(1)
                    }
                    .pickerStyle(.segmented)
                }
                
                if selection == 0 {
                    Section(header: Text("Datos del Código")) {
                        TextField("Introduce URL o texto", text: $rawText)
                            .autocapitalization(.none)
                    }
                } else {
                    Section(header: Text("Datos de la Red")) {
                        TextField("Nombre de Red (SSID)", text: $wifi.ssid)
                        SecureField("Contraseña", text: $wifi.password)
                        Picker("Seguridad", selection: $wifi.security) {
                            ForEach(WifiSecurity.allCases) { security in
                                Text(security.title).tag(security)
                            }
                        }
                    }
                }
                
                Section(header: Text("Vista Previa")) {
                    HStack {
                        Spacer()
                        if currentQRString.isEmpty && selection == 0 {
                            Text("Escribe algo para generar el QR")
                                .font(.caption)
                                .foregroundColor(.gray)
                        } else {
                            if let image = generator.generate(from: currentQRString) {
                                Image(uiImage: image)
                                    .interpolation(.none) //mantiene el QR nítido
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 200, height: 200)
                                    .contextMenu {
                                        Button(action: { UIPasteboard.general.image = image }) {
                                            Label("Copiar Imagen", systemImage: "doc.on.doc")
                                        }
                                    }
                            }
                        }
                        Spacer()
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Generador QR")
        }
    }
}
