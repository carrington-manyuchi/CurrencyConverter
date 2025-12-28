//
//  ContentView.swift
//  CurrencyConverter
//
//  Created by Manyuchi, Carrington C on 2025/12/27.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var contentViewModel = ContentViewModel()
    @State private var amount = ""
    @State private var conversion = ""
    
    var body: some View {
        VStack(alignment: .leading)  {
            Text("Amount")
                .font(.system(size: 15))
            TextField("", value: $contentViewModel.$baseAmount, formatter: contentViewModel.numberFormatter)
                .font(.system(size: 18, weight: .semibold))
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(.clear)
                        .stroke(.gray, lineWidth: 2)
                }
            
            HStack {
                Spacer()
                Image(systemName: "arrow.up.arrow.down")
                    .font(.system(size: 20, weight: .bold))
                    .padding(.vertical)
                Spacer()
            }
            
            Text("Converted To")
                .font(.system(size: 15))
            
            TextField("", value: $contentViewModel.convertedAmount, formatter: contentViewModel.numberFormatter)
                .font(.system(size: 18, weight: .semibold))
                .padding()
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(.clear)
                        .stroke(.gray, lineWidth: 2)
                }
            
            HStack {
                Spacer()
                Text("1.0000 USD = 142.85 CAD")
                    .font(.system(size: 18, weight: .semibold))
                    .padding(.top, 25)
                Spacer()
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
