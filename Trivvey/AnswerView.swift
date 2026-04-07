//
//  AnswerView.swift
//  Trivvey
//
//  Created by Eric Meyer on 4/6/26.
//
import SwiftUI

struct AnswerView: View {
    
    let question: Question
    @State private var selected: String? = nil
    
    var isCorrect: Bool {
        selected == question.correctAnswer
    }
    
    func choiceButton(_ letter: String, _ choice: String) -> some View {
        Button {
            selected = choice
        } label: {
            Text("\(letter). \(choice)")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(selected == choice ? (isCorrect ? Color.green : Color.red) : Color.blue.opacity(0.3), lineWidth: 2)
                )
        }
        .foregroundColor(.black)
    }
    var body: some View {
        VStack(spacing: 24) {
            Text(question.question)
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            
            VStack(spacing: 12) {
                HStack(spacing: 12) {
                    choiceButton("A", question.choices[0])
                    choiceButton("B", question.choices[1])
                }
                HStack(spacing: 12) {
                    choiceButton("C", question.choices[2])
                    choiceButton("D", question.choices[3])
                }
            }
            if selected != nil {
                Text(isCorrect ? "Correct!" : "Wrong!")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(isCorrect ? .green : .red)
            }
            
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}
    
