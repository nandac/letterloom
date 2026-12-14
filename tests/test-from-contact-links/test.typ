/// test-from-contact-links
///
/// Synopsis:
/// Test case that validates the link targets generated for the sender's email
/// and website.
///
/// Purpose:
/// A link's target is not visible in a reference image, so this test asserts
/// the targets directly. It guards against a website such as "httpbin.org"
/// being mistaken for a URL that already has a scheme.
///
/// Test Scenarios:
/// - Scenario 1: string email becomes a mailto: link
/// - Scenario 2: string website without a scheme gets https:// added
/// - Scenario 3: website starting with https:// or http:// is left unchanged
/// - Scenario 4: website whose host merely starts with "http" gets https:// added
/// - Scenario 5: website with an upper-case protocol is left unchanged
/// - Scenario 6: website without a protocol whose query contains "://" is
///   not mistaken for an unsupported protocol
/// - Scenario 7: content email and website are not turned into links (a link
///   the caller supplies is kept as is)
///
/// Expected Behavior:
/// The destinations found in the compiled document match the expected list.
#import "/src/lib.typ": *

#let args(web, email) = (
  from-name: "The Dimbleby Family",
  from-address: "The Dimbleby Estate",
  from-web: web,
  from-email: email,
  to-name: "Evergreen Tree Surgeons",
  to-address: "Midtown Lane",
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: "Pruning of Heritage Oak Trees",
  closing: "Sincerely yours,",
  signatures: ((name: "Lord Albus Dimbleby"),),
)

// Each call renders a complete letter. Links are collected from all of them,
// in document order.
#letterloom(none, ..args("www.dimbleby.org", "estate@dimbleby.org"))
#letterloom(none, ..args("https://secure.dimbleby.org", "estate@dimbleby.org"))
#letterloom(none, ..args("http://plain.dimbleby.org", "estate@dimbleby.org"))
#letterloom(none, ..args("httpbin.org", "estate@dimbleby.org"))
#letterloom(none, ..args("HTTPS://Upper.dimbleby.org", "estate@dimbleby.org"))
#letterloom(none, ..args("dimbleby.org/?next=https://x.org", "estate@dimbleby.org"))
#letterloom(none, ..args(
  link("https://content.dimbleby.org")[content.dimbleby.org],
  [estate\@dimbleby.org],
))

#context {
  let found = query(link).map(l => l.dest)
  assert.eq(found, (
    "mailto:estate@dimbleby.org", "https://www.dimbleby.org",
    "mailto:estate@dimbleby.org", "https://secure.dimbleby.org",
    "mailto:estate@dimbleby.org", "http://plain.dimbleby.org",
    "mailto:estate@dimbleby.org", "https://httpbin.org",
    "mailto:estate@dimbleby.org", "HTTPS://Upper.dimbleby.org",
    "mailto:estate@dimbleby.org", "https://dimbleby.org/?next=https://x.org",
    // The content website is the caller's own link; the content email adds none.
    "https://content.dimbleby.org",
  ))
}
