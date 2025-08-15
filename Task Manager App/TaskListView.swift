//
//  TaskListView.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import SwiftUI

struct TaskListView: View {
    let title:String
    let tasks:[Task]
    var body: some View {
        List(tasks) { task in
            HStack {
                Image(systemName: task.isCompleted ? "largecircle.fill.circle" : "circle")
                Text(task.title) //These icons will come library. View -> Show library
            }
            
        }
    }
}

#Preview {
    TaskListView(title: "All", tasks: Task.examples())
}
