//
//  CurrencyTip.swift
//  LOTRconverter
//
//  Created by Yaakov Haimoff on 9.11.2025.
//

import Foundation
import TipKit

struct CurrencyTip: Tip {
    var title = Text("Change Currency")
    
    var message: Text? = Text("You can tap the left or right currency to bring up the Select Curruncy screen")
}
