import Foundation

/// `brew list -1` output sorted into its Formulae and Casks groups, so the
/// panel can draw a real list instead of echoing terminal text.
struct BrewListing: Equatable {
    struct Section: Equatable, Identifiable {
        let title: String
        var items: [String]
        var id: String { title }
    }

    var sections: [Section] = []
    /// Anything that isn't a package name, such as a warning from brew —
    /// kept so it can still be shown rather than silently dropped.
    var notes: [String] = []

    var isEmpty: Bool { sections.allSatisfy(\.items.isEmpty) }

    init(lines: [String]) {
        var title = "Installed"
        for line in lines {
            let text = line.trimmingCharacters(in: .whitespaces)
            if text.isEmpty { continue }
            if text.hasPrefix("==>") {
                title = text.dropFirst(3).trimmingCharacters(in: .whitespaces)
            } else if text.contains(where: \.isWhitespace) {
                // Package names never contain spaces.
                notes.append(text)
            } else if sections.last?.title == title {
                sections[sections.count - 1].items.append(text)
            } else {
                sections.append(Section(title: title, items: [text]))
            }
        }
    }
}
