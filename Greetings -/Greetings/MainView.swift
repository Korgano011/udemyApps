//
//  MainView.swift
//  Greetings
//
//  Created by Thomas Daly on 4/3/26.
//

import SwiftUI

// Portrait = Compact width, regular height
// iPad = Regular width, regular height

struct MainView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    var isPortraitPhone: Bool {
        horizontalSizeClass == .compact && verticalSizeClass == .regular
    }
    
    var isIPad: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
    @Binding var language: String
    @Binding var layoutDirectionString: String
    
    var body: some View {
        
        // Portrait mode ?
        if isPortraitPhone || isIPad {
            NavigationStack {
                GreetingsView()
                    .toolbar(content: {
                        ToolbarItem(placement: .topBarTrailing) {
                            LanguageOptionsTapView(
                            language: $language, layoutDirectionString: $layoutDirectionString
                            )
                        }
                    })
            }
        } else {
            // Landscape Mode ?
            NavigationStack {
                LandscapeGreetingsView()
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            LanguageOptionsTapView(
                                language: $language, layoutDirectionString: $layoutDirectionString)
                            
                        }
                    }
            }
        }
    }
}

#Preview {
    MainView(language: .constant("en"),
    layoutDirectionString: .constant(LEFT_TO_RIGHT))
}
