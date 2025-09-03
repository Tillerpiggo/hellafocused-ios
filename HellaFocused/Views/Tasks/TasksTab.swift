import SwiftUI

struct TasksTab: View {
    @EnvironmentObject var appStore: AppStore
    
    var body: some View {
        NavigationStack(path: $appStore.navigationPath) {
            ProjectListView()
                .navigationDestination(for: Project.self) { project in
                    TaskListView(items: project.tasks, parent: project)
                        .navigationTitle(project.name)
                }
                .navigationDestination(for: Task.self) { task in
                    TaskListView(items: task.subtasks, parent: task)
                        .navigationTitle(task.name)
                }
        }
    }
}