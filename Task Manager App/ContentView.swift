//
//  ContentView.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationSplitView {
            SidebarView(userCreatedGroups: TaskGroup.examples())
        }detail: {
            TaskListView(title: "Tasks", tasks: Task.examples())
        }
    }
}

#Preview {
    ContentView()
}
