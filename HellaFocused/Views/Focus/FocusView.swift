import SwiftUI

struct FocusView: View {
    @ObservedObject var focusStore: FocusStore
    @EnvironmentObject var appStore: AppStore
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            if let currentTask = focusStore.currentTask {
                VStack {
                    HStack {
                        Button(action: {
                            focusStore.exitFocus()
                        }) {
                            Image(systemName: "xmark")
                                .font(.title2)
                                .foregroundColor(.secondary)
                                .frame(width: 44, height: 44)
                        }
                        
                        Spacer()
                        
                        HStack(spacing: 16) {
                            Button(action: {}) {
                                Image(systemName: "info.circle")
                                    .font(.title2)
                                    .foregroundColor(.secondary)
                                    .frame(width: 44, height: 44)
                            }
                            .disabled(true)
                            
                            Button(action: {}) {
                                Image(systemName: "plus")
                                    .font(.title2)
                                    .foregroundColor(.secondary)
                                    .frame(width: 44, height: 44)
                            }
                            .disabled(true)
                        }
                    }
                    .padding()
                    
                    Spacer()
                    
                    FocusTaskCard(taskName: currentTask.name)
                    
                    Spacer()
                    
                    HStack(spacing: 20) {
                        Button("Complete") {
                            focusStore.completeCurrentTask()
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        
                        Button("Next Task") {
                            focusStore.getNextTask()
                        }
                        .buttonStyle(.bordered)
                        .controlSize(.large)
                    }
                    .padding(.bottom, 40)
                }
            } else {
                VStack {
                    HStack {
                        Button(action: {
                            focusStore.exitFocus()
                        }) {
                            Image(systemName: "xmark")
                                .font(.title2)
                                .foregroundColor(.secondary)
                                .frame(width: 44, height: 44)
                        }
                        Spacer()
                    }
                    .padding()
                    
                    Spacer()
                    
                    FocusEmptyView()
                    
                    Spacer()
                }
            }
        }
        .onAppear {
            if focusStore.leafTasks.isEmpty {
                // Start focus with all projects' leaf tasks
                var allLeaves: [Task] = []
                for project in appStore.projects {
                    allLeaves.append(contentsOf: appStore.getLeafTasks(from: project))
                }
                focusStore.leafTasks = allLeaves
                focusStore.getNextTask()
            }
        }
    }
}