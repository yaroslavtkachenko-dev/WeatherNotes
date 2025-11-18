//
//  AddNoteView.swift
//  WeatherNotes
//

import SwiftUI

struct AddNoteView: View {
    @StateObject private var viewModel = AddNoteViewModel()
    @Binding var isPresented: Bool
    var onNoteSaved: () -> Void
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                TextField("Введіть текст замітки", text: $viewModel.noteText, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(3...6)
                    .padding()
                
                if viewModel.isLoading {
                    ProgressView("Отримання погоди...")
                        .padding()
                }
                
                Spacer()
            }
            .navigationTitle("Нова замітка")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Скасувати") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Зберегти") {
                        Task {
                            await viewModel.saveNote()
                        }
                    }
                    .disabled(!viewModel.canSave)
                }
            }
            .alert("Помилка", isPresented: .constant(viewModel.errorMessage != nil)) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
            } message: {
                if let error = viewModel.errorMessage {
                    Text(error)
                }
            }
            .onChange(of: viewModel.isSaved) { oldValue, newValue in
                if newValue {
                    onNoteSaved()
                    isPresented = false
                }
            }
        }
    }
}

