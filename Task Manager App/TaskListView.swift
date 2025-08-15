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
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    TaskListView(title: "All", tasks: Task.examples())
}
