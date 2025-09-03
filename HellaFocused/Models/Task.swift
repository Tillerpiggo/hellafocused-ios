import Foundation

class Task: Identifiable, ObservableObject, Hashable {
    let id: String
    @Published var name: String
    @Published var completed: Bool
    @Published var completionDate: Date?
    
    // Weak to prevent retain cycles in the tree
    weak var parent: Task?
    
    @Published var subtasks: [Task] = []
    
    init(id: String = UUID().uuidString, 
         name: String, 
         completed: Bool = false,
         completionDate: Date? = nil) {
        self.id = id
        self.name = name
        self.completed = completed
        self.completionDate = completionDate
    }
    
    private func addSubtask(_ task: Task) {
        task.parent = self
        subtasks.append(task)
    }
    
    func addSubtasks(_ tasks: [Task]) {
        for task in tasks {
            addSubtask(task)
        }
    }
    
    var isLeaf: Bool {
        subtasks.filter { !$0.completed }.isEmpty
    }
    
    static func == (lhs: Task, rhs: Task) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}