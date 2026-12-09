//
//  LoginViewModel.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import SwiftUI
import Combine

class LoginViewModel: ObservableObject{
    @Published var usuario = ""
    @Published var esusuarioValido = false
    @Published var password = ""
    @Published var esPass8caracteres = false
    @Published var esPassConMayus = false
    @Published var showAlert = false
    @Published var isLogged = false
    
    var mainStore: MainStore
    private var cancellableSet: Set<AnyCancellable> = []
    
    init(mainStore: MainStore){
        self.mainStore = mainStore
        
        $usuario
            .receive(on: RunLoop.main)
            .map{ usuario in
                return usuario.count >= 4
            }
            .assign(to: \.esusuarioValido, on: self)
            .store(in: &cancellableSet)
        
        $password
            .receive(on: RunLoop.main)
            .map{ password in
                return password.count >= 8
            }
            .assign(to: \.esPass8caracteres, on: self)
            .store(in: &cancellableSet)
        
        $password
            .receive(on: RunLoop.main)
            .map{ password in
                let regPatter = ".*[A-Z]+.*"
                if let _ = password.range(of: regPatter, options: .regularExpression){
                    return true
                } else {
                    return false
                }
            }
            .assign(to: \.esPassConMayus, on: self)
            .store(in: &cancellableSet)
    }
    
    func validar() {
        if esValido(){
            self.mainStore.setUsuario(nuevoUsuario: usuario)
        } else {
            showAlert = true
        }
    }
    
    func esValido() -> Bool{
        return esPass8caracteres && esusuarioValido && esPassConMayus
    }
}
