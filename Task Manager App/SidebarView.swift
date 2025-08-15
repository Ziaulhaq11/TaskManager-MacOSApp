//
//  SidebarView.swift
//  Task Manager App
//
//  Created by Zia ul haq on 15/08/25.
//

import SwiftUI

struct SidebarView: View {
    let userCreatedGroups: [TaskGroup]
    
    //State for Selection. This should come from top level
    @Binding var selectionState :TaskSection
    var body: some View {
        List(selection: $selectionState) {
            Section("Favourites",content: { // These list can be used without Sections as well
                ForEach(TaskSection.allCases) { selection in
                    Label(selection.displayName, systemImage: selection.iconName)
                        .tag(selection)
                }
            })
            Section("Your Groups", content: {
                // These are personal Created Groups from TaskGroups examples.
                ForEach(userCreatedGroups) { group in
                    Label(group.title, systemImage: "folder")
                        // .tag(selection) This is not working
                        .tag(TaskSection.list(group))
                }
            })
        }
    }
}

#Preview {
    SidebarView(userCreatedGroups: TaskGroup.examples(), selectionState : .constant(.all))
        .listStyle(.sidebar) //Added this line just to see in sidebar style
}
