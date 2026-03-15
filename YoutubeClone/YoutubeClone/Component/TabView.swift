//
//  Tab.swift
//  YoutubeClone
//
//  Created by Guyvenson Cadet on 3/14/26.
//



enum Tab: String, CaseIterable, Identifiable {
    case home, shorts, new,subscripttion, account
    var id: String { self.rawValue }

    var systemImage: String {
        switch self {
        case .home:
            return "house"
        case .shorts:
            return "bolt"
        case .new:
            return "plus"
        case .subscripttion:
            return "play.rectangle.on.rectangle"
        case .account:
            return "person"
        }
    }
}

struct TabBarView:View {
    @Binding var selection:Tab
    var body: some View {
        HStack(spacing:0) {
            ForEach(Tab.allCases) { item in
                ZStack {


                    if item == .new {
                        Circle()
                            .fill(.thinMaterial)
                            .frame(width: 35, height: 35)
                        Image(systemName: item.systemImage)
                            .frame(maxWidth: .infinity)
                            .font(.title2)

                    }

                    VStack(spacing:8) {


                        if item != .new {
                            Image(systemName: item.systemImage)
                                .font(.title3)
                                .symbolVariant(symbolVariant(item))
                                .frame(maxWidth: .infinity)

                            Text(item.rawValue.capitalized)
                                .font(.caption)
                        }

                    }
                }
                .foregroundStyle(.white)
                .onTapGesture {
                    selection = item
                }
            }
        }
        .padding(.top,8)
        .background(.black)
    }

    private func symbolVariant(_ item:Tab) -> SymbolVariants {
        selection == item ? .fill : .none
    }

}
