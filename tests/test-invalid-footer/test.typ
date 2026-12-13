/// test-invalid-footer
///
/// Synopsis:
/// Test case that validates the letterloom function properly handles invalid
/// footer parameters by testing type validation and content validation
/// for the `footer` field and its nested structure.
///
/// Purpose:
/// Ensures that the validation system correctly identifies and reports errors
/// when footer parameters contain invalid data types, missing required fields,
/// or invalid content.
///
/// Test Scenarios:
/// - footer field is string instead of array of dictionaries
/// - footer dictionary missing required footer-text field
/// - footer-text field has invalid type (number instead of string/content)
/// - footer-type field has invalid value (not url, email, or string)
/// - url footer item has an unrecognised protocol (htps://, ftp://)
/// - footer-text with an unrecognised protocol is accepted when footer-type is
///   not url
///
/// Expected Behavior:
/// The function should panic with clear error messages indicating the specific
/// validation failure for each test case.
///
/// Expected Errors:
/// - "footer element 'invalid footer' must be a dictionary." - when footer element is not a dictionary
/// - "footer-text is missing." - when footer-text field is missing
/// - "footer-text '4' must be a string or content block." - when footer-text has wrong type
/// - "footer-type 'invalid footer type' must be one of url, email or string." - when footer-type has invalid value
/// - "footer-text '<url>' has an unrecognised protocol. Use http://, https://, or
///   leave the protocol out." - when a url footer item has any protocol other
///   than http or https
///
/// Validation:
/// Ensures that the footer validation system properly enforces the requirement
/// that footer data must be properly structured with valid content.
/// Tests both structure validation (missing fields) and type validation (wrong types, invalid values).
///
/// Note:
/// This test validates that the footer field, which is optional, must be properly
/// formatted when provided. It ensures type safety and content validation
/// for footer elements and their nested fields.
#import "/src/lib.typ": *

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: [
      The Dimbleby Estate \
      Cheswick Village \
      Middle Upton \
      Bristol BS16 1GU
    ],
    to-name: "Evergreen Tree Surgeons",
    to-address: [
      Midtown Lane \
      Cheswick Village \
      Stoke Gifford \
      Bristol BS16 1GU
    ],
    date: datetime.today().display("[day padding:zero] [month repr:long] [year repr:full]"),
    salutation: "Dear Mr Hawthorne",
    subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
    closing: "Sincerely yours,",
    signatures: (
      (
        name: "Lord Albus Dimbleby",
      ),
      (
        name: "Lady Abigail Dimbleby",
      ),
      (
        name: "Sir Austin Dimbleby",
      ),
    ),
    footer: "invalid footer",
  )),
  "panicked with: \"footer element 'invalid footer' must be a dictionary.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: [
      The Dimbleby Estate \
      Cheswick Village \
      Middle Upton \
      Bristol BS16 1GU
    ],
    to-name: "Evergreen Tree Surgeons",
    to-address: [
      Midtown Lane \
      Cheswick Village \
      Stoke Gifford \
      Bristol BS16 1GU
    ],
    date: datetime.today().display("[day padding:zero] [month repr:long] [year repr:full]"),
    salutation: "Dear Mr Hawthorne",
    subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
    closing: "Sincerely yours,",
    signatures: (
      (
        name: "Lord Albus Dimbleby",
      ),
      (
        name: "Lady Abigail Dimbleby",
      ),
      (
        name: "Sir Austin Dimbleby",
      ),
    ),
    footer: (
      (
        footer-type: "url",
      ),
    ),
  )),
  "panicked with: \"footer-text is missing.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: [
      The Dimbleby Estate \
      Cheswick Village \
      Middle Upton \
      Bristol BS16 1GU
    ],
    to-name: "Evergreen Tree Surgeons",
    to-address: [
      Midtown Lane \
      Cheswick Village \
      Stoke Gifford \
      Bristol BS16 1GU
    ],
    date: datetime.today().display("[day padding:zero] [month repr:long] [year repr:full]"),
    salutation: "Dear Mr Hawthorne",
    subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
    closing: "Sincerely yours,",
    signatures: (
      (
        name: "Lord Albus Dimbleby",
      ),
      (
        name: "Lady Abigail Dimbleby",
      ),
      (
        name: "Sir Austin Dimbleby",
      ),
    ),
    footer: (
      (
        footer-text: calc.ceil(3.14),
        footer-type: "string",
      ),
    ),
  )),
  "panicked with: \"footer-text '4' must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: [
      The Dimbleby Estate \
      Cheswick Village \
      Middle Upton \
      Bristol BS16 1GU
    ],
    to-name: "Evergreen Tree Surgeons",
    to-address: [
      Midtown Lane \
      Cheswick Village \
      Stoke Gifford \
      Bristol BS16 1GU
    ],
    date: datetime.today().display("[day padding:zero] [month repr:long] [year repr:full]"),
    salutation: "Dear Mr Hawthorne",
    subject: text(weight: "bold")[#smallcaps("Pruning of Heritage Oak Trees in the Dimbleby Estate")],
    closing: "Sincerely yours,",
    signatures: (
      (
        name: "Lord Albus Dimbleby",
      ),
      (
        name: "Lady Abigail Dimbleby",
      ),
      (
        name: "Sir Austin Dimbleby",
      ),
    ),
    footer: (
      (
        footer-text: "footer text",
        footer-type: "invalid footer type",
      ),
    ),
  )),
  "panicked with: \"footer-type 'invalid footer type' must be one of url, email or string.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
    footer: ((footer-text: "htps://dimbleby.org", footer-type: "url"),),
  )),
  "panicked with: \"footer-text 'htps://dimbleby.org' has an unrecognised protocol. Use http://, https://, or leave the protocol out.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
    footer: ((footer-text: "ftp://dimbleby.org", footer-type: "url"),),
  )),
  "panicked with: \"footer-text 'ftp://dimbleby.org' has an unrecognised protocol. Use http://, https://, or leave the protocol out.\"",
)

// A plain string footer is only text, so its content is not checked as a URL.
#assert.ne(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
    footer: ((footer-text: "ftp://dimbleby.org", footer-type: "string"),),
  )),
  "panicked with: \"footer-text 'ftp://dimbleby.org' has an unrecognised protocol. Use http://, https://, or leave the protocol out.\"",
)
