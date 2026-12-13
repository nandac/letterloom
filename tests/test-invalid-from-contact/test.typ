/// test-invalid-from-contact
///
/// Synopsis:
/// Test case that validates the letterloom function properly handles invalid
/// sender contact parameters by testing type validation and content validation
/// for the `from-name`, `from-address`, `from-phone`, `from-fax`, `from-email` and
/// `from-web` fields, and their labels.
///
/// Purpose:
/// Ensures that the validation system correctly identifies and reports errors
/// when the sender's contact information contains invalid data types, empty values,
/// or missing required fields.
///
/// Test Scenarios:
/// - from-name field is missing (not provided)
/// - from-name field is empty string
/// - from-name field is empty content block
/// - from-name field has invalid type (number instead of string/content)
/// - from-name field has invalid type (none value)
/// - from-name field has invalid type (function result instead of string/content)
/// - from-address field is empty content block
/// - from-address field has invalid type (number instead of string/content)
/// - from-address field has invalid type (none value)
/// - from-address field has invalid type (function result instead of string/content)
/// - from-email field is empty string
/// - from-email field has invalid type (number instead of string/content)
/// - from-phone field is empty content block
/// - from-phone field has invalid type (number instead of string/content)
/// - from-fax field is empty content block
/// - from-fax field has invalid type (number instead of string/content)
/// - from-web field is empty string
/// - from-web field has invalid type (number instead of string/content)
/// - from-phone-label, from-fax-label, from-email-label and from-web-label
///   fields are empty strings
/// - from-phone-label, from-fax-label, from-email-label and from-web-label
///   fields have invalid type (number instead of string/content)
/// - from-phone, from-fax, from-email and from-web fields are whitespace-only
///   strings
/// - from-phone-label, from-fax-label, from-email-label and from-web-label
///   fields are whitespace-only strings
/// - from-phone, from-fax, from-email and from-web fields are symbols (symbols
///   are accepted for labels only)
/// - from-web field has an unrecognised protocol (htps://, ftp://)
///
/// Expected Behavior:
/// The function should panic with clear, descriptive error messages indicating
/// the specific validation failure for each test case.
///
/// Expected Errors:
/// - "from-name is missing." - when from-name field is not provided or is none
/// - "from-name is empty." - when from-name field is empty string or content block
/// - "from-name must be a string or content block." - when from-name field has wrong type
/// - "from-address is empty." - when from-address field is empty content block
/// - "from-address must be a string or content block." - when from-address field has wrong type
/// - "from-address is missing." - when from-address field is none
/// - "from-email is empty." - when from-email field is empty string
/// - "from-email must be a string or content block." - when from-email field has wrong type
/// - "from-phone is empty." - when from-phone field is empty content block
/// - "from-phone must be a string or content block." - when from-phone field has wrong type
/// - "from-fax is empty." and "from-web is empty." - when the field is empty
/// - "from-fax must be a string or content block." and "from-web must be a
///   string or content block." - when the field has wrong type
/// - "from-web '<url>' has an unrecognised protocol. Use http://, https://, or
///   leave the protocol out." - when from-web has any protocol other than
///   http or https
/// - "<label> is empty." and "<label> must be a string or content block." -
///   for each of from-phone-label, from-fax-label, from-email-label and
///   from-web-label
///
/// Validation:
/// Ensures that the contact validation system properly enforces the requirement
/// that sender information must include a valid, non-empty name field and a valid,
/// non-empty address content block. Tests both type validation and content validation.
///
/// Note:
/// This test validates that the from-name and from-address fields, which are required,
/// must be properly formatted and non-empty. It ensures type safety and content validation
/// for sender contact parameters.
#import "/src/lib.typ": *

#assert.eq(
  catch(() => letterloom(
    none,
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
  )),
  "panicked with: \"from-name is missing.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "",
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
  )),
  "panicked with: \"from-name is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: [],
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
  )),
  "panicked with: \"from-name is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: 3,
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
  )),
  "panicked with: \"from-name must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: none,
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
  )),
  "panicked with: \"from-name is missing.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: calc.ceil(1.2),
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
  )),
  "panicked with: \"from-name must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: [],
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
  )),
  "panicked with: \"from-address is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: 3,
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
  )),
  "panicked with: \"from-address must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: none,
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
  )),
  "panicked with: \"from-address is missing.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: calc.ceil(1.2),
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
  )),
  "panicked with: \"from-address must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone: [],
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax: [],
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone-label: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone-label: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone-label must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax-label: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax-label: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax-label must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email-label: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email-label: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email-label must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web-label: "",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web-label: 1,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web-label must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone-label: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-phone: sym.star.filled,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-phone must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax-label: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-fax: sym.star.filled,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-fax must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email-label: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-email: sym.star.filled,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-email must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web-label: "   ",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web-label is empty.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: sym.star.filled,
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web must be a string or content block.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: "htps://dimbleby.org",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web 'htps://dimbleby.org' has an unrecognised protocol. Use http://, https://, or leave the protocol out.\"",
)

#assert.eq(
  catch(() => letterloom(
    none,
    from-name: "The Dimbleby Family",
    from-address: "The Dimbleby Estate",
    from-web: "ftp://dimbleby.org",
    to-name: "Evergreen Tree Surgeons",
    to-address: "Midtown Lane",
    date: "01 January 1970",
    salutation: "Dear Mr Hawthorne",
    subject: "Pruning of Heritage Oak Trees",
    closing: "Sincerely yours,",
    signatures: ((name: "Lord Albus Dimbleby"),),
  )),
  "panicked with: \"from-web 'ftp://dimbleby.org' has an unrecognised protocol. Use http://, https://, or leave the protocol out.\"",
)
