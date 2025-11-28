//
//  UsernameView.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI

struct UsernameView: View {
    @EnvironmentObject var login : MessagesViewModel
    @State private var name = ""
    var body: some View {
        ZStack{
            Color.blue.edgesIgnoringSafeArea(.all)
            VStack{
                Text("Chat app")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold(true)
                    .padding(.top, 30)
                TextField("Username", text: $name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                Button(action: {
                    UserDefaults.standard.setValue(name, forKey: "username")
                    UserDefaults.standard.setValue(UUID().uuidString, forKey: "idUser")
                    login.showChatApp = true
                }) {
                    Text("Enter")
                        .foregroundColor(.black)
                        .font(.title)
                        .padding()
                        .frame(width: 150, height: 50)
                }.buttonStyle(.borderedProminent)
                    .tint(.white)
                    .padding(.top)
                
                Spacer()
                
            }
            .padding(.all)
        }
    }
}

#Preview {
    UsernameView()
}
