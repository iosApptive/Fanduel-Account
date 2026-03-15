
struct FeedCell:View {
    var body: some View {
        VStack {
            Rectangle()
                .frame(height: 220)

            HStack(alignment:.top) {
                Circle()
                    .frame(width: 45, height: 45)
                VStack(alignment:.leading) {
                    Text("Put Yourself first & Success Will Follow Relentlessly | Napoleon Hill")
                        .fontWeight(.bold)
                    Text("Napoleon Hill Notes 204K views 2 months ago")
                        .font(.footnote)
                        .foregroundStyle(.gray)
                }

                Spacer()
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90))
                    .offset(y: 10)
            }
            .frame(maxWidth: .infinity,alignment: .leading)
            .padding([.horizontal,.bottom])
        }
    }
}
