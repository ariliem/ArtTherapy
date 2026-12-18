import UIKit

// MARK: - Custom Delegate Protocol
protocol FeedbackDelegate: AnyObject {
    func didSaveFeedback(_ feedback: ArtworkFeedback)
}

final class FeedbackViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet private weak var artworkTitleLabel: UILabel!
    @IBOutlet private weak var ratingSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var favoriteSwitch: UISwitch!
    @IBOutlet private weak var commentTextView: UITextView!
    @IBOutlet private weak var saveButton: UIButton!

    // MARK: - Properties
    weak var delegate: FeedbackDelegate?
    var artworkTitle: String = ""
    var currentFeedback = ArtworkFeedback()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        artworkTitleLabel.text = artworkTitle
        let segmentIndex = max(0, min(currentFeedback.rating - 1, 4))
        ratingSegmentedControl.selectedSegmentIndex = currentFeedback.rating > 0 ? segmentIndex : 4
        favoriteSwitch.isOn = currentFeedback.isFavorite

        commentTextView.text = currentFeedback.comment
        commentTextView.layer.borderColor = UIColor.separator.cgColor
        commentTextView.layer.borderWidth = 1
        commentTextView.layer.cornerRadius = 10
        commentTextView.textContainerInset = UIEdgeInsets(top: 10, left: 8, bottom: 10, right: 8)

        saveButton.layer.cornerRadius = 12
    }

    // MARK: - IBActions
    @IBAction private func cancelTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }

    @IBAction private func clearTapped(_ sender: UIBarButtonItem) {
        ratingSegmentedControl.selectedSegmentIndex = UISegmentedControl.noSegment
        favoriteSwitch.isOn = false
        commentTextView.text = ""
    }

    @IBAction private func saveTapped(_ sender: UIButton) {
        let selectedRating = ratingSegmentedControl.selectedSegmentIndex >= 0
            ? ratingSegmentedControl.selectedSegmentIndex + 1
            : 0
        let updated = ArtworkFeedback(
            rating: selectedRating,
            comment: commentTextView.text ?? "",
            isFavorite: favoriteSwitch.isOn
        )
        delegate?.didSaveFeedback(updated)
        dismiss(animated: true)
    }
}
