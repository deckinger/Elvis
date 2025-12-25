//
//  ContentView.swift
//  YouAreAwesome
//
//  Created by Adam Deckinger on 12/21/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var imageName = ""
    @State private var message = ""
    
    var body: some View {
        VStack {
            
            Text("What's So Funny 'Bout")
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundColor(.purple)
            
            Spacer()
            
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .foregroundStyle(.black)
                .frame(width: 300, height: 300)
            
            Text(message)
                .font(.largeTitle)
                .fontWeight(.black)
                .foregroundColor(.purple)
            
            Spacer()
            
            HStack {
                Button("Peace") {
                    message = "Peace"
                    imageName = "peacesign"
                }
                
                Button("Love") {
                    imageName = "heart"
                    message = "Love"
                }
                
                Button("Understanding") {
                    imageName = "lightbulb"
                    message = "Understanding"
                }
            }
            .buttonStyle(.borderedProminent)
            .font(.title2)
            .fontWeight(.medium)
            .tint(.purple)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
