//
//  EstudianteDetalleView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import SwiftUI

struct EstudianteDetalleView: View {
    @ObservedObject var vm: EstudianteDetalleViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            VStack{
                Text("Estudiante")
                    .font(.system(.largeTitle, design: .rounded))
                    .bold()
                    .padding(.bottom, 30)
                
                FormField(fieldName: "Nombre", fieldValue: $vm.firstName)
                FormField(fieldName: "Apellido", fieldValue: $vm.lastName)
                FormField(fieldName: "Carrera", fieldValue: $vm.major)
                FormField(fieldName: "GPA", fieldValue: $vm.gpa)
                FormField(fieldName: "Créditos", fieldValue: $vm.credits)
                
                Button(action: {
                    Task {
                        await vm.Guardar()
                        self.presentationMode.wrappedValue.dismiss()
                    }
                }) {
                    Text("Guardar")
                        .font(.system(.body, design: .rounded))
                        .foregroundColor(.white)
                        .bold()
                        .padding()
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .background(
                            LinearGradient(gradient: Gradient(colors: [Color(red: 251/255, green: 128/255, blue: 128/255), Color(red: 253/255, green: 193/255, blue: 104/255)]), startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(10)
                        .padding(.horizontal)
                }
            }
        }
    }
}
