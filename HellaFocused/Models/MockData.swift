import Foundation

struct MockData {
    static func generateSampleProjects() -> [Project] {
        let workProject = Project(name: "Work Projects")
        let task1 = Task(name: "Design new feature")
        let task2 = Task(name: "Review pull requests")
        let task3 = Task(name: "Write documentation")
        
        let apiDocs = Task(name: "API docs")
        let userGuide = Task(name: "User guide")
        let examples = Task(name: "Code examples")
        task3.addSubtasks([apiDocs, userGuide, examples])
        
        workProject.addTasks([task1, task2, task3])
        
        let personalProject = Project(name: "Personal Tasks")
        let task4 = Task(name: "Grocery shopping")
        let task5 = Task(name: "Call dentist")
        let task6 = Task(name: "Plan vacation")
        
        let bookFlights = Task(name: "Book flights")
        let findHotel = Task(name: "Find hotel")
        task6.addSubtasks([bookFlights, findHotel])
        
        personalProject.addTasks([task4, task5, task6])
        
        let sideProject = Project(name: "Side Projects")
        let task7 = Task(name: "Learn SwiftUI")
        let task8 = Task(name: "Build portfolio")
        sideProject.addTasks([task7, task8])
        
        return [workProject, personalProject, sideProject]
    }
}