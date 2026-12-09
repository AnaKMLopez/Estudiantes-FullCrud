//
//  EstudianteDetalleViewModel.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import Combine
import CoreData

public class EstudianteDetalleViewModel: ObservableObject {
    @Published var estudiante: Estudiante
    @Published var Actualizando: Bool = false
    
    @Published var id: UUID
    @Published var firstName: String
    @Published var lastName: String
    @Published var major: String
    @Published var gpa: String
    @Published var credits: String
    
    var store: EstudianteStore
    
    init(estudiante: Estudiante, store: EstudianteStore){
        self.estudiante = estudiante
        self.firstName = estudiante.firstName
        self.lastName = estudiante.lastName
        self.major = estudiante.major
        self.gpa = String(estudiante.gpa)
        self.credits = String(estudiante.credits)
        self.id = estudiante.id
        self.store = store
    }
    
    @MainActor
    func Guardar() async {
        let estudianteActualizado = Estudiante(id: id, firstName: firstName, lastName:
            lastName, major: major, gpa: Double(gpa) ?? 0.0,
            credits: Int(credits) ?? 0)
        
        // await store.Actualizar(empleado: empleadoActualizado)
        Actualizando = true
        await store.Actualizar(estudiante: estudianteActualizado)
        Actualizando = false
    }
}
