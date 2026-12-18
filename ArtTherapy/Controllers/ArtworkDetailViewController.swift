import UIKit
import Kingfisher

final class ArtworkDetailViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet private weak var artworkImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var artistLabel: UILabel!
    @IBOutlet private weak var statusLabel: UILabel!
    @IBOutlet private weak var metadataLabel: UILabel!
    @IBOutlet private weak var descriptionLabel: UILabel!
    @IBOutlet private weak var favoriteBarButton: UIBarButtonItem!
    @IBOutlet private weak var ratingLabel: UILabel!
    @IBOutlet private weak var commentLabel: UILabel!
    @IBOutlet private weak var feedbackButton: UIButton!

    // MARK: - Properties
    var artwork: Artwork?
    private var currentFeedback = ArtworkFeedback()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        loadFeedback()
        configureView()
    }

    // MARK: - Setup
    private func loadFeedback() {
        guard let artwork = artwork else { return }
        currentFeedback = FeedbackStorage.shared.feedback(for: artwork.id)
    }

    private func configureView() {
        guard let artwork = artwork else { return }

        title = artwork.artworkTypeTitle ?? "Artwork"
        artworkImageView.layer.cornerRadius = 12
        artworkImageView.clipsToBounds = true
        artworkImageView.backgroundColor = .secondarySystemBackground

        titleLabel.text = artwork.title
        artistLabel.text = artwork.displayArtist

        if artwork.isOnView {
            statusLabel.text = "● Currently On View in Museum"
            statusLabel.textColor = .systemGreen
        } else {
            statusLabel.text = "○ Not Currently on Public Display"
            statusLabel.textColor = .secondaryLabel
        }

        metadataLabel.text = "Year: \(artwork.displayYear)\nMedium: \(artwork.displayMedium)\nDimensions: \(artwork.displayDimensions)"
        descriptionLabel.text = artwork.displayDescription
        feedbackButton.layer.cornerRadius = 12

        let placeholder = UIImage(systemName: "photo.artframe")
        artworkImageView.kf.indicatorType = .activity
        artworkImageView.kf.setImage(
            with: artwork.fullImageURL,
            placeholder: placeholder,
            options: [.transition(.fade(0.25))]
        )

        updateFeedbackUI()
    }

    private func updateFeedbackUI() {
        let heartImageName = currentFeedback.isFavorite ? "heart.fill" : "heart"
        favoriteBarButton.image = UIImage(systemName: heartImageName)
        favoriteBarButton.tintColor = currentFeedback.isFavorite ? .systemRed : .systemBrown

        ratingLabel.text = "Your Rating: \(currentFeedback.starsDisplay)"

        if currentFeedback.hasComment {
            commentLabel.text = currentFeedback.trimmedComment
            commentLabel.textColor = .label
        } else {
            commentLabel.text = "No comment yet. Tap below to leave your note."
            commentLabel.textColor = .secondaryLabel
        }
    }

    // MARK: - IBActions
    @IBAction private func favoriteTapped(_ sender: UIBarButtonItem) {
        guard let artwork = artwork else { return }
        currentFeedback.isFavorite = FeedbackStorage.shared.toggleFavorite(for: artwork.id)
        updateFeedbackUI()
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "ShowFeedbackModal",
           let navController = segue.destination as? UINavigationController,
           let feedbackVC = navController.topViewController as? FeedbackViewController,
           let artwork = artwork {
            feedbackVC.artworkTitle = artwork.title
            feedbackVC.currentFeedback = currentFeedback
            feedbackVC.delegate = self
        }
    }
}

// MARK: - FeedbackDelegate
extension ArtworkDetailViewController: FeedbackDelegate {
    func didSaveFeedback(_ feedback: ArtworkFeedback) {
        guard let artwork = artwork else { return }
        currentFeedback = feedback
        FeedbackStorage.shared.save(feedback, for: artwork.id)
        updateFeedbackUI()
    }
}
