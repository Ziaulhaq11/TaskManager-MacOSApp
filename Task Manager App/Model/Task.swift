//
//  Task.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import Foundation

struct Task: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var isCompleted : Bool
    var dueDate: Date
    var details: String?
    
    init(title: String, isCompleted: Bool = false, dueDate:Date = Date(), details: String? = nil) {
        self.title = title
        self.isCompleted = isCompleted
        self.details = details
        self.dueDate = dueDate
    }
    
    static func example() -> Task {
        // Adding 2 dates from current date as a due date.
        Task(title: "Buy milk", dueDate : Calendar.current.date(byAdding: .day, value: 2, to: Date())!)
    }
    
    static func examples() -> [Task] {
        [
            Task(title: "Complete this video"),
           Task(title: "Here’s to the crazy ones"),
           Task(title: "the misfits, the rebels, the troublemakers", isCompleted: true),
           Task(title: "the round pegs in the square holes…", dueDate: Calendar.current.date(byAdding: .day, value: 1, to: Date())!),
           Task(title: "the ones who see things differently — they’re not fond of rules…"),
           Task(title: "You can quote them, disagree with them, glorify or vilify them"),
           Task(title: "but the only thing you can’t do is ignore them because they change things…"),
           Task(title: "they push the human race forward", isCompleted: true, dueDate: Calendar.current.date(byAdding: .day, value: 4, to: Date())!),
           Task(title: "and while some may see them as the crazy ones"),
           Task(title: "we see genius", isCompleted: true, dueDate: Calendar.current.date(byAdding: .day, value: 2, to: Date())!),
           Task(title: "because the ones who are crazy enough to think that they can change the world"),
           Task(title:  "are the ones who do.")
       ]
    }
}
