//
//  NotesListView.swift
//  WeatherNotes
//

import SwiftUI

struct NotesListView: View {
    @StateObject private var viewModel = NotesListViewModel()
    @State private var showAddNote = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if viewModel.isLoading {
                    ProgressView("Завантаження...")
                } else if viewModel.notes.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "note.text")
                            .font(.system(size: 60))
                            .foregroundColor(.secondary)
                        Text("Немає заміток")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text("Додайте першу замітку")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(viewModel.notes) { note in
                            NavigationLink(destination: NoteDetailView(note: note)) {
                                NoteRowView(note: note)
                            }
                        }
                        .onDelete(perform: deleteNotes)
                    }
                    .refreshable {
                        viewModel.refreshNotes()
                    }
                }
            }
            .navigationTitle("Замітки")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showAddNote = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddNote) {
                AddNoteView(isPresented: $showAddNote) {
                    viewModel.refreshNotes()
                }
            }
            .alert("Помилка", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                Text(viewModel.errorMessage ?? "")
            }
        }
    }
    
    private func deleteNotes(at offsets: IndexSet) {
        offsets.forEach { index in
            viewModel.deleteNote(viewModel.notes[index])
        }
    }
}

struct NoteRowView: View {
    let note: Note
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: note.weather.iconURL) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                ProgressView()
            }
            .frame(width: 50, height: 50)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(note.text)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(note.shortDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(note.weather.temperatureString)
                .font(.title3)
                .fontWeight(.semibold)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NotesListView()
}

