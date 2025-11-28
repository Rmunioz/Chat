//
//  sendView.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI

struct sendView: View {
    
    @StateObject var messageModel = MessagesViewModel()
    @State var message = ""
    
    var body: some View {
       
        HStack{
            TextField("Text your message", text: $message)
                .padding()
                .textFieldStyle(.roundedBorder)
                .autocorrectionDisabled(true)
            Button {
                print($message)
                messageModel.sendMessage(text: message)
                message = ""
            }label: {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.blue)
                    .padding(10)
                    .background(Color.blue.opacity(0.2))
                    .cornerRadius(50)
            }
        }.padding(.horizontal)
            .padding(.all)
    }
}

#Preview {
    sendView()
}
