import Testing
@testable import Panel47

struct BrewListingTests {
    @Test func splitsFormulaeAndCasks() {
        let listing = BrewListing(lines: ["==> Formulae", "abseil", "docker", "", "==> Casks", "docker", "warp"])

        #expect(listing.sections.map(\.title) == ["Formulae", "Casks"])
        #expect(listing.sections.map(\.items) == [["abseil", "docker"], ["docker", "warp"]])
        #expect(listing.notes.isEmpty)
    }

    @Test func namesWithoutAHeadingStillList() {
        let listing = BrewListing(lines: ["abseil", "openssl@3"])

        #expect(listing.sections.map(\.title) == ["Installed"])
        #expect(listing.sections.first?.items == ["abseil", "openssl@3"])
    }

    @Test func warningsAreKeptApartFromPackages() {
        let listing = BrewListing(lines: ["Warning: something is off", "==> Formulae", "abseil"])

        #expect(listing.notes == ["Warning: something is off"])
        #expect(listing.sections.first?.items == ["abseil"])
    }

    @Test func noOutputIsEmpty() {
        #expect(BrewListing(lines: []).isEmpty)
    }
}
