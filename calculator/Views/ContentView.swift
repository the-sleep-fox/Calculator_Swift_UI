//
//  ContentView.swift
//  calculator
//
//  Created by Lesya Petushok on 21.02.26.
//

import SwiftUI

struct ContentView: View {
    @State private var display: String = "0"
    @State private var firstOperand: Double? = nil
    @State private var secondOperand: Double? = nil
    @State private var currentOperation: String? = nil
    
    let buttons = [
        ["1", "2", "3", "/"],
        ["4", "5", "6", "*"],
        ["7", "8", "9", "-"],
        ["C", "0", "=", "+"]
    ]
    
    var body: some View{
        VStack(spacing: 20){
            Text(display)
                .font(.largeTitle)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)
                .padding(.horizontal)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 4), spacing: 10){
                ForEach(buttons.flatMap { $0 }, id: \.self){
                    button in Button(action: {
                        buttonTapped(button)
                    })
                    {
                        Text(button)
                            .font(.title)
                            .frame(width: 70, height: 70)
                            .background(Color.blue.opacity(0.7))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
    }
            
    func buttonTapped(_ button: String){
        if let digit =  Double(button) {
            if display == "0" || (currentOperation != nil && firstOperand != nil && display == "0"){
                display = button
            } else {
                display += button;
            }
        } else if button == "C"{
            clearAll()
        } else if button == "="{
            performCalculation()
        } else {
            setOperation(button)
        }
            
                    
    }

    
    func setOperation(_ operation: String) {
        if let value = Double(display) {
          firstOperand = value
          currentOperation = operation
          display = "0" // Reset the display for the second operand
        }
      }
      
      func performCalculation() {
        if let first = firstOperand, let second = Double(display), let operation = currentOperation {
          switch operation {
          case "+":
            display = "\(first + second)"
          case "-":
            display = "\(first - second)"
          case "*":
            display = "\(first * second)"
          case "/":
            display = second != 0 ? "\(first / second)" : "Error"
          default:
            break
          }
          firstOperand = nil
          currentOperation = nil
        }
      }
      
      func clearAll() {
        display = "0"
        firstOperand = nil
        secondOperand = nil
        currentOperation = nil
      }
    }

    #Preview {
        ContentView()
    }
