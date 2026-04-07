struct Question: Codable {
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
    
    var choices: [String] {
        [A, B, C, D]
    }
    
    var correctAnswer: String {
        switch answer {
        case "A": return A
        case "B": return B
        case "C": return C
        case "D": return D
        default: return ""
        }
    }
}
