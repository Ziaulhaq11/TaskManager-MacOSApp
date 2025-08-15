//
//  ContentView.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selection = TaskSection.all
    
    @State private var allTasks = Task.examples()
    @State private var userCreatedGroups: [TaskGroup] = TaskGroup.examples()
    var body: some View {
        NavigationSplitView {
            SidebarView(userCreatedGroups: userCreatedGroups, selectionState : $selection)
        }detail: {
            switch selection {
            case .all:
                TaskListView(title: "All", tasks: allTasks)
            case .done:
                TaskListView(title: "Done", tasks: allTasks.filter({$0.isCompleted}))
            case .upcoming:
                TaskListView(title: "UpComing", tasks: allTasks.filter({!$0.isCompleted}))
            case .list(let taskGroup):
                TaskListView(title: taskGroup.title, tasks: taskGroup.tasks)
            }
            
        }
    }
}

#Preview {
    ContentView()
}
