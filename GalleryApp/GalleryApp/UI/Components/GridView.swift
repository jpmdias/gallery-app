import SwiftUI

struct GridView<Data, Content>: View where Data: RandomAccessCollection, Content: View, Data.Element: Identifiable {

    private let chunkedData: [[Data.Element]]
    private let content: (Data.Element) -> Content
    private let columns: Int
    private let cellSpacing: CGFloat

    init(
        _ data: Data,
        columns: Int = 2,
        spacing: CGFloat = 2,
        content: @escaping (Data.Element) -> Content
    ) {
        self.chunkedData = data.map { $0 }.chunked(into: columns)
        self.columns = columns
        self.cellSpacing = spacing
        self.content = content
    }

    var body: some View {
        GeometryReader { geometry in
            List {
                ForEach(0..<self.chunkedData.count, id: \.self) { index in
                    HStack(spacing: self.cellSpacing) {
                        ForEach(self.chunkedData[index], id: \.id) { element in
                            self.content(element)
                                .frame(
                                    width: self.cellSize(geometry: geometry),
                                    height: self.cellSize(geometry: geometry)
                                )
                        }
                    }.listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: self.cellSpacing, trailing: 0))
                }
            }
        }
    }

    private func cellSize(geometry: GeometryProxy) -> CGFloat {
        geometry.size.width / CGFloat(self.columns)
    }
}

#if DEBUG
struct GridView_Previews: PreviewProvider {

    struct Month: Identifiable {
        let id: Int
        let month: String
    }

    static let months: [Month] = [
        Month(id: 0, month: "January"),
        Month(id: 1, month: "February"),
        Month(id: 2, month: "March"),
        Month(id: 3, month: "April"),
        Month(id: 4, month: "May"),
        Month(id: 5, month: "June"),
        Month(id: 6, month: "July"),
        Month(id: 7, month: "August"),
        Month(id: 8, month: "September"),
        Month(id: 9, month: "October"),
        Month(id: 10, month: "November"),
        Month(id: 11, month: "December")
    ]

    static var previews: some View {
        GridView(months) { month in
            Text(month.month)
        }
    }
}
#endif
