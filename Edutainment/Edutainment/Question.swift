//
//  question.swift
//  Edutainment
//
//  Created by Oscar Leigh on 27/12/2026.
//
import Foundation

struct Question : Identifiable {
    let id = UUID()
    var text = ""
    var answer = 0
    var userAnswer: Int?
}
