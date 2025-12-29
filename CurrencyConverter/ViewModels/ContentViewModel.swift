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
    @Published var baseCurrency: CurrencyChoice = .Usa
    @Published var convertedCurrency: CurrencyChoice = .Usa
    @Published var rates: Rates?
    @Published var isLoading = false
    
    var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        return formatter
    }
    
    func  fetchRates() async {
        guard let url = URL(string: "https://openexchangerates.org/api/latest.json?app_id=7737d43d6fae437d9e417d3f4666746e") else {
            return
        }
        let urlRequest = URLRequest(url: url)
         
        do {
            let (data, _) = try await URLSession.shared.data(for: urlRequest)
            rates = try JSONDecoder().decode(Rates.self, from: data)
            
        } catch {
            print(error.localizedDescription)
        }
    }
      
}
