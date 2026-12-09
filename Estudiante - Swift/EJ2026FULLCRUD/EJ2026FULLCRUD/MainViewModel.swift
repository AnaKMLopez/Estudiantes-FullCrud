//
//  MainViewModel.swift
//  EJ2026FULLCRUD
//
//  Created by AKML on 08/03/26.
//

import Foundation
import SwiftUI
import Combine 

class MainViewModel: ObservableObject{
    // @EnvironmentObject var mainStore: MainStore
    //@EnvironmentObject
    var mainStore: MainStore
    @Published var showLogin:Bool
    
    init(mainStore: MainStore){
        self.mainStore = mainStore
        self.showLogin = true
    }
    
    public var usuario:String {
        mainStore.usuario
    }
    
    public var needsLogin:Bool {
        get {
            mainStore.needsLogin
        }
        set(newValue){
            if(newValue){
                mainStore.logoutUsuario()
            }
        }
    }
}
