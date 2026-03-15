//
//  ConditionView.swift
//  Marketplace
//
//  Created by Guyvenson Cadet on 2/16/26.
//
import SwiftUI

struct ConditionView:View {
    @Binding var selection:Condition?
    var body: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack {
                ForEach(Condition.allCases) { item in
                    Text(item.item)
                        .makeBubble(fg: foreground(item), bg: background(item))
                        .onTapGesture {
                            selection = item
                        }
                }
            }
            .padding(.horizontal)
        }
    }

    func foreground(_ item:Condition) -> Color {
        selection == item ? .blue : .black
    }

    func background(_ item:Condition) -> Color {
        selection == item ? .blue.opacity(0.15) : Color(.systemGray6)
    }
}


enum Condition:String, CaseIterable, Identifiable,Codable {
    case new
    case usedLikeNew
    case usedGood
    case usedFair


    var id: String { self.rawValue }

    var item:String {
        switch self {
        case .new:
            return "New"
        case .usedLikeNew:
            return "Used-like new"
        case .usedGood:
            return "Used-good"
        case .usedFair:
            return "Used-fair"
        }
    }
}
