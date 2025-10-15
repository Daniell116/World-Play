//
//  StoryView.swift
//  World Play
//
//  Created by Daniell Escareno on 10/3/25.
//

import SwiftUI

struct StoryView: View {
    let words : Words
    var body: some View {
        Text(writeStory())
    }
    func writeStory() -> String {
        return "It was a \(words.adjective0), cold November day. I woke up to the \(words.adjective1) smell of \(words.bird) " + "roasting in the \(words.room) downstairs. I \(words.verb1) " + " down the stairs to see if I could help \(words.verb0) " + "the dinner. My mom said, “See if \(words.Name0) needs a fresh \(words.noun1). so I carried a tray of glass full of  \(words.liquid0) into the  \(words.verb1) room. when I got there I couldn`t belive my \(words.pluar)! There were \(words.noun2) \(words.verb2) on the \(words.noun3)!"
    }
    
}
#Preview {
    StoryView(words: Words())
}

