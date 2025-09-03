import Foundation

struct TaskUtilities {
    static func collectLeafTasks(from tasks: [Task]) -> [Task] {
        var leaves: [Task] = []
        
        for task in tasks where !task.completed {
            if task.isLeaf {
                leaves.append(task)
            } else {
                leaves.append(contentsOf: collectLeafTasks(from: task.subtasks))
            }
        }
        
        return leaves
    }
    
    static func getRandomTask(from tasks: [Task]) -> Task? {
        let incompleteTasks = tasks.filter { !$0.completed }
        return incompleteTasks.randomElement()
    }
}