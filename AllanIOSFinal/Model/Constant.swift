//
//  Constant.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import Foundation
 
struct Constant {
    static let baseURL = "https://api.flickr.com/services/feeds/photos_public.gne"
    
    static func searchURL(for tags: String) -> String? {
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "format", value: "json"),
            URLQueryItem(name: "nojsoncallback", value: "1"),
            URLQueryItem(name: "tags", value: tags)
        ]
        return components?.url?.absoluteString
    }
}
 
