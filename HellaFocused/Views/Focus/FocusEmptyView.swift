import SwiftUI

struct FocusEmptyView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "sparkles")
                .font(.system(size: 48))
                .foregroundColor(.secondary.opacity(0.6))
            
            VStack(spacing: 8) {
                Text("Peaceful moment")
                    .font(.title2)
                    .fontWeight(.medium)
                
                Text("No tasks available")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
    }
}