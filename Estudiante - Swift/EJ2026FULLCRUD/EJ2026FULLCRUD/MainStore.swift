//
//  MainStore.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import Combine 

class MainStore: ObservableObject {
    @Published public private(set) var usuario: String = ""
    
    public func setUsuario(nuevoUsuario: String){
        if nuevoUsuario.count > 0 {
            usuario = nuevoUsuario
        } else {
            usuario = ""
        }
    }
    
    public func logoutUsuario() {
        usuario = ""
    }
    
    var needsLogin: Bool {
        usuario.count == 0
    }
}
