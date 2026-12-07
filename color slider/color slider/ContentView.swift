//
//  ContentView.swift
//  color slider
//
//  Created by Thomas Daly on 6/14/26.
//

import SwiftUI

struct ContentView: View {
    @State private var tone: Double = 0
    var body: some View {
        VStack {
            Text("\(tone, specifier: "%.2f") color tone")
            Slider(value: $tone, in: 0...1)
                .tint(.mint)
        }
        ZStack {
            Color.myPink.ignoresSafeArea()
                .opacity(tone)
        }
        
    }
}

#Preview {
    ContentView()
}
