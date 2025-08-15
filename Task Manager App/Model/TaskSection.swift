//
//  TaskSection.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import Foundation
// After Identifiable, these type is added lately, when writing allCases static var. And then compare function, then Made TaskGroup and Tasks Hashable Type

enum TaskSection:Identifiable, CaseIterable, Hashable {
    case all
    case done
    case upcoming
    case list(TaskGroup)
    
    var id : String {
        switch self {
        case .all:
            "all"
        case .done:
            "done"
        case .upcoming:
            "upcoming"
        case .list(let taskGroup): // I think based on id it returns the Tasks.
            taskGroup.id.uuidString
        }
    }
    var displayName:String {
        switch self {
        case .all:
            "All"
        case .done:
            "Done"
        case .upcoming:
            "Upcoming"
        case .list(let taskGroup): // I think based on id it returns the Tasks.
            taskGroup.title
        }
    }
    
    var iconName:String {
        switch self {
        case .all:
            "star"
        case .done:
            "checkmark.circle"
        case .upcoming:
            "calendar"
        case .list(let taskGroup): // I think based on id it returns the Tasks.
            "folder"
        }
    }
    static var allCases: [TaskSection] {
        [.all, .done, .upcoming]
    }
    static func == (lhs: TaskSection, rhs : TaskSection) -> Bool { // comparing two sides of Tasks IDS
        lhs.id == rhs.id
    }
}
