//
//  ContentView.swift
//  Animate Everything
//
//  Created by Thomas Daly on 4/9/26.
//

import SwiftUI

struct AnimatedTextView: View {
    
    var offset: CGSize {
        CGSize(width: 0, height: togglePosition ? 400 : 0)
    }
    @State private var togglePosition = false
    var color: Color {
        togglePosition ? .red : .blue
    }
    
    var font: Font {
        togglePosition ? .headline : .title
    }
    
    var rotate: CGFloat {
        togglePosition ? 0 : 360
    }
    
    var bgColor: Color {
        togglePosition ? .black.opacity(0.6) : .gray.opacity(0.3)
    }
    
    var text: String {
        togglePosition ? "Hello World" : "MSC cruise to the Bahamas"
    }
    
    var images: Image {
        togglePosition ? Image("after") : Image("before")
    }
    
    var body: some View {
        ZStack {
            bgColor
                .ignoresSafeArea()
            
            VStack {
                
                Text(text)
               // Text(images)
                    .font(.title)
                    .fontWeight(.semibold)
                    .rotationEffect(Angle(degrees: rotate))
                    .offset(offset)
                    .foregroundStyle(color)
                
                
                Spacer()
                
                Button {
                    //  withAnimation(.bouncy(duration: 1)) {
                    withAnimation(.spring(response: 0.55, dampingFraction: 0.825, blendDuration: 0)) {
                        togglePosition.toggle()
                    }
                    
                } label: {
                    Text("Animate")
                        .font(font)
                        .fontWeight(.semibold)
                }.buttonStyle(.borderedProminent)
                
                
            }
            
            .padding()
        }
    }
}

#Preview {
    AnimatedTextView()
}
