import SwiftUI

struct ProgressPlaceholderView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "chart.line.uptrend.xyaxis")
                .font(.system(size: 48))
                .foregroundColor(.secondary.opacity(0.6))
            
            Text("Progress view coming soon")
                .font(.title3)
                .foregroundColor(.secondary)
        }
    }
}