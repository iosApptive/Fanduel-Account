//
//  Category.swift
//  YoutubeClone
//
//  Created by Guyvenson Cadet on 3/14/26.
//


enum Category:String,Identifiable,CaseIterable{
    case music
    case comedy
    case podcast
    case news
    case gaming
    case wealth
    case sales
    case sports
    var id: String { self.rawValue }
}

struct ContentCategoryView:View {
    var body: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(Category.allCases) { category in
                    Text(category.rawValue.capitalized)
                        .font(.caption)
                        .padding(.horizontal)
                        .frame(height: 35)
                        .background(Color(.systemGray6),in:.rect(cornerRadius: 12))
                }
            }.padding(.horizontal)
        }
    }
}
