//
//  EJ2026FULLCRUDApp.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 06/03/26.
//

import SwiftUI
import CoreData

@main
struct EJ2026FULLCRUDApp: App {
    init(){
    }
    var body: some Scene {
        WindowGroup {
            MainView().LoadAppEnviroment()
        }
    }
}

extension View {
    func LoadAppEnviroment() -> some View {
        let mainStore: MainStore = MainStore()
        let persistenceController = PersistenceController.shared
        let estudianteStore: EstudianteStore = EstudianteStore(container: persistenceController.container)
        
        /* Task{
            await estudianteStore.Agregar(nuevoEstudiante: Estudiante(firstName: "Ana", lastName: "Millan", major: "adaj", gpa: 0.0, credits: 1))
        }*/
        // mainStore.setUsuario (nuevoUsuario: "Ana")
        
        let mainView: MainViewModel = MainViewModel(mainStore: mainStore)
        let loginVM: LoginViewModel = LoginViewModel(mainStore: mainStore)
        let estudianteListaVM: EstudianteListaViewModel = EstudianteListaViewModel(store: estudianteStore)
        let estudianteCrearVM: EstudianteNuevoViewModel = EstudianteNuevoViewModel(estudianteStore: estudianteStore)
        // let estudianteDetalleVM: EstudianteDetalleViewModel = EstudianteDetalleViewModel(estudiante: Estudiante, store: estudianteStore)
        
        return self.environmentObject(mainStore)
            .environmentObject(mainView)
            .environmentObject(loginVM)
            .environmentObject(estudianteListaVM)
            .environmentObject(estudianteCrearVM)
            //.environmentObject(estudianteDetalleVM)
            .environment(\.managedObjectContext, persistenceController.container.viewContext)
    }
}
