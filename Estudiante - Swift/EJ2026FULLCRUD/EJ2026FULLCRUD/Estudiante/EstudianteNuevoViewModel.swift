//
//  EstudianteNuevoViewModel.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import SwiftUI
import Combine

class EstudianteNuevoViewModel: ObservableObject {
    var estudianteStore: EstudianteStore
    
    init(estudianteStore: EstudianteStore){
        self.estudianteStore = estudianteStore
    }
    
    @Published var estudiante: Estudiante? = nil
    @Published var firstName: String=""
    @Published var lastName: String=""
    @Published var major: String=""
    @Published var gpa: String=""
    @Published var credits: String=""
    
    @MainActor
    func GuardarEstudiante() async {
        await estudianteStore.Agregar(nuevoEstudiante: Estudiante(firstName:
            firstName, lastName: lastName, major: major, gpa: Double(gpa) ?? 0.0,
            credits: Int(credits) ?? 0))
        
        await estudianteStore.CargarEstudiante()
    }
}
