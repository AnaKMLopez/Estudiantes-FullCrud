//
//  LoginView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import SwiftUI
import Combine

struct LoginView: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var usuario = ""
    @State private var password = ""
    @EnvironmentObject var vm: LoginViewModel
    
    var body: some View {
        VStack {
            Text("Log in")
                .font(.system(.largeTitle, design: .rounded))
                .bold()
                .padding(.bottom, 30)
            
            FormField(fieldName: "Usuario", fieldValue: $vm.usuario)
            RequierementText(
                iconColor: vm.esusuarioValido ? Color.secondary : Color(red: 251/255, green: 128/255, blue: 128/255),
                text: "Deben ser 4 caracteres",
                isStrikeThrough: vm.esusuarioValido)
            .padding()
            
            FormField(fieldName: "Password", fieldValue: $vm.password, isSecure: true)
            
            VStack{
                RequierementText(
                    iconName: "lock.open",
                    iconColor: vm.esPass8caracteres ? Color.secondary : Color(red: 251/255, green: 128/255, blue: 128/255),
                    text: "Un minimo de 8 caracteres",
                    isStrikeThrough: vm.esPass8caracteres)
                
                RequierementText(
                    iconName: "lock.open",
                    iconColor: vm.esPassConMayus ? Color.secondary : Color(red: 251/255, green: 128/255, blue: 128/255),
                    text: "Minimo una mayuscula",
                    isStrikeThrough: vm.esPassConMayus)
            }
            .padding()
            
            Button(action: {
                vm.validar()
                if vm.esValido(){
                    self.presentationMode.wrappedValue.dismiss()
                }
            }) {
                Text("Entrar")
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
        .padding(.top,50)
        Spacer()
        .alert(isPresented: $vm.showAlert){
            Alert(title: Text("Login incorrecto"), message: Text("Datos proporcionados son incorrectos"),
                  primaryButton: .default(Text("Ok")), secondaryButton: .cancel(Text("Cancelar")))
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        let mainStore = MainStore()
        let vm = LoginViewModel(mainStore: mainStore)
        LoginView().environmentObject(vm)
    }
}
