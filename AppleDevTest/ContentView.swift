//  ContentView.swift
//  CardGame
//  Created by Brett Nenninger on 11/28/25.
import SwiftUI
struct ContentView: View {
    
    @State var playerCard = "card14"
    @State var cpuCard = "card10"
    @State var playerScore = 0
    @State var cpuScore = 0

    var body: some View {
        ZStack {
            Image("background-plain")
            VStack {
                Spacer()
                Image("logo")
                Spacer()
                HStack  {
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                Spacer()
                //                Image("button")
                Button  {
                    print("Deals tapped1")
                    dealCards()
                } label: {
                    Image("button")
                }
                Spacer()
                HStack{
                    Spacer()
                    VStack {
                        Text("Player")
                            .font(.headline)
                            .padding(.bottom)
                        Text(String(playerScore))
                            .font(.largeTitle)
                    }
                    Spacer()
                    VStack {
                        Text("CPU")
                            .font(.headline)
                            .padding(.bottom)
                        Text( String(cpuScore) )
                            .font(.largeTitle)
                    }
                    Spacer()
                }
                .foregroundStyle(Color(.white))
                Spacer()
            }
            .padding()
        }
    }
    func dealCards() {
        print("here")
        let playerCardRandom = Int.random(in: 2...14)
        let cpuCardRandom = Int.random(in: 2...14)

        playerCard = "card" + String(playerCardRandom)
        cpuCard = "card" + String(cpuCardRandom)
        
        if playerCardRandom > cpuCardRandom {
            playerScore += 1
            print("Player Score " + String(playerScore))
        }
        else if cpuCardRandom > playerCardRandom {
            cpuScore += 1
            print("CPU Score " + String(cpuScore))
        }
    }
}
#Preview {
    ContentView()
}
