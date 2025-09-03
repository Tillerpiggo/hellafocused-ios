import SwiftUI

struct TaskRow: View {
    @ObservedObject var task: Task
    let onToggle: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onToggle) {
                Image(systemName: task.completed ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.completed ? .green : .secondary)
            }
            .buttonStyle(PlainButtonStyle())
            
            Text(task.name)
                .strikethrough(task.completed)
                .foregroundColor(task.completed ? .secondary : .primary)
            
            Spacer()
        }
    }
}