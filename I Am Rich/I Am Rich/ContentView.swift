//
//  ContentView.swift
//  I Am Rich
//
//  Created by Thomas Daly on 8/22/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
            ZStack {
                Color(.systemTeal)
                    .edgesIgnoringSafeArea(/*@START_MENU_TOKEN@*/.all/*@END_MENU_TOKEN@*/)
                VStack {
                    Text("I Am Rich")
                        .font(.system(size: 40))
                        .fontWeight(.bold)
                        .foregroundColor(Color.white)
                    Image("diamond")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 200, alignment: .center)
                }
                
            }
            
        }
    }

#Preview {
    ContentView()
}
