import SwiftUI
import Playgrounds

struct ContentView: View {
    @State private var usedWords: [String] = [String]()
    @State private var rootWord = ""
    @State private var newWord = ""
    
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    
    @State private var score = 0
    @State private var wordScore = 0
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $newWord)
                        .textInputAutocapitalization(.never)
                }
                
                Section("Score: \(score)") {
                    ForEach(usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .navigationTitle(rootWord)
            .onSubmit(addNewWord)
            .onAppear(perform: startGame)
            .alert(errorTitle, isPresented: $showingError) {
                Button("OK") { }
            } message: {
                Text(errorMessage)
            }
            
            .toolbar {
                Button("New Game", action: startGame)
            }
        }
    }
    
    func addNewWord() {
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard answer.count > 0 else { return }
        
        guard isNotStartWord(word: answer) else {
            wordError(title: "Word is start word", message: "Be more original.")
            return
        }
        
        guard isOriginal(word: answer) else {
            wordError(title: "Word used alread", message: "Be more original.")
            return
        }
        
        guard isPossible(word: answer) else {
            wordError(title: "Word not possible", message: "You can't spell \(answer) from \(rootWord).")
            return
        }
        
        guard isReal(word: answer) else {
            wordError(title: "Word not recognised", message: "You cant just make them up...")
            return
        }
        
        guard isLongEnough(word: answer) else {
            wordError(title: "Word too short", message: "Word must be longer than 2 characters")
            return
        }
        
        wordScore = factorial(n: newWord.count)
        
        withAnimation {
            usedWords.insert("\(answer) (\(wordScore))", at: 0)
        }
        
        score = score + wordScore
        newWord = ""
    }
    
    func startGame() {
        usedWords = [String]()
        score = 0
        
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: ".txt") {
            if let startWords = try? String(contentsOf: startWordsURL, encoding: .utf8) {
                let allWords = startWords.components(separatedBy: "\n")
                rootWord = allWords.randomElement() ?? "silkworm"
                return
            }
        }
        
        fatalError("Could not load start.txt from bundle.")
    }
    
    func isOriginal(word: String) -> Bool {
        !usedWords.contains(word)
    }
    
    func isPossible(word: String) -> Bool {
        var tempWord = rootWord
        
        for letter in word {
            if let pos = tempWord.firstIndex(of: letter) {
                tempWord.remove(at: pos)
            } else {
                return false
            }
        }
        return true
    }
    
    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        
        return misspelledRange.location == NSNotFound
    }
    
    func isLongEnough(word: String) -> Bool {
        return (word.count > 2)
    }
    
    func isNotStartWord(word: String) -> Bool {
        return !(word == rootWord)
    }
    
    func wordError(title: String, message:String) {
        errorTitle = title
        errorMessage = message
        showingError = true
    }
    
    func factorial(n: Int) -> Int {
        if n == 1 {
            return 1
        }
        
        return (n * factorial(n: n-1))
    }
}

#Preview {
    ContentView()
}

