//
//  ContentView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 06/03/26.
//

import SwiftUI

struct ContentView: View {
    @State private var usuario = ""
    @State private var password = ""
    
    var body: some View {
        VStack {
            Text("Log In")
                .font(.system(.largeTitle, design: .rounded))
                .bold()
                .padding(.bottom, 30)
            
            FormField(fieldName: "Usuario", fieldValue: $usuario)
            RequirementText(text:"Debe de ser 4 Caracteres")
                .padding()
            
            FormField(fieldName: "Password", fieldValue: $password, isSecure: true)
            VStack {
                RequirementText(iconName: "lock.open", text: "Un minimo de 8 caracteres", isStrikeThrough: true)
                RequirementText(iconName: "lock.open", text: "Uno de los caracteres debe de ser mayuscula")
            }
            
            .padding()
            Button(action: {
                
            }){
                Text("Entrar")
                    .font(.system(.body, design: .rounded))
                    .foregroundStyle(Color.white)
                    .bold()
                    .padding()
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .background(
                        LinearGradient(gradient: Gradient(colors: [
                            Color(red:251/255, green: 128/255, blue: 128/255),
                            Color(red:253/255, green: 193/255,blue: 104/255)
                        ]), startPoint: .leading, endPoint: .trailing)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    )
            }
            .padding(.top, 50)
            Spacer()
        }
    }
}

struct FormField : View {
    var fieldName = ""
    @Binding var fieldValue : String
    
    var isSecure = false
    
    var body: some View {
        VStack {
            if isSecure {
                SecureField(fieldName, text: $fieldValue)
                    .font(.system(size:20, weight: .semibold,design: .rounded))
                    .padding(.horizontal)
            } else {
                TextField(fieldName, text: $fieldValue)
                    .font(.system(size:20, weight: .semibold,design: .rounded))
                    .padding(.horizontal)
            }
            
            Divider()
                .frame(height: 1)
                .background(Color(red: 240/255, green: 240/255, blue: 240/255))
                .padding(.horizontal)
        }
    }
}


struct RequirementText: View {
    var iconName = "xmark.square"
    var iconColor = Color(red:251/255, green: 128/255, blue: 128/255)
    
    var text = ""
    var isStrikeThrough = false
    
    var body : some View {
        HStack {
            Image(systemName: iconName)
                .foregroundColor(iconColor)
            Text(text)
                .font(.system(.body, design: .rounded))
                .foregroundStyle(.secondary)
                .strikethrough(isStrikeThrough)
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
