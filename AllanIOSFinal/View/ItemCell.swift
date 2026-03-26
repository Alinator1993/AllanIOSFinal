//
//  ItemCell.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import SwiftUI
 
struct ItemCell: View {
    let item: FlickrItem
    
    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: item.media.m)) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 80, height: 80)
                        .clipped()
                        .cornerRadius(8)
                case .failure:
                    Image(systemName: "photo")
                        .frame(width: 80, height: 80)
                        .foregroundColor(.secondary)
                default:
                    ProgressView()
                        .frame(width: 80, height: 80)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title.isEmpty ? "Untitled" : item.title)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(cleanAuthor(item.author))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
    }
    
    private func cleanAuthor(_ raw: String) -> String {
        if let start = raw.range(of: "(\""),
           let end = raw.range(of: "\")") {
            return String(raw[start.upperBound..<end.lowerBound])
        }
        return raw
    }
}
