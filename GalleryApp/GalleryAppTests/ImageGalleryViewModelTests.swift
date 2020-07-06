import XCTest
@testable import GalleryApp

final class ImageGalleryViewModelTests: XCTestCase {

    private var container: DIContainer!
    private var viewModel: ImageGalleryViewModel!

    override func setUp() {
        container = .stub
        viewModel = ImageGalleryViewModel(container: container)
    }

    func test_whenSearchCalled_stateIsUpdated() {
        // Given
        let initialState = viewModel.state
        viewModel.query = "Test"

        // When
        viewModel.search()

        // Then
        XCTAssertEqual(initialState, .initial)
        if case let .loaded(content) = viewModel.state {
            XCTAssertEqual(content.isEmpty, false)
        } else {
            XCTFail("The state is not correctly updated.")
        }
    }

    func test_whenLastPhotoAppear_stateIsUpdated() {
        // Given
        let photo = Photo(id: "0", title: "Test")
        let initialState: ImageGalleryViewModel.State = .loaded(content: [photo])
        viewModel.state = initialState

        // When
        viewModel.photoDidAppear(photo: photo)

        // Then
        XCTAssertNotEqual(initialState, viewModel.state)
        if case let .loaded(content) = viewModel.state {
            XCTAssertEqual(content.isEmpty, false)
            XCTAssertEqual(content.contains(photo), true)
        } else {
            XCTFail("The state is not correctly updated.")
        }
    }
}

extension ImageGalleryViewModel.State: Equatable {

    public static func == (
        lhs: ImageGalleryViewModel.State,
        rhs: ImageGalleryViewModel.State
    ) -> Bool {
        switch (lhs, rhs) {
            case (.initial, .initial): return true
            case (.loading, .loading): return true
            case (.failed, .failed): return true
            case let (.loaded(lhsContent), .loaded(rhsContent)): return lhsContent == rhsContent
            default: return false
        }
    }

}
