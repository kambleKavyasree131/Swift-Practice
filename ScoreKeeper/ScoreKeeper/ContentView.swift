//
//  ContentView.swift
//  ScoreKeeper
//
//  Created by Ankala pavan sai teja on 16/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var players: [String] = ["kavya","Priya","Nandu","Sweety","Gayu"]
    @State private var scores: [Int] = [0,0,0,0,0]
    var body: some View {
        VStack {
            ForEach(0..<players.count, id: \.description){ index in
                TextField("Name",text: $players[index])
                Stepper("\(scores[index])",value: $scores[index])
            }
            
            Button("Add Player",systemImage: "plus") {
                players.append("")
                scores.append(0)
            }
           Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
