//
//  EstudianteNuevoView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import SwiftUI
import Combine
import CoreData

struct EstudianteNuevoView: View {
    @EnvironmentObject var vm: EstudianteNuevoViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        VStack {
            Text("Estudiante")
                .font(.system(.largeTitle, design: .rounded))
                .bold()
                .padding(.bottom, 30)
            
            FormField(fieldName: "Nombre", fieldValue: $vm.firstName) // Thread 1: Fatal error: No ObservableObject of type EstudianteDetalleViewModel found.
            // A View.environmentObject(_:) for EstudianteDetalleViewModel may be missing as an ancestor of this view.
            FormField(fieldName: "Apellido", fieldValue: $vm.lastName)
            FormField(fieldName: "Carrera", fieldValue: $vm.major)
            FormField(fieldName: "GPA", fieldValue: $vm.gpa)
            FormField(fieldName: "Créditos", fieldValue: $vm.credits)
            
            Button(action: {
                Task {
                    await vm.GuardarEstudiante()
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
            .padding(.top,50)
            Spacer()
        }
    }
}

struct EstudianteNuevoView_Previews: PreviewProvider {
    static var previews: some View {
        EstudianteNuevoView().LoadAppEnviroment()
    }
}
