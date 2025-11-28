//
//  ChatView.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import SwiftUI


struct ChatView: View {
    
    @EnvironmentObject var login: MessagesViewModel
    @StateObject var messagesModel = MessagesViewModel()
    @State var username: String = ""
    
    var body: some View {
        NavigationStack{
            VStack{
                ScrollViewReader{ proxy in
                    ScrollView{
                        ForEach(messagesModel.messages){ message in
                            MessageView(message: message)
                        }
                    }.padding(.top,10)
                        .onChange(of: messagesModel.lastMessage) {id in
                            withAnimation{
                                proxy.scrollTo(id, anchor: .bottom)
                            }
                        }
                }
                    sendView()
                }.navigationTitle(username)
                    .toolbar{
                        Button("Exit"){
                            DispatchQueue.main.async {
                                UserDefaults.standard.removeObject(forKey: "username")
                                UserDefaults.standard.removeObject(forKey: "idUser")
                                login.showChatApp = false
                            }
                            
                        }
                    }.onAppear {
                        username = UserDefaults.standard.string(forKey: "username") ?? "User"
                    }
            }
        }
    }
    
    #Preview {
        ChatView()
    }
