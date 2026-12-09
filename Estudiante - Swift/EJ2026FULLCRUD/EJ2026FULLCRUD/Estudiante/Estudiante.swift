//
//  Estudiante.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation

struct Estudiante: Identifiable {
    // var id: ObjectIdentifier
    var id = UUID()
    var firstName: String
    var lastName: String
    var major: String
    var gpa: Double
    var credits: Int
}
