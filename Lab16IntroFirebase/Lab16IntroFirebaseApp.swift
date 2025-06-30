//
//  Lab16IntroFirebaseApp.swift
//  Lab16IntroFirebase
//
//  Created by Mac04 on 30/06/25.
//

import SwiftUI
import FirebaseCore // Asegúrate de importar FirebaseCore

@main
struct Lab16IntroFirebaseApp: App {
    
    // Inicializa Firebase en el inicializador
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
