import SwiftUI

struct ProjectListView: View {
    @EnvironmentObject var appStore: AppStore
    
    var body: some View {
        List {
            ForEach(appStore.projects) { project in
                NavigationLink(value: project) {
                    HStack {
                        Image(systemName: "folder")
                            .foregroundColor(.secondary)
                        Text(project.name)
                    }
                }
            }
            
            AddItemForm(placeholder: "Add project...") { name in
                appStore.addProject(name: name)
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
        }
        .navigationTitle("Projects")
    }
}