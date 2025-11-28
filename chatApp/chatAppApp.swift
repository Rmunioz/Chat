//
//  chatAppApp.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct chatAppApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    
    var body: some Scene {
        let login = MessagesViewModel()
        
        WindowGroup {
            ContentView().environmentObject(login)  
        }
    }
}
