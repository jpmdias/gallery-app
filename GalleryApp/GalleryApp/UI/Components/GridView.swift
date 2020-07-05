import SwiftUI

struct GridView<Data, Content>: View where Data: RandomAccessCollection, Content: View {

    private struct IdentifiableObject : Identifiable { var id: Int }

    private let data: [Data.Element]
    private let content: (Data.Element) -> Content
    private let columns: (portrait: Int, landscape: Int)

    private let cellSpacing: CGFloat = 2

    private var gridCols: Int {
        UIDevice.current.orientation.isPortrait
            ? columns.portrait
            : columns.landscape
    }

    private var rows: Int {
        data.count / gridCols
    }

    init(
        _ data: Data,
        columns: (portrait: Int, landscape: Int),
        content: @escaping (Data.Element) -> Content
    ) {
        self.data = data.map { $0 }
        self.content = content
        self.columns = (portrait: max(columns.portrait, 1), landscape: max(columns.landscape, 1))
    }

    var body: some View {
        GeometryReader { geometry in
            Group {
                ScrollView {
                    self.content(using: geometry)
                }
            }
        }
    }

    private func rowAtIndex(
        _ index: Int,
        geometry: GeometryProxy,
        isLastRow: Bool = false
    ) -> some View {
        HStack(spacing: cellSpacing) {
            ForEach((0..<(isLastRow ? data.count % gridCols : gridCols))
                .map(IdentifiableObject.init)) { column in
                    self.content(self.data[index + column.id])
                        .frame(width: geometry.size.width / CGFloat(self.gridCols))
            }
            if isLastRow { Spacer() }
        }
    }

    private func content(using geometry: GeometryProxy) -> some View {
        VStack(spacing: cellSpacing) {
            ForEach((0..<self.rows).map(IdentifiableObject.init)) { row in
                self.rowAtIndex(
                    row.id * self.gridCols,
                    geometry: geometry
                )
            }
            // Handle last row
            if (self.data.count % self.gridCols > 0) {
                self.rowAtIndex(
                    self.gridCols * self.rows,
                    geometry: geometry,
                    isLastRow: true
                )
            }
        }
    }

}

#if DEBUG
struct GridView_Previews: PreviewProvider {

    static let months: [String] = [
        "January",
        "February",
        "March",
        "April",
        "May",
        "June",
        "July",
        "August",
        "September",
        "October",
        "November",
        "December"
    ]

    static var previews: some View {
        GridView(months, columns: (2, 3)) { month in
            Text(month)
        }
    }
}
#endif
