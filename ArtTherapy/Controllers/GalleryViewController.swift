import UIKit

final class GalleryViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet private weak var categorySegmentedControl: UISegmentedControl!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var errorStackView: UIStackView!
    @IBOutlet private weak var errorLabel: UILabel!
    @IBOutlet private weak var filterBarButton: UIBarButtonItem!

    // MARK: - Properties
    private var allArtworks: [Artwork] = []
    private var displayedArtworks: [Artwork] = []
    private var selectedCategory: ArtworkCategory = .all
    private var filterOptions = FilterOptions()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        loadArtworks()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if !allArtworks.isEmpty {
            applyFiltersAndSorting()
        }
    }

    private func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
    }

    // MARK: - Networking & State Management
    private func loadArtworks() {
        updateUI(for: .loading)

        ArtAPIService.shared.fetchArtworks { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }

                switch result {
                case .success(let artworks):
                    self.allArtworks = artworks
                    self.applyFiltersAndSorting()
                    self.updateUI(for: .loaded)
                case .failure(let error):
                    let message = error.errorDescription ?? "Failed to load artworks."
                    self.updateUI(for: .error(message))
                }
            }
        }
    }

    private func updateUI(for state: ScreenState) {
        switch state {
        case .loading:
            activityIndicator.startAnimating()
            tableView.isHidden = true
            errorStackView.isHidden = true
        case .loaded:
            activityIndicator.stopAnimating()
            tableView.isHidden = false
            errorStackView.isHidden = true
            tableView.reloadData()
        case .error(let message):
            activityIndicator.stopAnimating()
            tableView.isHidden = true
            errorStackView.isHidden = false
            errorLabel.text = message
        }
    }

    private func applyFiltersAndSorting() {
        var result = allArtworks.filter { artwork in
            selectedCategory.matches(artwork.artworkTypeTitle)
        }

        if filterOptions.onlyOnView {
            result = result.filter { $0.isOnView }
        }

        if filterOptions.onlyFavorites {
            result = result.filter { FeedbackStorage.shared.isFavorite(artworkId: $0.id) }
        }

        switch filterOptions.sortOrder {
        case .defaultOrder:
            break
        case .oldestFirst:
            result.sort { ($0.dateStart ?? Int.max) < ($1.dateStart ?? Int.max) }
        case .newestFirst:
            result.sort { ($0.dateStart ?? Int.min) > ($1.dateStart ?? Int.min) }
        }

        displayedArtworks = result
        filterBarButton.image = UIImage(
            systemName: filterOptions.isActive
                ? "line.3.horizontal.decrease.circle.fill"
                : "line.3.horizontal.decrease.circle"
        )
        tableView.reloadData()
    }

    // MARK: - IBActions
    @IBAction private func categoryChanged(_ sender: UISegmentedControl) {
        selectedCategory = ArtworkCategory(rawValue: sender.selectedSegmentIndex) ?? .all
        applyFiltersAndSorting()
    }

    @IBAction private func retryTapped(_ sender: UIButton) {
        loadArtworks()
    }

    // MARK: - Navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "ShowArtworkDetail",
           let detailVC = segue.destination as? ArtworkDetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {
            detailVC.artwork = displayedArtworks[indexPath.row]
            tableView.deselectRow(at: indexPath, animated: true)
        } else if segue.identifier == "ShowFilterModal",
                  let navController = segue.destination as? UINavigationController,
                  let filterVC = navController.topViewController as? FilterViewController {
            filterVC.currentOptions = filterOptions
            filterVC.delegate = self
        }
    }
}

// MARK: - UITableViewDataSource
extension GalleryViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return displayedArtworks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: ArtworkCell.reuseIdentifier,
            for: indexPath
        ) as! ArtworkCell
        let artwork = displayedArtworks[indexPath.row]
        let feedback = FeedbackStorage.shared.feedback(for: artwork.id)
        cell.configure(with: artwork, feedback: feedback)
        return cell
    }
}

// MARK: - UITableViewDelegate
extension GalleryViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "ShowArtworkDetail", sender: self)
    }
}

// MARK: - FilterDelegate
extension GalleryViewController: FilterDelegate {
    func didApplyFilters(_ options: FilterOptions) {
        filterOptions = options
        applyFiltersAndSorting()
    }
}
