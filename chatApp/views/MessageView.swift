//
//  MessageView.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI

struct MessageView: View {
    
    var message: Messages
    @State private var bubble = false
    var body: some View {
        VStack(alignment: bubble ? .trailing : .leading ){
            HStack{
                Text(message.text)
                    .foregroundStyle(.white)
                    .padding(10)
                    .background(bubble ? Color.blue :  Color.gray)
                    .cornerRadius(30)
            }
            .frame(maxWidth: 300, alignment: bubble ? .trailing : .leading)
            
            Text(message.username)
                .font(.caption)
                .foregroundStyle(.gray)
                .padding(bubble ? .trailing : .leading, 25)
        }
        .frame(maxWidth: .infinity, alignment: bubble ? .trailing : .leading)
        .padding(bubble ? .trailing : .leading)
        .padding(.horizontal, 10)
        .onAppear {
            let idUser = UserDefaults.standard.string(forKey: "idUser") ?? "Desconocido"
            if idUser == message.iduser {
                bubble = true
            }
        }
    }
}


