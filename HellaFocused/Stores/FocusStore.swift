import Foundation
import SwiftUI

class FocusStore: ObservableObject {
    @Published var currentTask: Task?
    @Published var leafTasks: [Task] = []
    
    func startFocus(project: Project, appStore: AppStore) {
        leafTasks = appStore.getLeafTasks(from: project)
        getNextTask()
    }
    
    func completeCurrentTask() {
        guard let task = currentTask else { return }
        task.completed = true
        task.completionDate = Date()
        getNextTask()
    }
    
    func getNextTask() {
        let availableTasks = leafTasks.filter { !$0.completed }
        currentTask = availableTasks.randomElement()
    }
    
    func exitFocus() {
        currentTask = nil
        leafTasks = []
    }
}