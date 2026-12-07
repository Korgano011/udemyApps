//
//  GreetingsTextView.swift
//  Greetings
//
//  Created by Thomas Daly on 4/3/26.
//

import SwiftUI
import TipKit

struct GreetingsTextView: View {
    
    @Binding var subtitle: LocalizedStringKey
    let subtitles: [LocalizedStringKey] = [
        "Exploring iOS Programming",
        "Learning how to bake",
        "Programming recipes",
        "A quest for knowledge",
        "Doing a survey of the cruise lines",
        "Taking a cruise to Bermuda"
        
    ]
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("Greetings")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                Text( subtitle)
                    .font(.headline)
                    .fontWeight(.thin)
                    
            }
            .onTapGesture {
                // Change subtitle
                subtitle = subtitles.randomElement() ?? LocalizedStringKey ("Exploring iOS Programming")
                
            }
        }
    }
}
#Preview {
    GreetingsTextView(subtitle: .constant("Exploring iOS Programming"))
}
