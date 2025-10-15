//
//  ContentView.swift
//  World Play
//
//  Created by Daniell Escareno on 10/3/25.
//

import SwiftUI

struct ContentView: View {
    @State private var words = Words()
    var body: some View {
        NavigationView {
            VStack {
                Text("please enter the required words below")
                HStack {
                    CustomTextField(placeholder: "adjective", variable: $words.adjective0)
                    CustomTextField(placeholder: "adjective", variable: $words.adjective1)
                    CustomTextField(placeholder: "type of brid", variable: $words.bird)
                }
                HStack {
                    CustomTextField(placeholder: "room", variable: $words.room)
                    CustomTextField(placeholder: "past verb", variable: $words.verb0)
                    CustomTextField(placeholder: "verb", variable: $words.verb1)
                }
                HStack {
                    CustomTextField(placeholder: "relative", variable: $words.Name0)
                    CustomTextField(placeholder: "noun", variable: $words.noun1)
                    CustomTextField(placeholder: "drink", variable: $words.liquid0)
                }
                HStack {
                    CustomTextField(placeholder: "verb ending", variable: $words.verb2)
                    CustomTextField(placeholder: "body part", variable: $words.pluar)
                    CustomTextField(placeholder: "plural noun", variable: $words.noun2)
                }
                HStack {
                    CustomTextField(placeholder: "verb ending in ing", variable: $words.verb3)
                    CustomTextField(placeholder: "noun", variable: $words.noun3)
                }
                Spacer()
                NavigationLink("Next", destination: StoryView(words: words))
            }
        }
        .navigationTitle("World Play")
    }
}


#Preview {
    ContentView()
}

struct CustomTextField: View {
    let placeholder: String
    let variable : Binding<String>
    var body: some View {
        TextField(placeholder, text: variable)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .autocapitalization(.none)
    }
}

struct Words {
    var noun0 = ""
    var noun1 = ""
    var noun2 = ""
    var noun3 = ""
    
    var bird = ""
    
    var room = ""
    
    var verb0 = ""
    var verb1 = ""
    var verb2 = ""
    var verb3 = ""
    
    var pluar = ""
    
    var adjective0 = ""
    var adjective1 = ""
    
    var Name0 = ""
    var liquid0 = ""
}
