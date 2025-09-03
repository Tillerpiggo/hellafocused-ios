import SwiftUI

struct AddItemForm: View {
    let placeholder: String
    let onSubmit: (String) -> Void
    @State private var text = ""
    @FocusState private var isFocused: Bool
    
    var body: some View {
        HStack {
            Image(systemName: "plus")
                .foregroundColor(.secondary)
                .padding(.leading, 12)
            
            TextField(placeholder, text: $text)
                .focused($isFocused)
                .onSubmit {
                    if !text.isEmpty {
                        onSubmit(text)
                        text = ""
                    }
                }
                .padding(.vertical, 12)
                .padding(.trailing, 12)
        }
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(style: StrokeStyle(lineWidth: 2, dash: [5]))
                .foregroundColor(.secondary.opacity(isFocused || !text.isEmpty ? 0.5 : 0.3))
        )
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}