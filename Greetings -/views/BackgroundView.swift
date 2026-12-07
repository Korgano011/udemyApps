//
//  BackgroundView.swift
//  Greetings
//
//  Created by Thomas Daly on 3/30/26.
//

import SwiftUI

/// This is the background view which contains a linear gradient.
struct BackgroundView: View {
    var body: some View {
        LinearGradient(colors: [
            .sexyColors,
            .sexyColors1
        ], startPoint: .topLeading, endPoint: .bottomTrailing)
        .opacity(0.5)
            .ignoresSafeArea()
    }
}

#Preview {
    BackgroundView()
        
}
