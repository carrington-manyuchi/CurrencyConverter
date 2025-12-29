//
//  ContentView.swift
//  CurrencyConverter
//
//  Created by Manyuchi, Carrington C on 2025/12/27.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var contentViewModel = ContentViewModel()
    @FocusState private var baseAmountIsFocused: Bool
    @FocusState private var convertedAmountIsFocused: Bool
    
    @State private var amount = ""
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading)  {
                HStack {
                    Spacer()
                    Text(contentViewModel.errorMessage)
                        .foregroundStyle(.red)
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                }
                Text("Amount")
                    .font(.system(size: 15))
                TextField("", value: $contentViewModel.baseAmount, formatter: contentViewModel.numberFormatter)
                    .focused($baseAmountIsFocused)
                    .onSubmit {
                        contentViewModel.convert()
                        baseAmountIsFocused = false
                        convertedAmountIsFocused = false
                    }
                    .font(.system(size: 18, weight: .semibold))
                    .padding()
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .fill(.clear)
                            .stroke(.gray, lineWidth: 2)
                    }
                    .overlay(alignment: .trailing) {
                        HStack {
                            
                            contentViewModel.baseCurrency.image()
                                .resizable()
                                .scaledToFill()
                                .frame(width: 30, height: 30)
                                .clipShape(Circle())
                            
                            Menu {
                                ForEach(CurrencyChoice.allCases, id: \.self) { currencyChoice in
                                    Button {
                                        contentViewModel.baseCurrency = currencyChoice
                                        contentViewModel.convert()
                                    } label: {
                                        Text(currencyChoice.fetchMenuName())
                                        
                                    }
                                    
                                }
                                
                            } label: {
                                Text(contentViewModel.baseCurrency.rawValue)
                                Image(systemName: "chevron.down")
                            }
                            .foregroundStyle(.black)
                            .font(.system(size: 16, weight: .bold))
                            
                        }
                        .padding(.trailing)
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
                    .focused($convertedAmountIsFocused)
                    .font(.system(size: 18, weight: .semibold))
                    .padding()
                    .overlay {
                        RoundedRectangle(cornerRadius: 5)
                            .fill(.clear)
                            .stroke(.gray, lineWidth: 2)
                    }
                    .overlay(alignment: .trailing, content: {
                        HStack {
                            contentViewModel.convertedCurrency.image()
                                .resizable()
                                .scaledToFill()
                                .frame(width: 30, height: 30)
                                .clipShape(Circle())
                            Menu {
                                ForEach(CurrencyChoice.allCases) { currencyChoice in
                                    Button {
                                        contentViewModel.convertedCurrency = currencyChoice
                                        contentViewModel.convert()
                                    } label: {
                                        Text(currencyChoice.fetchMenuName())
                                    }
                                }
                            } label: {
                                Text(contentViewModel.convertedCurrency.rawValue)
                                Image(systemName: "chevron.down")
                            }
                            .padding(.trailing)
                            .foregroundStyle(.black)
                            .font(.system(size: 16, weight: .bold))
                        }
                    })
                
                HStack {
                    Spacer()
                    Text("1.0000 \(contentViewModel.baseCurrency.rawValue) = \(contentViewModel.conversionRate) \(contentViewModel.convertedCurrency.rawValue)")
                        .font(.system(size: 18, weight: .semibold))
                        .padding(.top, 25)
                    Spacer()
                }
                
            }
            .padding()
            .task {
                await contentViewModel.fetchRates()
            }
            
            if contentViewModel.isLoading {
                ZStack {
                    Color.black.opacity(0.3)
                        .ignoresSafeArea()
                    ProgressView()
                        .tint(.white)
                }
            }
        }
        .onTapGesture {
            contentViewModel.convert()
        }
    }
}

#Preview {
    ContentView()
}
