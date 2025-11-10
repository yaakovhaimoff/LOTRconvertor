//
//  ContentView.swift
//  LOTRconverter
//
//  Created by Yaakov Haimoff on 8.11.2025.
//

import SwiftUI
import TipKit

struct ContentView: View {
    @State var showExchangeInfo: Bool = false
    @State var showSelectCurrency: Bool = false
    @State var leftAmount: String = ""
    @State var rightAmount: String = ""
    @State var leftCurrency: Currency = .silverPenny
    @State var rightCurrency: Currency = .copperPenny
    @State var currencyTip = CurrencyTip()
    @FocusState var leftTyping
    @FocusState var rightTyping
    @FocusState var amountIsFocused
    
    var body: some View {
        ZStack {
            Image(.background)
                .resizable()
                .ignoresSafeArea()
            VStack {
                Image(.prancingpony)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                Text("Currency Exchange")
                    .font(.largeTitle)
                    .foregroundStyle(Color(.white))
                
                HStack {
                    // left currency
                    CurrencyEntryView(showSelectCurrency: $showSelectCurrency, amount: $leftAmount, currency: $leftCurrency, currencyTip: $currencyTip, typing: _leftTyping)
                    
                    Image(systemName: "equal")
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)
                    
                    // right currency
                    CurrencyEntryView(showSelectCurrency: $showSelectCurrency, amount: $rightAmount, currency: $rightCurrency, currencyTip: $currencyTip, typing: _rightTyping, amountIsFocused: _amountIsFocused)
                }
                .padding()
                .background(.black.opacity(0.5))
                .clipShape(.capsule)
                .keyboardType(.decimalPad)
                
                Spacer()
                
                HStack {
                    Spacer()
                    // info button
                    Button() {
                        showExchangeInfo.toggle()
                        print("showExachangeInfo: \(showExchangeInfo)")
                        
                    } label: {
                        Image(systemName: "info.circle.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
                    .padding(.trailing)
                }
            }
            .foregroundStyle(.black)
//            .border(.blue)
        }
        .task {
            try? Tips.configure()
        }
        .onChange(of: leftAmount) {
            if leftTyping {
                rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
            }
        }
        .onChange(of: rightAmount) {
            if rightTyping {
                leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
            }
        }
        .onChange(of: leftCurrency) {
            leftAmount = rightCurrency.convert(rightAmount, to: leftCurrency)
        }
        .onChange(of: rightCurrency) {
            rightAmount = leftCurrency.convert(leftAmount, to: rightCurrency)
        }
        .sheet(isPresented: $showExchangeInfo) {
            Exchangeinfo()
        }
        .sheet(isPresented: $showSelectCurrency) {
            SelectCurrency(topCurrency: $leftCurrency, bottomCurrency: $rightCurrency)
        }
        .toolbar {
            if amountIsFocused {
                Button("Done") {
                    amountIsFocused = false
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
