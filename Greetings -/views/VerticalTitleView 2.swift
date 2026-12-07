//
//  VerticalTitleView.swift
//  Greetings
//
//  Created by Thomas Daly on 4/3/26.
//

import SwiftUI

struct VerticalTitleView: View {
    @State private var subtitle: LocalizedStringKey = "Exploring iOS Programming"
    
    var body: some View {
        VStack(alignment: .leading) {
            GreetingsTextView( subtitle: $subtitle)
            
            RotatableCircleView()
            
            Spacer()
        }.padding(.vertical)
        }
        
    }
    


#Preview {
    VerticalTitleView()
}
