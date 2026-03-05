//
//  QRCodeGenerator.swift
//  wifiqr
//
//  Created by rdvt on 04/03/26.
//

import SwiftUI
import CoreImage

/// Clase responsable de la lógica de generación de imágenes de códigos QR utilizando CoreImage.
class QRCodeGenerator {
    /// Contexto de Core Image para el renderizado de la imagen.
    private let context = CIContext()
    
    /// Genera una imagen `UIImage` a partir de una cadena de texto dada.
    /// - Parameter string: El contenido que se codificará en el QR.
    /// - Returns: Una `UIImage` nítida si la generación fue exitosa; de lo contrario, `nil`.
    func generate(from string: String) -> UIImage? {
        let data = Data(string.utf8)
        // Utilizamos el filtro nativo de iOS para QR.
        guard let filter = CIFilter(name: "CIQRCodeGenerator") else { return nil }
        filter.setValue(data, forKey: "inputMessage")
        
        //nivel de corrección de errores 'H' (High / Alto).
        //permite que el QR sea legible incluso si está parcialmente dañado o sucio.
        filter.setValue("H", forKey: "inputCorrectionLevel")

        if let outputImage = filter.outputImage {
            //Escalamos la imagen para evitar el desenfoque, ya que el output original es muy pequeño.
            let scaleX = 10.0
            let scaleY = 10.0
            let transformedImage = outputImage.transformed(by: CGAffineTransform(scaleX: scaleX, y: scaleY))
            
            //esta es la representación final en CGImage para convertirla a UIImage.
            if let cgImage = context.createCGImage(transformedImage, from: transformedImage.extent) {
                return UIImage(cgImage: cgImage)
            }
        }
        return nil
    }
}
