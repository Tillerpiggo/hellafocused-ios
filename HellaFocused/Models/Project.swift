import Foundation

class Project: Identifiable, ObservableObject, Hashable {
    let id: String
    @Published var name: String
    @Published var tasks: [Task] = []
    
    init(id: String = UUID().uuidString, name: String) {
        self.id = id
        self.name = name
    }
    
    func addTask(_ task: Task) {
        tasks.append(task)
    }
    
    func addTasks(_ newTasks: [Task]) {
        tasks.append(contentsOf: newTasks)
    }
    
    static func == (lhs: Project, rhs: Project) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}