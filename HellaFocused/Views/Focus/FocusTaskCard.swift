import SwiftUI

struct FocusTaskCard: View {
    let taskName: String
    
    var body: some View {
        Text(taskName)
            .font(.largeTitle)
            .fontWeight(.medium)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 40)
    }
}