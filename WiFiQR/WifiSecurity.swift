//
//  WifiSecurity.swift
//  wifiqr
//
//  Created by rdvt on 04/03/26.
//

import Foundation

/// Tipos de seguridad compatibles para redes WiFi.
enum WifiSecurity: String, CaseIterable, Identifiable {
    /// Seguridad WPA/WPA2/WPA3.
    case wpa = "WPA"
    /// Seguridad WEP (antigua).
    case wep = "WEP"
    /// Red abierta sin contraseña.
    case nopass = "nopass"
    
    var id: String { self.rawValue }
    
    /// Nombre descriptivo para mostrar en la interfaz de usuario.
    var title: String {
        switch self {
        case .wpa: return "WPA/WPA2/WPA3"
        case .wep: return "WEP"
        case .nopass: return "Abierta (Sin Clave)"
        }
    }
}

/// Estructura que representa la configuración de una red WiFi para su exportación a QR.
struct WiFiConfig {
    /// Nombre de la red (Service Set Identifier).
    var ssid = ""
    /// Contraseña de la red.
    var password = ""
    /// Tipo de seguridad de la red.
    var security: WifiSecurity = .wpa
    
    /// Genera la cadena de texto formateada según el estándar internacional para QRs de WiFi.
    /// - Formato: `WIFI:S:<ssid>;T:<tipo>;P:<password>;;`
    var qrString: String {
        if security == .nopass {
            return "WIFI:S:\(ssid);T:nopass;;"
        }
        return "WIFI:S:\(ssid);T:\(security.rawValue);P:\(password);;"
    }
}
