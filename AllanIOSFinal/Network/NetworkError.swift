//
//  NetworkError.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import Foundation
 
enum NetworkError: Error {
    case invalidURL
    case noData
    case invalidResponse
    case invalidResponseCode
    case parsingError(underlying: Error)
}
