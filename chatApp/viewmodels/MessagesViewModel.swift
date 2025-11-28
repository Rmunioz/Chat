//
//  MessagesViewModel.swift
//  chatApp
//
//  Created by Rosa Delia Correa Muñoz on 19/11/25.
//

import Foundation
import FirebaseFirestore

class MessagesViewModel: ObservableObject {
    @Published var showChatApp = false // dividir la vista de usuario
    @Published var messages: [Messages] = []
    // variable para saber el ultimo msj, esto va a servir para que en la vista el scrollview se posicione en el ultimo msj y no en el primero y asi evitar que para ver el ultimo (que es el que interesa) tengas que deslizar hacia abajo
    @Published var lastMessage = ""
    
    //instanciar firestore
    let db = Firestore.firestore()
    
    // constructor de la clase, se ejecuta una sola vez cuando el viewmodel se crea
    init(){
        getMessages()
    }
    
    func getMessages(){
        db.collection("messages").addSnapshotListener { (QuerySnapshot, error) in
            guard let documents = QuerySnapshot?.documents else {
                print("No se pudieron obtener los documentos")
                return
            }
            self.messages = documents.compactMap({document -> Messages? in
                do{
                    return try document.data(as: Messages.self)
                }catch{
                    print(error)
                    return nil
                }
            })
            self.messages.sort {$0.timestamp<$1.timestamp}
            if let id = self.messages.last?.id{
                self.lastMessage = id
            }
        }
    }
    
    
    func sendMessage(text: String){
        do{
            guard let idUser = UserDefaults.standard.string(forKey: "idUser") else {return}
            guard let username = UserDefaults.standard.string(forKey: "username") else {return}
            let newMessage = Messages(id: "\(UUID())", text: text, username: username, iduser: idUser, timestamp: Date())
            
            try db.collection("messages").document(newMessage.id).setData(from: newMessage)
        }catch let error as NSError{
            print (error.localizedDescription)
        }
    }
}
