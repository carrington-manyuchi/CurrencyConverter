//
//  ContentViewModel.swift
//  CurrencyConverter
//
//  Created by Manyuchi, Carrington C on 2025/12/28.
//

import Foundation

@MainActor
class ContentViewModel: ObservableObject {
    
    @Published var convertedAmount = 1.0
    @Published var baseAmount = 1.0
    
    var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        return formatter
    }
}
