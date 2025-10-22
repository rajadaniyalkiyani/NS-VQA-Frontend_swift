//
//  test.swift
//  VQAapplication
//
//  Created by Macbook Pro on 14/08/2025.
//

import SwiftUI

//struct test: View {
//    @State private var selectedOption = "Option 1"
//    let options = ["Option 1", "Option 2", "Option 3"]
//    
//    var body: some View {
//        Menu {
//            ForEach(options, id: \.self) { option in
//                Button(action: {
//                    selectedOption = option
//                }) {
//                    Text(option)
//                }
//            }
//        } label: {
//            HStack {
//                Text(selectedOption)
//                Image(systemName: "chevron.down")
//            }
//            .padding()
//            .background(Color.gray.opacity(0.2))
//            .cornerRadius(8)
//        }
//    }
//}
struct test: View {
    @State private var selection = "Option 1"
    let options = ["Option 1", "Option 2", "Option 3"]
    
    var body: some View {
        Picker("Select an option", selection: $selection) {
            ForEach(options, id: \.self) { option in
                Text(option).tag(option)
            }
        }
        .pickerStyle(MenuPickerStyle())
        .padding()
        .background(Color.gray.opacity(0.2))
        .cornerRadius(8)
    }
}
#Preview {
    test()
}
