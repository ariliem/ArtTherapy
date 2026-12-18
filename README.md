# ArtTherapy

A curated iOS gallery client exploring artworks from the Art Institute of Chicago collection with personal ratings, comments, and favorites.

## API Used
- **Art Institute of Chicago API**: [https://api.artic.edu/docs/](https://api.artic.edu/docs/)
- Endpoint: `https://api.artic.edu/api/v1/artworks` (with IIIF Image API v2 for artwork images).

## Features & Architecture
- **Gallery List (`GalleryViewController`)**: Displays artworks in a `UITableView` with custom `ArtworkCell` rows (showing favorite heart indicator and star rating when set), category filtering via `UISegmentedControl` (`All`, `Paintings`, `Sculptures`, `Prints`), and `Loading` & `Error` states.
- **Artwork Detail (`ArtworkDetailViewController`)**: Pushed via `UINavigationController`, passing the `Artwork` struct forward to show high-resolution art, museum exhibition status (`is_on_view`), medium, dimensions, historical context, a Favorite heart button in the navigation bar, and saved rating/comment section.
- **Rate & Comment Modal (`FeedbackViewController`)**: Presented modally from the Detail screen, allowing users to pick a 1–5 star rating (`UISegmentedControl`), toggle Favorite (`UISwitch`), and write a comment (`UITextView`). Saves to `UserDefaults` via `FeedbackStorage` and passes updates back through a custom `FeedbackDelegate` protocol.
- **Filter & Sort Modal (`FilterViewController`)**: Presented modally with `UISegmentedControl` (sort by year) and `UISwitch` toggles (`Only On View in Museum` and `Only Favorites`), passing `FilterOptions` back via `FilterDelegate`.

## Swift Packages (SPM)
- **Kingfisher (`7.12.0`)**: [https://github.com/onevcat/Kingfisher](https://github.com/onevcat/Kingfisher) — Chosen for asynchronous image downloading, memory/disk caching, and automatic task cancellation in reused `UITableViewCell` instances.

## Screenshots
*(Add screenshots of Gallery List, Artwork Detail, Rate & Comment Modal, Filter Modal, Loading State, and Error State before final submission)*
