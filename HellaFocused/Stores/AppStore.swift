import Foundation
import SwiftUI

class AppStore: ObservableObject {
    @Published var projects: [Project] = []
    @Published var navigationPath = NavigationPath()
    
    init() {
        projects = MockData.generateSampleProjects()
    }
    
    func addProject(name: String) {
        let project = Project(name: name)
        projects.append(project)
    }
    
    func addTask(to parent: Any, name: String) {
        let newTask = Task(name: name)
        
        if let project = parent as? Project {
            project.addTask(newTask)
        } else if let task = parent as? Task {
            task.addSubtasks([newTask])
        }
    }
    
    func toggleTaskCompletion(_ task: Task) {
        task.completed.toggle()
        if task.completed {
            task.completionDate = Date()
            markAllSubtasksCompleted(task)
        } else {
            task.completionDate = nil
        }
    }
    
    private func markAllSubtasksCompleted(_ task: Task) {
        for subtask in task.subtasks {
            subtask.completed = true
            if subtask.completionDate == nil {
                subtask.completionDate = Date()
            }
            markAllSubtasksCompleted(subtask)
        }
    }
    
    func getLeafTasks(from project: Project) -> [Task] {
        var leaves: [Task] = []
        
        func collectLeaves(from tasks: [Task]) {
            for task in tasks where !task.completed {
                if task.isLeaf {
                    leaves.append(task)
                } else {
                    collectLeaves(from: task.subtasks)
                }
            }
        }
        
        collectLeaves(from: project.tasks)
        return leaves
    }
}