//
//  CurrencyEntryView.swift
//  LOTRconverter
//
//  Created by Yaakov Haimoff on 9.11.2025.
//

import SwiftUI
import TipKit

struct CurrencyEntryView: View {
    @Binding var showSelectCurrency: Bool
    @Binding var amount: String
    @Binding var currency: Currency
    @Binding var currencyTip: CurrencyTip
    @FocusState var typing
    @FocusState var amountIsFocused
    
    var body: some View {
        VStack {
            HStack {
                Image(currency.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 33)
                Text(currency.name)
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            .padding(.bottom, -5)
            .onTapGesture {
                showSelectCurrency.toggle()
                currencyTip.invalidate(reason: .actionPerformed)
            }
            .popoverTip(currencyTip, arrowEdge: .bottom)
            
            // text field
            TextField("Type Amount", text: $amount)
                .textFieldStyle(.roundedBorder)
                .multilineTextAlignment(.trailing)
                .focused($typing)
                .focused($amountIsFocused)
        }
    }
}

#Preview {
    @Previewable @State var showSelectCurrency: Bool = true
    @Previewable @State var amount: String = ""
    @Previewable @State var currency: Currency = .copperPenny
    @Previewable @State var currencyTip: CurrencyTip = CurrencyTip()
    CurrencyEntryView(showSelectCurrency: $showSelectCurrency, amount: $amount, currency: $currency, currencyTip: $currencyTip)
}
