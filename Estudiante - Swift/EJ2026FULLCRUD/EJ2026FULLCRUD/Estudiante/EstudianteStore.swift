//
//  EmpleadoStore.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//


import Foundation
import CoreData
import SwiftUI
import Combine

class EstudianteStore: ObservableObject {
    private var persistanceContainer: NSPersistentContainer
    
    init (container: NSPersistentContainer){
        persistanceContainer = container
    }
    
    @Published var estudiantes: [Estudiante] = []
    @Published var isLoading = false
    
    @MainActor
    func CargarEstudiante() async {
        let request = NSFetchRequest<EstudianteDTO>(entityName: "EstudianteDTO")
        do {
            let estudiantesdtos = try persistanceContainer.viewContext.fetch(request)
            estudiantes = estudiantesdtos.map {
                Estudiante(id: $0.id ?? UUID(),
                           firstName: $0.firstName ?? "",
                           lastName: $0.lastName ?? "",
                           major: $0.major ?? "",
                           gpa: Double($0.gpa),
                           credits: Int($0.credits))
            }
        } catch let error {
            print("Error fetching data from coredata: \(error)")
        }
    }
    
    @MainActor
    func Agregar(nuevoEstudiante: Estudiante) async {
        do {
            //Posible error
            // let newEmpleadoDTO = EmpleadoDTO(context: persistanceContainer.viewContext)
            let newEstudianteDTO = EstudianteDTO(context: persistanceContainer.viewContext)
            
            newEstudianteDTO.firstName = nuevoEstudiante.firstName
            newEstudianteDTO.lastName = nuevoEstudiante.lastName
            newEstudianteDTO.major = nuevoEstudiante.major
            newEstudianteDTO.gpa = nuevoEstudiante.gpa
            newEstudianteDTO.credits = Int32(nuevoEstudiante.credits)
            newEstudianteDTO.id = nuevoEstudiante.id
            
            // do {
            try persistanceContainer.viewContext.save()
        } catch let error {
            print("Error agregando estudiante a coredata: \(error)")
        }
    }
    
    @MainActor
    func Actualizar(estudiante: Estudiante) async {
        do {
            let request = NSFetchRequest<EstudianteDTO>(entityName: "EstudianteDTO")
            request.predicate = NSPredicate(format: "id = %@", estudiante.id as CVarArg)
            
            if let estudianteDTO = try persistanceContainer.viewContext.fetch(request).first {
                estudianteDTO.firstName = estudiante.firstName
                estudianteDTO.lastName = estudiante.lastName
                estudianteDTO.major = estudiante.major
                estudianteDTO.gpa = estudiante.gpa
                estudianteDTO.credits = Int32(estudiante.credits)
                
                try persistanceContainer.viewContext.save()
            }
        } catch let error {
            print("Error actualizando estudiante: \(error)")
        }
    }
    
    @MainActor
    func Borrar(index: IndexSet) async {
        if let idToDelete = index.map({self.estudiantes[$0].id}).first {
            do {
                let request = NSFetchRequest<EstudianteDTO>(entityName: "EstudianteDTO")
                request.predicate = NSPredicate(format: "id = %@", idToDelete as CVarArg)
                let estudiantesdtos = try persistanceContainer.viewContext.fetch(request)
                estudiantesdtos.forEach(persistanceContainer.viewContext.delete)
                
                try persistanceContainer.viewContext.save()
            } catch let error {
                print("Error borrando estudiante: \(error)")
            }
        }
    }
}
