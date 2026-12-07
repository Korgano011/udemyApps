//
//  LandscapeGreetingsView.swift
//  Greetings
//
//  Created by Thomas Daly on 4/3/26.
//

import SwiftUI

struct LandscapeGreetingsView: View {
    var body: some View {
        ZStack {
            BackgroundView()
            
            
            HStack {
                // Title
                VerticalTitleView()
                
                Spacer()
                
                MessagesView()
                
                
            }
            .padding()
        }
    }
}
    


#Preview {
    LandscapeGreetingsView()
}
