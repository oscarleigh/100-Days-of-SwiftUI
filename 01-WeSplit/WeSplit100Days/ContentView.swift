//
//  ContentView.swift
//  WeSplit100Days
//
//  Created by Oscar Leigh on 01/04/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var amount : Double = 0.0
    @State private var numberOfPeople : Int = 1
    
    @State private var selectedTipPercentage : Int = 20
    @State private var tipAmounts : [Int] = [5, 10, 15, 20, 0]
    
    private var useRedText : Bool {
        selectedTipPercentage == 0
    }
    
    private var tipAmount : Double {
        amount * (Double(selectedTipPercentage) / 100)
    }
    
    private var grandTotal : Double {
        amount + tipAmount
    }
    
    @FocusState private var isAmountFocused : Bool
    @FocusState private var isPeopleFocused : Bool
    
    func resetAllFields() {
        amount = 0.0
        numberOfPeople = 1
        selectedTipPercentage = 20
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Bill Price" )) {
                    TextField("Enter Bill Amount", value: $amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .focused($isAmountFocused)
                }
                Section(header: Text("Number of people")) {
                    TextField("Enter Number Of People", value: $numberOfPeople, format: .number)
                        .focused($isPeopleFocused)
                }
                Section(header: Text("Tip")) {
                    Picker("Tip Percentage", selection: $selectedTipPercentage) {
                        ForEach (tipAmounts, id: \.self) {
                            Text("\($0)%")
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    Text("Tip Amount: ") + Text(tipAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        
                }
                Section(header: Text("Total")) {
                    Text(grandTotal, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                    
                    Text((grandTotal / Double(numberOfPeople)), format: .currency(code: Locale.current.currency?.identifier ?? "USD")) + Text(" per person")
                }
                .foregroundStyle(useRedText ? .red : .black)
                
                Button {
                    resetAllFields()
                } label: {
                    Text("Reset")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glassProminent)
                .listRowBackground(Color.clear)
                
                
            }
            .navigationTitle(Text("WeSplit"))
            .toolbar {
                if (isAmountFocused || isPeopleFocused) {
                    Button("Done") {
                        isAmountFocused = false
                        isPeopleFocused = false
                    }
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}
