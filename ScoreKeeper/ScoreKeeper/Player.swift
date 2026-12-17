

import SwiftUI

struct ContentView: View {
    @State private var players:[Player]=[
        Player(name:"Ammulu",score:0),
        Player(name:"Pinky",score:0),
        Player(name:"Varsha",score:0)
    ]
    var body: some View {
        VStack(alignment: .leading){
            Text("Score Keeper").font(.title)
            Grid{
                GridRow{
                    Text("player")
                        .gridColumnAlignment(.leading)
                    Text("Score")
                }
                .font(.headline)
                ForEach($players){ $player in
                    GridRow{
                        TextField("Name",text:
                                    $player.name)
                        Text("\(player.score)")
                        Stepper("\(player.score)",value:$player.score).labelsHidden()
                    }
                }
            }
            .padding(.vertical)
           
            Button("Add Player",systemImage: "plus"){
                players.append(Player(name:"",score:0))
            
            }
            Spacer()
        }
        .padding(.bottom)
    
    }
}

#Preview {
    ContentView()
}
