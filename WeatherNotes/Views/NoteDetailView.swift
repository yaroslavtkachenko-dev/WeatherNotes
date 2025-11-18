//
//  NoteDetailView.swift
//  WeatherNotes
//

import SwiftUI

struct NoteDetailView: View {
    @StateObject private var viewModel: NoteDetailViewModel
    
    init(note: Note) {
        _viewModel = StateObject(wrappedValue: NoteDetailViewModel(note: note))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Замітка")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text(viewModel.title)
                        .font(.title2)
                        .fontWeight(.bold)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.blue)
                    Text(viewModel.dateTime)
                        .font(.subheadline)
                    Spacer()
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                
                VStack(spacing: 16) {
                    Text("Погода")
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    HStack(spacing: 20) {
                        AsyncImage(url: viewModel.iconURL) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 100, height: 100)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text(viewModel.temperature)
                                .font(.system(size: 48, weight: .bold))
                            
                            Text(viewModel.weatherDescription)
                                .font(.title3)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                    
                    Divider()
                    
                    VStack(spacing: 12) {
                        DetailRow(icon: "thermometer", title: "Відчувається як", value: viewModel.feelsLike)
                        DetailRow(icon: "humidity", title: "Вологість", value: viewModel.humidity)
                        DetailRow(icon: "location", title: "Місто", value: viewModel.cityName)
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Деталі")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Detail Row
struct DetailRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 24)
            
            Text(title)
                .foregroundColor(.secondary)
            
            Spacer()
            
            Text(value)
                .fontWeight(.medium)
        }
    }
}

