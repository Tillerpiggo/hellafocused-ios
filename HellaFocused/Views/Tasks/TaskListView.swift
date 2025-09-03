import SwiftUI

struct TaskListView: View {
    let items: [Task]
    let parent: Any
    @EnvironmentObject var appStore: AppStore
    
    var body: some View {
        List {
            ForEach(items) { task in
                NavigationLink(value: task) {
                    TaskRow(task: task) {
                        appStore.toggleTaskCompletion(task)
                    }
                }
            }
            
            AddItemForm(placeholder: "Add task...") { name in
                appStore.addTask(to: parent, name: name)
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
        }
    }
}