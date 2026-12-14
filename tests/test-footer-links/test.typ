/// test-footer-links
///
/// Synopsis:
/// Test case that validates the link targets generated for url and email
/// footer items.
///
/// Purpose:
/// A link's target is not visible in a reference image, so this test asserts
/// the targets directly. It guards against a footer website written without a
/// protocol becoming a relative link, and against a host that merely starts
/// with "http" being mistaken for a URL that already has a scheme.
///
/// Test Scenarios:
/// - Scenario 1: url without a protocol gets https:// added
/// - Scenario 2: url with https:// or http:// is left unchanged
/// - Scenario 3: url whose host starts with "http" gets https:// added
/// - Scenario 4: url with an upper-case protocol is left unchanged
/// - Scenario 5: email gets mailto: added
/// - Scenario 6: url without a protocol whose query contains "://" is not
///   mistaken for an unsupported protocol
///
/// Expected Behavior:
/// The destinations found in the compiled document match the expected list,
/// and the text shown for each item is the text the caller supplied.
#import "/src/lib.typ": *

#show: letterloom.with(
  from-name: "The Dimbleby Family",
  from-address: "The Dimbleby Estate",
  to-name: "Evergreen Tree Surgeons",
  to-address: "Midtown Lane",
  date: "01 January 1970",
  salutation: "Dear Mr Hawthorne,",
  subject: "Pruning of Heritage Oak Trees",
  closing: "Sincerely yours,",
  signatures: ((name: "Lord Albus Dimbleby"),),
  footer: (
    (footer-text: "www.dimbleby.org", footer-type: "url"),
    (footer-text: "https://secure.dimbleby.org", footer-type: "url"),
    (footer-text: "http://plain.dimbleby.org", footer-type: "url"),
    (footer-text: "httpbin.org", footer-type: "url"),
    (footer-text: "HTTPS://Upper.dimbleby.org", footer-type: "url"),
    (footer-text: "estate@dimbleby.org", footer-type: "email"),
    (footer-text: "dimbleby.org/?next=https://x.org", footer-type: "url"),
  ),
)

Body.

#context {
  let found = query(link)
  assert.eq(found.map(l => l.dest), (
    "https://www.dimbleby.org",
    "https://secure.dimbleby.org",
    "http://plain.dimbleby.org",
    "https://httpbin.org",
    "HTTPS://Upper.dimbleby.org",
    "mailto:estate@dimbleby.org",
    "https://dimbleby.org/?next=https://x.org",
  ))
  assert.eq(found.map(l => l.body.text), (
    "www.dimbleby.org",
    "https://secure.dimbleby.org",
    "http://plain.dimbleby.org",
    "httpbin.org",
    "HTTPS://Upper.dimbleby.org",
    "estate@dimbleby.org",
    "dimbleby.org/?next=https://x.org",
  ))
}
