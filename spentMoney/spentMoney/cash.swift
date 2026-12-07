//
//  cash.swift
//  spentMoney
//
//  Created by Thomas Daly on 3/9/26.
//

import Foundation
import SwiftUI

struct cash: View {
    @State private var money: Int16 = 0
    
    var body: some View {
        
        HStack(spacing: 15) {
            Button("Add $1", systemImage: "dollarsign.ring.dashed") {
                withAnimation {
                    money += 1
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money == 500)
            
            Button("Add $10", systemImage: "singaporedollarsign.ring.dashed") {
                withAnimation {
                    money += 10
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money == 500)
            
            Button("Add $100", systemImage: "australiandollarsign.circle") {
                withAnimation {
                    money += 100
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.emerald))
            .disabled(money == 500)
        }
        
        Text(money, format: .number).font(.largeTitle)
        HStack(spacing: 15) {
            Button("Deduct $1", systemImage: "australiandollarsign.arrow.trianglehead.counterclockwise.rotate.90") {
                withAnimation {
                    money -= 1
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money == 0)
            
            Button("Deduct $10", systemImage: "dollarsign.gauge.chart.lefthalf.righthalf") {
                withAnimation {
                    money -= 10
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money == 0)
            
            Button("Deduct $100", systemImage: "dollarsign.circle.fill") {
                withAnimation {
                    money -= 100
                    
                }
            } .font(.title)
                .padding()
                .background(RoundedRectangle(cornerRadius: 20).foregroundColor(.lotusPink))
            .disabled(money == 0)
           
            }
            
        }
        
    }
    

#Preview {
    cash()
}
