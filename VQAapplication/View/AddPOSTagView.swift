import SwiftUI

struct AddPOSTagView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Header with rule and question
                VStack(alignment: .leading, spacing: 5) {
                    Text("Rule: WP VBZ IN NN IN PRP .")
                        .font(.headline)
                        .foregroundColor(Color(red: 25/255, green: 130/255, blue: 75/255))
                    
                    Text("Question: What is in front of me?")
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                
                // List of words and their POS tags
                List {
                    HStack {
                        Text("what")
                        Spacer()
                        Text("WP").foregroundColor(.blue)
                    }
                    HStack {
                        Text("is")
                        Spacer()
                        Text("VBZ").foregroundColor(.blue)
                    }
                    HStack {
                        Text("in")
                        Spacer()
                        Text("IN").foregroundColor(.blue)
                    }
                    HStack {
                        Text("front")
                        Spacer()
                        Text("NN").foregroundColor(.blue)
                    }
                    HStack {
                        Text("of")
                        Spacer()
                        Text("IN").foregroundColor(.blue)
                    }
                    HStack {
                        Text("me")
                        Spacer()
                        Text("PRP").foregroundColor(.blue)
                    }
                    HStack {
                        Text("?")
                        Spacer()
                        Text(".").foregroundColor(.blue)
                    }
                }
                .listStyle(.plain)
                .padding(8)
                
                // Save button
                Button(action: {
                    // Action to save the POS tags
                }) {
                    Text("SAVE")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding()
                
            }
            .navigationTitle("Add POS Tag")
            .navigationBarBackButtonHidden(true)
            .background(AppColors.customBackground)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        dismiss() // go back
                    }) {
//                        Image(systemName: "arrow.left")
//                            .foregroundColor(.black)
                    }
                }
            }
        }
    }
}

struct AddPOSTagView_Previews: PreviewProvider {
    static var previews: some View {
        AddPOSTagView()
    }
}
