import UIKit

// MARK: - Custom Delegate Protocol
protocol FilterDelegate: AnyObject {
    func didApplyFilters(_ options: FilterOptions)
}

final class FilterViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet private weak var sortSegmentedControl: UISegmentedControl!
    @IBOutlet private weak var onViewSwitch: UISwitch!
    @IBOutlet private weak var favoritesSwitch: UISwitch!
    @IBOutlet private weak var applyButton: UIButton!

    // MARK: - Properties
    weak var delegate: FilterDelegate?
    var currentOptions = FilterOptions()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        sortSegmentedControl.selectedSegmentIndex = currentOptions.sortOrder.rawValue
        onViewSwitch.isOn = currentOptions.onlyOnView
        favoritesSwitch.isOn = currentOptions.onlyFavorites
        applyButton.layer.cornerRadius = 12
    }

    // MARK: - IBActions
    @IBAction private func resetTapped(_ sender: UIBarButtonItem) {
        currentOptions = FilterOptions()
        sortSegmentedControl.selectedSegmentIndex = ArtworkSortOrder.defaultOrder.rawValue
        onViewSwitch.isOn = false
        favoritesSwitch.isOn = false
    }

    @IBAction private func closeTapped(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }

    @IBAction private func applyTapped(_ sender: UIButton) {
        let selectedOrder = ArtworkSortOrder(rawValue: sortSegmentedControl.selectedSegmentIndex) ?? .defaultOrder
        let updatedOptions = FilterOptions(
            sortOrder: selectedOrder,
            onlyOnView: onViewSwitch.isOn,
            onlyFavorites: favoritesSwitch.isOn
        )
        delegate?.didApplyFilters(updatedOptions)
        dismiss(animated: true)
    }
}
