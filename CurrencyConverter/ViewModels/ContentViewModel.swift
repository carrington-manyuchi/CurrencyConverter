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
    @Published var errorMessage = ""
    
    var numberFormatter: NumberFormatter {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        return formatter
    }
    
    var conversionRate: Double {
        if let rates = rates,
           let baseExchangeRate = rates.rates[baseCurrency.rawValue],
           let convertedExchangeRate = rates.rates[convertedCurrency.rawValue] {
            return convertedExchangeRate / baseExchangeRate
        }
        return 1.0
    }
    
    func  fetchRates() async {
        guard let url = URL(string: "https://openexchangerates.org/api/latest.json?app_id=e639fffe6ce2423e904551d20f575de3") else {
            errorMessage = "Technical error! \n Try again later"
            print("API url is not valid")
            return
        }
        let urlRequest = URLRequest(url: url)
        isLoading = true
         
        do {
            let (data, _) = try await URLSession.shared.data(for: urlRequest)
            rates = try JSONDecoder().decode(Rates.self, from: data)
            
        } catch {
            errorMessage = "Technical error! \n Try again later"
            print(error.localizedDescription)
        }
        isLoading = false
    }
    
    
    func convert() {
        if let rates = rates,
           let baseExchangeRate = rates.rates[baseCurrency.rawValue],
           let convertedExchangeRate = rates.rates[convertedCurrency.rawValue] {
            convertedAmount = (convertedExchangeRate / baseExchangeRate) * baseAmount
        }
    }
      
}
