//
//  FormComponents.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import SwiftUI

struct FormComponents: View {
    var fieldName = ""
    @Binding var fieldValue: String
    var isSecure = false
    
    var body: some View {
        VStack{
            if isSecure {
                SecureField(fieldName, text: $fieldValue)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .padding(.horizontal)
            } else {
                TextField(fieldName, text: $fieldValue)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .padding(.horizontal)
            }
            Divider()
                .frame(height: 1)
                .background(Color(red: 240/255, green: 240/255, blue: 240/255))
                .padding(.horizontal)
        }
    }
}

struct RequierementText: View {
    var iconName = "xmark.square"
    var iconColor = Color(red: 253/255, green: 193/255, blue: 104/255)
    var text = ""
    var isStrikeThrough = false
    var body: some View {
        HStack{
            Image(systemName: iconName)
                .foregroundColor(iconColor)
            Text(text)
                .font(.system(.body, design: .rounded))
                .foregroundColor(.secondary)
                .strikethrough(isStrikeThrough)
            Spacer()
        }
    }
}

struct FormComponents_Previews: PreviewProvider {
    @State static var usuario = "hello"
    
    static var previews: some View {
        VStack{
            FormField(fieldName: "Usuario", fieldValue: $usuario)
            RequierementText(iconName: "trash.square", text: "deben ser 4 chars")
                .padding()
            RequierementText(text: "deben ser 4 chars", isStrikeThrough: true)
                .padding()
        }
    }
}
