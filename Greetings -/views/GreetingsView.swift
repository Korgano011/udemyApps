//
//  ContentView.swift
//  Greetings
//
//  Created by Thomas Daly on 3/30/26.
//

import SwiftUI

struct GreetingsView: View {
    
    var body: some View {
        
        ZStack {
            BackgroundView()
            
            VStack(alignment: .leading) {
                // Title
                TitleView()
                
                Spacer()
                
                MessagesView()
                
               Spacer()
               Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    GreetingsView()
        
}
