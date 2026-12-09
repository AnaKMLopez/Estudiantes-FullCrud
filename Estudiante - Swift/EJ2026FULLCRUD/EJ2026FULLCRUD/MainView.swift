//
//  MainView.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//


import SwiftUI
import Combine

struct MainView: View {
    //@State private var showLogin = true
    @EnvironmentObject var mainStore: MainStore
    @EnvironmentObject var vm: MainViewModel
    //@State var needsLogin = true
    // @State var vmLogin = LoginViewModel()
    
    var body: some View {
        NavigationView{
            List{
                if vm.needsLogin{
                    Text("Hello, youre not logged in!")
                    Button(action: {
                        vm.showLogin = true
                    }) {
                        Text("Mostrar login")
                    }
                }
                else {
                    Text("Hello \(vm.usuario)")
                    
                    NavigationLink(destination: EstudianteListaView()){
                        Text("Estudiantes")
                    }
                }
            }
        }
        .sheet(isPresented: $vm.needsLogin){
            LoginView()
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var store: MainStore = MainStore()
    
    static var mainViewModel: MainViewModel {
        return MainViewModel(mainStore:store)
    }
    
    static var loginVM: LoginViewModel {
        return LoginViewModel(mainStore: store)
    }
    
    static var previews: some View {
        MainView().environmentObject(mainViewModel)
            .environmentObject(loginVM)
    }
}
