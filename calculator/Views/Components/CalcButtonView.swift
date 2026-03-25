//
//  CalcButton.swift
//  calculator
//
//  Created by Lesya Petushok on 12.03.26.
//

import SwiftUI

struct CalcButton: Identifiable {
    let id = UUID()
    let label: String

    var color: Color {
        switch label {
        case "C":           return .orange
        case "=":           return .green
        case "/","*","-","+": return Color(red: 0.3, green: 0.5, blue: 0.9)
        default:            return Color(white: 0.25)
        }
    }

    var isOperator: Bool {
        ["/", "*", "-", "+", "="].contains(label)
    }
}
