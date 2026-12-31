# 100 Days of SwiftUI

My projects from [100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui), Paul Hudson's free course on building apps with Swift and SwiftUI. Each folder holds a separate Xcode project except the technique projects, which have a README describing what I changed in earlier projects.

## Projects

Projects without a number are challenges from the course's review days, which I built from scratch without a tutorial. 

Some projects are technique projects which involve revisiting an older project to employ new techniques.

| # | Project | What it does | What I practised |
|---|---|---|---|
| 1 | [WeSplit](01-WeSplit) | Adds a tip to a bill and splits the total between any number of people | Forms, `@State`, `@FocusState`, computed properties, currency formatting |
| 2 | [GuessTheFlag](02-GuessTheFlag) | A flag quiz that tracks your current streak and high score | Stacks, image buttons, gradients, materials |
| 3 | [ViewsAndModifiers](03-ViewsAndModifiers) | Explores how SwiftUI views and modifiers work | View composition, custom modifiers and containers |
| | [RockPaperScissors](RockPaperScissors) | A brain-training game: the app picks a move and tells you to win or lose, and you have to choose the right answer | Building an app from scratch, `@State`, random values, conditional logic, alerts |
| 4 | [BetterRest](04-BetterRest) | Suggests a bedtime based on when you want to wake up, how much sleep you want and how much coffee you drink | `Stepper`, `DatePicker`, `Date` and `DateComponents`, Create ML, Core ML |
| 5 | [WordScramble](05-WordScramble) | Shows a random word and challenges you to make as many new words as you can from its letters | `List`, loading files from the app bundle, string methods, `UITextChecker`, `onAppear` |
| 6 | [Animation](06-Animation) | Explores how SwiftUI animates changes to views | Implicit and explicit animations, `withAnimation`, animating bindings, `DragGesture`, transitions, custom transitions with `ViewModifier` |
| | [Edutainment](Edutainment) | A times tables game: choose which table to practise and how many questions to answer | Building an app from scratch, `Stepper`, `@State`, arrays, random values, animation |
| 7 | [iExpense](07-iExpense) | Tracks personal and business expenses in separate sections, styles amounts by size and saves them between launches | `@Observable`, sheets, `@Environment(\.dismiss)`, `List` sections, deleting list items, `UserDefaults`, `Codable`, `Identifiable`, `Locale` |
| 8 | [Moonshot](08-Moonshot) (in progress) | Shows the history of NASA's Apollo missions and their astronauts | `GeometryReader`, `ScrollView`, `NavigationLink`, nested `Codable` data, grids |

## Running a project

You need Xcode 27.0 or later. Open the `.xcodeproj` file in a project's folder, choose an iPhone simulator running iOS 27.0 or later and press **⌘R**.
