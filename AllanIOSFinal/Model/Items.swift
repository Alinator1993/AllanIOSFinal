//
//  Items.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import Foundation
 
struct FlickrFeed: Decodable {
    let title: String
    let link: String
    let description: String
    let modified: String
    let generator: String
    let items: [FlickrItem]
}
 
struct FlickrItem: Decodable, Identifiable {
    let id = UUID()
    
    let title: String
    let link: String
    let media: Media
    let dateTaken: String
    let description: String
    let published: String
    let author: String
    let authorID: String
    let tags: String
 
    enum CodingKeys: String, CodingKey {
        case title, link, media
        case dateTaken = "date_taken"
        case description, published, author
        case authorID = "author_id"
        case tags
    }
}
 
struct Media: Decodable {
    let m: String
}
