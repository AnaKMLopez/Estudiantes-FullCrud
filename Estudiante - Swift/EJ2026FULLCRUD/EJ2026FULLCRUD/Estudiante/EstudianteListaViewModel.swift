//
//  EstudianteListaViewModel.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import SwiftUI
import Combine

public class EstudianteListaViewModel: ObservableObject {
    var estudiantesStore: EstudianteStore
    
    init(store: EstudianteStore){
        estudiantesStore = store
    }
    
    var estudiantes: [Estudiante] {
        get {
            estudiantesStore.estudiantes
        }
    }
    
    @Published var isLoading = false
    @Published var isDeleting = false
    @Published var mostrarAgregar = false
    
    @MainActor
    func CargarEstudiantes() async {
        isLoading = estudiantes.count == 0
        Task{
            try? await Task.sleep(nanoseconds: 1 * NSEC_PER_SEC)
            await estudiantesStore.CargarEstudiante()
            //isLoading = false
        }
        isLoading = false
    }
    
    @MainActor
    func BorrarElemento(index: IndexSet) async {
        isDeleting = true
        Task {
            try? await Task.sleep(nanoseconds: 1 * NSEC_PER_SEC)
            await estudiantesStore.Borrar(index: index)
            await estudiantesStore.CargarEstudiante()
            isDeleting = false
        }
    }
}
