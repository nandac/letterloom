/// test-from-contact
///
/// Synopsis:
/// Test case that validates the letterloom function correctly renders the
/// sender's phone, fax, email and website below the sender address.
///
/// Purpose:
/// Ensures that from-phone, from-fax, from-email and from-web are added as
/// labelled sender lines in the normal-flow header and in a side-by-side
/// letterhead, and that the date width matching includes them.
///
/// Test Scenarios:
/// - Scenario 1: string phone, fax, email and website below the address
/// - Scenario 2: content email and website, no phone or fax, with
///   sender-position: right
/// - Scenario 3: phone, fax, email and website without an address
/// - Scenario 4: custom labels
/// - Scenario 5: left-aligned sender block and date
/// - Scenario 6: only some contact fields supplied
/// - Scenario 7: centred sender block and date
/// - Scenario 8: none on the phone, fax and web labels; the email keeps its
///   default label
/// - Scenario 9: symbol labels from Typst's sym module, which render with the
///   embedded fonts (emoji and icon-font labels are not tested because they
///   need a font that tt does not load by default)
/// - Scenario 10: image labels
/// - Scenario 11: labels set but values omitted, so no contact line is shown
///
/// Expected Behavior:
/// Each contact value follows the address on its own line, preceded by
/// its label. A string email renders as a mailto: link and a string website as
/// a link. Content values render as given. A contact line that
/// is not supplied is omitted together with its label. A label set to none is
/// omitted and its value is shown alone. The contact lines follow
/// from-alignment (left, center or right) together with the rest of the sender block.
#import "/src/lib.typ": *

// Scenario 1: string phone, fax, email and website below the address
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 2: content email and website, no phone or fax, with sender-position: right
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-email: link("mailto:estate@dimbleby.org")[estate\@dimbleby.org],
  from-web: link("https://www.dimbleby.org")[www.dimbleby.org],
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
  letterhead: (
    file: read("/docs/images/letterhead-small.png", encoding: none),
    width: 65mm,
    sender-position: right,
    image-inset: (top: 10mm, rest: 5mm),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 3: phone, fax, email and website without an address
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "https://www.dimbleby.org",
  required-fields: ("from-name", "to-name", "to-address", "date", "salutation", "subject", "closing", "signatures"),
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 4: custom labels
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-phone-label: "Phone:",
  from-fax: "+44 117 496 0001",
  from-fax-label: "Facsimile:",
  from-email: "estate@dimbleby.org",
  from-email-label: "E-mail:",
  from-web: "www.dimbleby.org",
  from-web-label: "Website:",
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 5: left-aligned sender block and date
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  from-alignment: left,
  date-alignment: left,
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 6: only some contact fields supplied
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-fax: "+44 117 496 0001",
  from-web: "www.dimbleby.org",
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 7: centred sender block and date
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  from-alignment: center,
  date-alignment: center,
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 8: labels switched off with none on some fields
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  from-phone-label: none,
  from-fax-label: none,
  from-web-label: none,
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 9: symbol labels from Typst's sym module
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  from-phone-label: sym.dagger,
  from-fax-label: sym.bullet,
  from-email-label: sym.arrow.r,
  from-web-label: sym.star.filled,
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 10: image labels
#let icon(color) = image(
  bytes("<svg xmlns='http://www.w3.org/2000/svg' width='10' height='10'><circle cx='5' cy='5' r='5' fill='" + color + "'/></svg>"),
  format: "svg",
  height: 0.8em,
)
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone: "+44 117 496 0000",
  from-fax: "+44 117 496 0001",
  from-email: "estate@dimbleby.org",
  from-web: "www.dimbleby.org",
  from-phone-label: icon("red"),
  from-fax-label: icon("green"),
  from-email-label: icon("blue"),
  from-web-label: icon("orange"),
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.

// Scenario 11: labels set but values omitted
#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: [
    The Dimbleby Estate \
    Cheswick Village \
    Middle Upton \
    Bristol BS16 1GU
  ],
  from-phone-label: "Phone:",
  from-fax-label: "Facsimile:",
  from-email-label: "E-mail:",
  from-web-label: "Website:",
  to-name: "Evergreen Tree Surgeons",
  to-address: [
    Midtown Lane \
    Cheswick Village \
    Stoke Gifford \
    Bristol BS16 1GU
  ],
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
  closing: "Sincerely yours,",
  signatures: (
    (name: "Lord Albus Dimbleby"),
  ),
)

We are writing to request you to visit The Dimbleby Estate in Cheswick Village to assess a stand of lordly Heritage Oak Trees that have stood the test of time, but whose strength might have been compromised by the wild squall that ripped through the region last week.

Thank you kindly.
