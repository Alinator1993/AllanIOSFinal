//
//  ItemDetails.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import SwiftUI
 
struct ItemDetails: View {
    let item: FlickrItem
    
    @State private var imageSize: CGSize?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                AsyncImage(url: URL(string: item.media.m)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxWidth: .infinity)
                            .cornerRadius(12)
                            .onAppear {
                                // Load the image data to get pixel dimensions
                                loadImageSize()
                            }
                    case .failure:
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .frame(maxWidth: .infinity, minHeight: 200)
                            .foregroundColor(.secondary)
                    default:
                        ProgressView()
                            .frame(maxWidth: .infinity, minHeight: 200)
                    }
                }
                
                Text(item.title.isEmpty ? "Untitled" : item.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                if let size = imageSize {
                    Label(
                        "\(Int(size.width)) × \(Int(size.height)) pixels",
                        systemImage: "ruler"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                }
                
                Divider()
                
                DetailRow(label: "Author", value: cleanAuthor(item.author))
                DetailRow(label: "Published", value: formattedDate(item.published))
                DetailRow(label: "Tags", value: item.tags.isEmpty ? "None" : item.tags)
                
                Divider()
                
                ShareLink(
                    item: URL(string: item.link) ?? URL(string: "https://flickr.com")!,
                    subject: Text(item.title),
                    message: Text("Check out this photo on Flickr!")
                ) {
                    Label("Share Photo", systemImage: "square.and.arrow.up")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .padding()
        }
        .navigationTitle("Photo Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func loadImageSize() {
        guard let url = URL(string: item.media.m) else { return }
        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let uiImage = UIImage(data: data) {
                    await MainActor.run {
                        imageSize = uiImage.size
                    }
                }
            } catch {
                print("Could not load image size: \(error)")
            }
        }
    }
    
    private func cleanAuthor(_ raw: String) -> String {
        if let start = raw.range(of: "(\""),
           let end = raw.range(of: "\")") {
            return String(raw[start.upperBound..<end.lowerBound])
        }
        return raw
    }
    
    private func formattedDate(_ isoString: String) -> String {
        let formatter = ISO8601DateFormatter()
        if let date = formatter.date(from: isoString) {
            let display = DateFormatter()
            display.dateStyle = .medium
            display.timeStyle = .short
            return display.string(from: date)
        }
        return isoString
    }
}
 
struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
            Text(value)
                .font(.body)
        }
        .padding(.vertical, 2)
    }
}
