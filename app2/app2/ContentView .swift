//
//  ContentView 2.swift
//  app2
//
//  Created by Ankala pavan sai teja on 17/12/26.
//


import SwiftUI
import SwiftData

enum ItemError: Error, LocalizedError {
    case emptyName
    var errorDescription: String? {
        return "Name Cannot be Empty!"
    }
}

struct ContentView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    @State private var newName = ""
    @State private var showEmptyAlert = false
    @State private var selectedDate = Date()
    @State private var searchText = ""
    @State private var errorMessage: String? = nil
    @State private var showError = false
    
    var filteredItems: [Item] {
        if searchText.isEmpty {
            return items
        }else {
            return items.filter{ $0.name.localizedCaseInsensitiveContains(searchText) }
        }
    }

    
    var body: some View {
        
        NavigationSplitView {
            VStack {
                HStack {
                    TextField("Enter Item name" , text: $newName).textFieldStyle(.roundedBorder)
                    
                    Button {
                        do {
                            try addItem()
                        }catch {
                            errorMessage = error.localizedDescription
                            showError = true
                        }
                    } label: {
                        Label("Add Item",systemImage: "plus")
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                DatePicker (
                    "Select Date",
                    selection: $selectedDate,
                    displayedComponents: [.date, .hourAndMinute]
                )
                .datePickerStyle(.compact)
                .padding(.horizontal)
                .padding(.bottom,5)
                
                List {
                    ForEach(filteredItems) { item in
                        NavigationLink {
                            VStack(alignment: .leading, spacing: 8){
                                Text(item.name).font(.title2.bold())
                                Text(item.timestamp,format: Date.FormatStyle(date: .numeric,time: .standard))
                            }
                           
                        } label: {
                            VStack(alignment: .leading) {
                                Text(item.name).font(.headline)
                                Text(item.timestamp,format: Date.FormatStyle(date: .numeric,time: .standard)
                                ).font(.caption)
                            }
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing ) {
                    EditButton()
                }
            }
            
            .alert("Name Empty!", isPresented: $showEmptyAlert) {
                Button("OK",role: .cancel) {}
            } message: {
                Text("Please enter a name before adding.")
            }
        } detail: {
            Text("Select an item")
        }
        .searchable(text: $searchText, prompt: "Search by name")
    }
    
    private func addItem() throws {
        let trimmedName = newName.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty else {
            throw ItemError.emptyName
        }
        withAnimation {
            
            let newItem = Item(timestamp: selectedDate, name: trimmedName)
            modelContext.insert(newItem)
            newName = ""
            selectedDate = Date()
            showError = false
            errorMessage = nil
            
        }
    }
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}
            
#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}

