//
//  Currency.swift
//  LOTRconverter
//
//  Created by Yaakov Haimoff on 8.11.2025.
//

import SwiftUI

enum Currency: Double, CaseIterable, Identifiable {
    case copperPenny = 64000
    case silverPenny = 64
    case silverPiece = 16
    case goldPenny = 4
    case goldPiece = 1
    
    var id: Currency { self }
    
    var image: ImageResource {
        switch self {
            case .copperPenny: .copperpenny
            case .silverPenny: .silverpenny
            case .silverPiece: .silverpiece
            case .goldPenny: .goldpenny
            case .goldPiece: .goldpiece
        }
    }
    
    var name: String {
        switch self {
        case .copperPenny: "Copper Penny"
        case .silverPenny: "Silver Penny"
        case .silverPiece: "Silver Piece"
        case .goldPenny: "Gold Penny"
        case .goldPiece: "Gold Piece"
        }
    }
    
    func convert(_ amountString: String, to currency: Currency) -> String {
        guard let doubleValue = Double(amountString) else {
             return ""
        }
        let convertedAmount = (doubleValue / self.rawValue) * currency.rawValue
        return String(format: "%.2f", convertedAmount)
    }
}
