import UIKit
import Kingfisher

final class ArtworkCell: UITableViewCell {

    static let reuseIdentifier = "ArtworkCell"

    // MARK: - IBOutlets
    @IBOutlet private weak var thumbnailImageView: UIImageView!
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var artistLabel: UILabel!
    @IBOutlet private weak var yearLabel: UILabel!
    @IBOutlet private weak var favoriteImageView: UIImageView!

    // MARK: - Lifecycle
    override func awakeFromNib() {
        super.awakeFromNib()
        thumbnailImageView.layer.cornerRadius = 8
        thumbnailImageView.clipsToBounds = true
        thumbnailImageView.backgroundColor = .secondarySystemBackground
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        thumbnailImageView.kf.cancelDownloadTask()
        thumbnailImageView.image = nil
        titleLabel.text = nil
        artistLabel.text = nil
        yearLabel.text = nil
        favoriteImageView.isHidden = true
    }

    // MARK: - Configuration
    func configure(with artwork: Artwork, feedback: ArtworkFeedback) {
        titleLabel.text = artwork.title
        artistLabel.text = artwork.displayArtist

        if feedback.rating > 0 {
            yearLabel.text = "\(artwork.displayYear)  •  ★ \(feedback.rating)/5"
        } else {
            yearLabel.text = artwork.displayYear
        }

        favoriteImageView.isHidden = !feedback.isFavorite

        let placeholder = UIImage(systemName: "photo.artframe")
        thumbnailImageView.kf.indicatorType = .activity
        thumbnailImageView.kf.setImage(
            with: artwork.thumbnailURL,
            placeholder: placeholder,
            options: [
                .transition(.fade(0.2)),
                .cacheOriginalImage
            ]
        )
    }
}
