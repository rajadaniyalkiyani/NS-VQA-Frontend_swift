//
//  CFGModel.swift
//  VQAapplication
//
//  Created by Macbook Pro on 20/09/2025.
//
struct CFGRule: Codable,Identifiable {
    let id: Int
    let lhs: String
    let rhs: String
}

