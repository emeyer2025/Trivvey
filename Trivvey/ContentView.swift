//
//  ContentView.swift
//  Trivvey
//
//  Created by Eric Meyer on 4/6/26.
//

import SwiftUI

struct ContentView: View {
    @State private var questions: [Question] = []
    @State private var allQuestions: [Question] = []

        
        var body: some View {
            NavigationStack {
                ScrollView {
                    VStack(spacing: 0) {
                        ForEach(Array(questions.enumerated()), id: \.offset) { index, q in
                            NavigationLink(destination: AnswerView(question: q)) {
                                HStack {
                                    Text(q.question)
                                        .foregroundColor(.black)
                                        .multilineTextAlignment(.leading)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                            }
                            Divider()
                        }
                    }
                    .background(Color.white)
                    .cornerRadius(12)
                    .padding()
                }
                .background(Color.white)
            
                .navigationTitle("Trivvey")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            withAnimation {
                                questions.shuffle()
                            }
                        } label: {
                            Image(systemName: "shuffle")
                                .font(.title2)
                                .foregroundColor(.black)
                        }
                    }
                }
                .onAppear {
                    loadQuestions()
                }
            }
            
        }
        
    func loadQuestions() {
        guard let url = Bundle.main.url(forResource: "questions", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Question].self, from: data)
        else { return }
        allQuestions = decoded
        refreshQuestions()
    }
    
    func refreshQuestions() {
        questions = Array(allQuestions.shuffled().prefix(8))
    }
    }
#Preview {
    ContentView()
}
