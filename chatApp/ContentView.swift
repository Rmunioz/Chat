//
//  ContentView.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var login : MessagesViewModel
    var body: some View {
        
        // group es como una carpeta para meter varias vistas
        return Group{
            if login.showChatApp{
                ChatView()
            }else{
                UsernameView()
            }
            
        }.onAppear{
            if (UserDefaults.standard.object(forKey: "username") != nil){
                login.showChatApp = true
            }
            
        }
    }
}

