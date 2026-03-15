
struct HomeHeaderView:View {
    var body: some View {
        HStack {
            HStack(spacing:2) {
                Image(systemName: "play.rectangle.fill")
                    .foregroundStyle(.red)
                Text("YouTube")
                    .fontWeight(.bold)
            }
            .frame(maxWidth: .infinity,alignment: .leading)

            HStack(spacing:20) {
                Image(systemName: "wifi")
                Image(systemName: "bell")
                Image(systemName: "magnifyingglass")
            }
        }
        .font(.title2)
        .padding(.horizontal)
    }
}
