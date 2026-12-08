///|
/// The `Character` class wraps a value of the primitive type `char` in an object.
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/lang/Character;>;
/// Docs: <https://developer.android.com/reference/java/lang/Character>
/// java: java.lang.Character
pub struct Character(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Character with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Character with fn from_jobject(obj) {
  Character(obj)
}

///|
pub impl @JniRuntime.JavaObject for Character with fn static_class_name() {
  Some(b"java/lang/Character")
}

///|
pub impl Eq for Character with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Character with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Character with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Character with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Character with Eq::{equal, not_equal}

///|
pub extend Character with Hash::{hash_combine, hash}

///|
pub extend Character with Show::{output, to_string}

///|
pub impl @debug.Debug for Character with fn to_repr(self) {
  @debug.Repr::opaque_("Character", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Character with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacter {
  fn as_character(Self) -> Character
}

///|
pub impl IsCharacter for Character with fn as_character(self) {
  self
}

///|
pub extend Character with IsCharacter::{as_character}

///|
pub fn Character::as_serializable(self : Character) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Character with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Character with IsComparable::{as_comparable}

///|
pub impl IsObject for Character with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Character with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#BYTES>
pub const Character_BYTES : Int32 = 2

///|
let f_character__combining_spacing_mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"COMBINING_SPACING_MARK", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#COMBINING_SPACING_MARK>
pub fn Character::get_combining_spacing_mark() -> Byte {
  f_character__combining_spacing_mark.get_static_byte()
}

///|
let f_character__connector_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"CONNECTOR_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#CONNECTOR_PUNCTUATION>
pub fn Character::get_connector_punctuation() -> Byte {
  f_character__connector_punctuation.get_static_byte()
}

///|
let f_character__control : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"CONTROL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#CONTROL>
pub fn Character::get_control() -> Byte {
  f_character__control.get_static_byte()
}

///|
let f_character__currency_symbol : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"CURRENCY_SYMBOL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#CURRENCY_SYMBOL>
pub fn Character::get_currency_symbol() -> Byte {
  f_character__currency_symbol.get_static_byte()
}

///|
let f_character__dash_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DASH_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DASH_PUNCTUATION>
pub fn Character::get_dash_punctuation() -> Byte {
  f_character__dash_punctuation.get_static_byte()
}

///|
let f_character__decimal_digit_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DECIMAL_DIGIT_NUMBER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DECIMAL_DIGIT_NUMBER>
pub fn Character::get_decimal_digit_number() -> Byte {
  f_character__decimal_digit_number.get_static_byte()
}

///|
let f_character__directionality_arabic_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_ARABIC_NUMBER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_ARABIC_NUMBER>
pub fn Character::get_directionality_arabic_number() -> Byte {
  f_character__directionality_arabic_number.get_static_byte()
}

///|
let f_character__directionality_boundary_neutral : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_BOUNDARY_NEUTRAL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_BOUNDARY_NEUTRAL>
pub fn Character::get_directionality_boundary_neutral() -> Byte {
  f_character__directionality_boundary_neutral.get_static_byte()
}

///|
let f_character__directionality_common_number_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_COMMON_NUMBER_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_COMMON_NUMBER_SEPARATOR>
pub fn Character::get_directionality_common_number_separator() -> Byte {
  f_character__directionality_common_number_separator.get_static_byte()
}

///|
let f_character__directionality_european_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_EUROPEAN_NUMBER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_EUROPEAN_NUMBER>
pub fn Character::get_directionality_european_number() -> Byte {
  f_character__directionality_european_number.get_static_byte()
}

///|
let f_character__directionality_european_number_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_EUROPEAN_NUMBER_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_EUROPEAN_NUMBER_SEPARATOR>
pub fn Character::get_directionality_european_number_separator() -> Byte {
  f_character__directionality_european_number_separator.get_static_byte()
}

///|
let f_character__directionality_european_number_terminator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_EUROPEAN_NUMBER_TERMINATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_EUROPEAN_NUMBER_TERMINATOR>
pub fn Character::get_directionality_european_number_terminator() -> Byte {
  f_character__directionality_european_number_terminator.get_static_byte()
}

///|
let f_character__directionality_first_strong_isolate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_FIRST_STRONG_ISOLATE", b"B", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_FIRST_STRONG_ISOLATE>
pub fn Character::get_directionality_first_strong_isolate() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_character__directionality_first_strong_isolate.get_static_byte()
}

///|
pub fn Character::directionality_first_strong_isolate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character__directionality_left_to_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_LEFT_TO_RIGHT", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_LEFT_TO_RIGHT>
pub fn Character::get_directionality_left_to_right() -> Byte {
  f_character__directionality_left_to_right.get_static_byte()
}

///|
let f_character__directionality_left_to_right_embedding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_LEFT_TO_RIGHT_EMBEDDING", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_LEFT_TO_RIGHT_EMBEDDING>
pub fn Character::get_directionality_left_to_right_embedding() -> Byte {
  f_character__directionality_left_to_right_embedding.get_static_byte()
}

///|
let f_character__directionality_left_to_right_isolate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_LEFT_TO_RIGHT_ISOLATE", b"B", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_LEFT_TO_RIGHT_ISOLATE>
pub fn Character::get_directionality_left_to_right_isolate() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_character__directionality_left_to_right_isolate.get_static_byte()
}

///|
pub fn Character::directionality_left_to_right_isolate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character__directionality_left_to_right_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_LEFT_TO_RIGHT_OVERRIDE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_LEFT_TO_RIGHT_OVERRIDE>
pub fn Character::get_directionality_left_to_right_override() -> Byte {
  f_character__directionality_left_to_right_override.get_static_byte()
}

///|
let f_character__directionality_nonspacing_mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_NONSPACING_MARK", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_NONSPACING_MARK>
pub fn Character::get_directionality_nonspacing_mark() -> Byte {
  f_character__directionality_nonspacing_mark.get_static_byte()
}

///|
let f_character__directionality_other_neutrals : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_OTHER_NEUTRALS", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_OTHER_NEUTRALS>
pub fn Character::get_directionality_other_neutrals() -> Byte {
  f_character__directionality_other_neutrals.get_static_byte()
}

///|
let f_character__directionality_paragraph_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_PARAGRAPH_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_PARAGRAPH_SEPARATOR>
pub fn Character::get_directionality_paragraph_separator() -> Byte {
  f_character__directionality_paragraph_separator.get_static_byte()
}

///|
let f_character__directionality_pop_directional_format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_POP_DIRECTIONAL_FORMAT", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_POP_DIRECTIONAL_FORMAT>
pub fn Character::get_directionality_pop_directional_format() -> Byte {
  f_character__directionality_pop_directional_format.get_static_byte()
}

///|
let f_character__directionality_pop_directional_isolate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_POP_DIRECTIONAL_ISOLATE", b"B", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_POP_DIRECTIONAL_ISOLATE>
pub fn Character::get_directionality_pop_directional_isolate() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_character__directionality_pop_directional_isolate.get_static_byte()
}

///|
pub fn Character::directionality_pop_directional_isolate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character__directionality_right_to_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_RIGHT_TO_LEFT", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_RIGHT_TO_LEFT>
pub fn Character::get_directionality_right_to_left() -> Byte {
  f_character__directionality_right_to_left.get_static_byte()
}

///|
let f_character__directionality_right_to_left_arabic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_RIGHT_TO_LEFT_ARABIC>
pub fn Character::get_directionality_right_to_left_arabic() -> Byte {
  f_character__directionality_right_to_left_arabic.get_static_byte()
}

///|
let f_character__directionality_right_to_left_embedding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_RIGHT_TO_LEFT_EMBEDDING", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_RIGHT_TO_LEFT_EMBEDDING>
pub fn Character::get_directionality_right_to_left_embedding() -> Byte {
  f_character__directionality_right_to_left_embedding.get_static_byte()
}

///|
let f_character__directionality_right_to_left_isolate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_RIGHT_TO_LEFT_ISOLATE", b"B", true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_RIGHT_TO_LEFT_ISOLATE>
pub fn Character::get_directionality_right_to_left_isolate() -> Byte raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  f_character__directionality_right_to_left_isolate.get_static_byte()
}

///|
pub fn Character::directionality_right_to_left_isolate_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_character__directionality_right_to_left_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_RIGHT_TO_LEFT_OVERRIDE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_RIGHT_TO_LEFT_OVERRIDE>
pub fn Character::get_directionality_right_to_left_override() -> Byte {
  f_character__directionality_right_to_left_override.get_static_byte()
}

///|
let f_character__directionality_segment_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_SEGMENT_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_SEGMENT_SEPARATOR>
pub fn Character::get_directionality_segment_separator() -> Byte {
  f_character__directionality_segment_separator.get_static_byte()
}

///|
let f_character__directionality_undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_UNDEFINED", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_UNDEFINED>
pub fn Character::get_directionality_undefined() -> Byte {
  f_character__directionality_undefined.get_static_byte()
}

///|
let f_character__directionality_whitespace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"DIRECTIONALITY_WHITESPACE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#DIRECTIONALITY_WHITESPACE>
pub fn Character::get_directionality_whitespace() -> Byte {
  f_character__directionality_whitespace.get_static_byte()
}

///|
let f_character__enclosing_mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"ENCLOSING_MARK", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#ENCLOSING_MARK>
pub fn Character::get_enclosing_mark() -> Byte {
  f_character__enclosing_mark.get_static_byte()
}

///|
let f_character__end_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"END_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#END_PUNCTUATION>
pub fn Character::get_end_punctuation() -> Byte {
  f_character__end_punctuation.get_static_byte()
}

///|
let f_character__final_quote_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"FINAL_QUOTE_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#FINAL_QUOTE_PUNCTUATION>
pub fn Character::get_final_quote_punctuation() -> Byte {
  f_character__final_quote_punctuation.get_static_byte()
}

///|
let f_character__format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"FORMAT", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#FORMAT>
pub fn Character::get_format() -> Byte {
  f_character__format.get_static_byte()
}

///|
let f_character__initial_quote_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"INITIAL_QUOTE_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#INITIAL_QUOTE_PUNCTUATION>
pub fn Character::get_initial_quote_punctuation() -> Byte {
  f_character__initial_quote_punctuation.get_static_byte()
}

///|
let f_character__letter_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"LETTER_NUMBER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#LETTER_NUMBER>
pub fn Character::get_letter_number() -> Byte {
  f_character__letter_number.get_static_byte()
}

///|
let f_character__line_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"LINE_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#LINE_SEPARATOR>
pub fn Character::get_line_separator() -> Byte {
  f_character__line_separator.get_static_byte()
}

///|
let f_character__lowercase_letter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"LOWERCASE_LETTER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#LOWERCASE_LETTER>
pub fn Character::get_lowercase_letter() -> Byte {
  f_character__lowercase_letter.get_static_byte()
}

///|
let f_character__math_symbol : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MATH_SYMBOL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MATH_SYMBOL>
pub fn Character::get_math_symbol() -> Byte {
  f_character__math_symbol.get_static_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_CODE_POINT>
pub const Character_MAX_CODE_POINT : Int32 = 1114111

///|
let f_character__max_high_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MAX_HIGH_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_HIGH_SURROGATE>
pub fn Character::get_max_high_surrogate() -> UInt16 {
  f_character__max_high_surrogate.get_static_char()
}

///|
let f_character__max_low_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MAX_LOW_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_LOW_SURROGATE>
pub fn Character::get_max_low_surrogate() -> UInt16 {
  f_character__max_low_surrogate.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_RADIX>
pub const Character_MAX_RADIX : Int32 = 36

///|
let f_character__max_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MAX_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_SURROGATE>
pub fn Character::get_max_surrogate() -> UInt16 {
  f_character__max_surrogate.get_static_char()
}

///|
let f_character__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MAX_VALUE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MAX_VALUE>
pub fn Character::get_max_value() -> UInt16 {
  f_character__max_value.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_CODE_POINT>
pub const Character_MIN_CODE_POINT : Int32 = 0

///|
let f_character__min_high_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MIN_HIGH_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_HIGH_SURROGATE>
pub fn Character::get_min_high_surrogate() -> UInt16 {
  f_character__min_high_surrogate.get_static_char()
}

///|
let f_character__min_low_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MIN_LOW_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_LOW_SURROGATE>
pub fn Character::get_min_low_surrogate() -> UInt16 {
  f_character__min_low_surrogate.get_static_char()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_RADIX>
pub const Character_MIN_RADIX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_SUPPLEMENTARY_CODE_POINT>
pub const Character_MIN_SUPPLEMENTARY_CODE_POINT : Int32 = 65536

///|
let f_character__min_surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MIN_SURROGATE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_SURROGATE>
pub fn Character::get_min_surrogate() -> UInt16 {
  f_character__min_surrogate.get_static_char()
}

///|
let f_character__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MIN_VALUE", b"C", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MIN_VALUE>
pub fn Character::get_min_value() -> UInt16 {
  f_character__min_value.get_static_char()
}

///|
let f_character__modifier_letter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MODIFIER_LETTER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MODIFIER_LETTER>
pub fn Character::get_modifier_letter() -> Byte {
  f_character__modifier_letter.get_static_byte()
}

///|
let f_character__modifier_symbol : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"MODIFIER_SYMBOL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#MODIFIER_SYMBOL>
pub fn Character::get_modifier_symbol() -> Byte {
  f_character__modifier_symbol.get_static_byte()
}

///|
let f_character__non_spacing_mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"NON_SPACING_MARK", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#NON_SPACING_MARK>
pub fn Character::get_non_spacing_mark() -> Byte {
  f_character__non_spacing_mark.get_static_byte()
}

///|
let f_character__other_letter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"OTHER_LETTER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#OTHER_LETTER>
pub fn Character::get_other_letter() -> Byte {
  f_character__other_letter.get_static_byte()
}

///|
let f_character__other_number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"OTHER_NUMBER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#OTHER_NUMBER>
pub fn Character::get_other_number() -> Byte {
  f_character__other_number.get_static_byte()
}

///|
let f_character__other_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"OTHER_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#OTHER_PUNCTUATION>
pub fn Character::get_other_punctuation() -> Byte {
  f_character__other_punctuation.get_static_byte()
}

///|
let f_character__other_symbol : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"OTHER_SYMBOL", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#OTHER_SYMBOL>
pub fn Character::get_other_symbol() -> Byte {
  f_character__other_symbol.get_static_byte()
}

///|
let f_character__paragraph_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"PARAGRAPH_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#PARAGRAPH_SEPARATOR>
pub fn Character::get_paragraph_separator() -> Byte {
  f_character__paragraph_separator.get_static_byte()
}

///|
let f_character__private_use : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"PRIVATE_USE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#PRIVATE_USE>
pub fn Character::get_private_use() -> Byte {
  f_character__private_use.get_static_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#SIZE>
pub const Character_SIZE : Int32 = 16

///|
let f_character__space_separator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"SPACE_SEPARATOR", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#SPACE_SEPARATOR>
pub fn Character::get_space_separator() -> Byte {
  f_character__space_separator.get_static_byte()
}

///|
let f_character__start_punctuation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"START_PUNCTUATION", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#START_PUNCTUATION>
pub fn Character::get_start_punctuation() -> Byte {
  f_character__start_punctuation.get_static_byte()
}

///|
let f_character__surrogate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"SURROGATE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#SURROGATE>
pub fn Character::get_surrogate() -> Byte {
  f_character__surrogate.get_static_byte()
}

///|
let f_character__titlecase_letter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"TITLECASE_LETTER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#TITLECASE_LETTER>
pub fn Character::get_titlecase_letter() -> Byte {
  f_character__titlecase_letter.get_static_byte()
}

///|
let f_character__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Character;>;
/// Docs: <https://developer.android.com/reference/java/lang/Character#TYPE>
pub fn Character::get_type_field() -> Class[@JniRuntime.JObject]? {
  match f_character__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let f_character__unassigned : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"UNASSIGNED", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#UNASSIGNED>
pub fn Character::get_unassigned() -> Byte {
  f_character__unassigned.get_static_byte()
}

///|
let f_character__uppercase_letter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Character", b"UPPERCASE_LETTER", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Character#UPPERCASE_LETTER>
pub fn Character::get_uppercase_letter() -> Byte {
  f_character__uppercase_letter.get_static_byte()
}

///|
let m_character__char_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"charCount", b"(I)I", true,
)

///|
/// Determines the number of `char` values needed to represent the specified character (Unicode code point).
/// Docs: <https://developer.android.com/reference/java/lang/Character#charCount(int)>
pub fn Character::char_count(code_point : Int32) -> Int32 {
  let args = m_character__char_count.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__char_count.invoke_static_i32(args)
  m_character__char_count.release_args()
  value
}

///|
let m_character__char_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"charValue", b"()C", false,
)

///|
/// Returns the value of this `Character` object.
/// Docs: <https://developer.android.com/reference/java/lang/Character#charValue()>
pub fn Character::char_value(self : Character) -> UInt16 {
  let value = m_character__char_value.invoke_char_0(self.0)
  value
}

///|
let m_character__code_point_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointAt", b"(Ljava/lang/CharSequence;I)I", true,
)

///|
/// Returns the code point at the given index of the `CharSequence`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointAt(java.lang.CharSequence,%20int)>
pub fn[T : ToCharSequence] Character::code_point_at(
  seq : T,
  index : Int32,
) -> Int32 {
  let args = m_character__code_point_at.borrow_args(2)
  let held0 = seq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_character__code_point_at.invoke_static_i32(args)
  m_character__code_point_at.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_at_array_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointAt", b"([CI)I", true,
)

///|
/// Returns the code point at the given index of the `char` array.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointAt(char[],%20int)>
pub fn Character::code_point_at_array_char_int(
  a : @JniRuntime.JCharArray,
  index : Int32,
) -> Int32 {
  let args = m_character__code_point_at_array_char_int.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_character__code_point_at_array_char_int.invoke_static_i32(args)
  m_character__code_point_at_array_char_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_at_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointAt", b"([CII)I", true,
)

///|
/// Returns the code point at the given index of the `char` array, where only array elements with `index` less than `limit` can be used.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointAt(char[],%20int,%20int)>
pub fn Character::code_point_at_array_char_int_int(
  a : @JniRuntime.JCharArray,
  index : Int32,
  limit : Int32,
) -> Int32 {
  let args = m_character__code_point_at_array_char_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, limit)
  let value = m_character__code_point_at_array_char_int_int.invoke_static_i32(
    args,
  )
  m_character__code_point_at_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointBefore", b"(Ljava/lang/CharSequence;I)I", true,
)

///|
/// Returns the code point preceding the given index of the `CharSequence`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointBefore(java.lang.CharSequence,%20int)>
pub fn[T : ToCharSequence] Character::code_point_before(
  seq : T,
  index : Int32,
) -> Int32 {
  let args = m_character__code_point_before.borrow_args(2)
  let held0 = seq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_character__code_point_before.invoke_static_i32(args)
  m_character__code_point_before.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_before_array_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointBefore", b"([CI)I", true,
)

///|
/// Returns the code point preceding the given index of the `char` array.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointBefore(char[],%20int)>
pub fn Character::code_point_before_array_char_int(
  a : @JniRuntime.JCharArray,
  index : Int32,
) -> Int32 {
  let args = m_character__code_point_before_array_char_int.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_character__code_point_before_array_char_int.invoke_static_i32(
    args,
  )
  m_character__code_point_before_array_char_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_before_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointBefore", b"([CII)I", true,
)

///|
/// Returns the code point preceding the given index of the `char` array, where only array elements with `index` greater than or equal to `start` can be used.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointBefore(char[],%20int,%20int)>
pub fn Character::code_point_before_array_char_int_int(
  a : @JniRuntime.JCharArray,
  index : Int32,
  start : Int32,
) -> Int32 {
  let args = m_character__code_point_before_array_char_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, start)
  let value = m_character__code_point_before_array_char_int_int.invoke_static_i32(
    args,
  )
  m_character__code_point_before_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointCount", b"(Ljava/lang/CharSequence;II)I", true,
)

///|
/// Returns the number of Unicode code points in the text range of the specified char sequence.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointCount(java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] Character::code_point_count(
  seq : T,
  begin_index : Int32,
  end_index : Int32,
) -> Int32 {
  let args = m_character__code_point_count.borrow_args(3)
  let held0 = seq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, begin_index)
  args.set_i32(2, end_index)
  let value = m_character__code_point_count.invoke_static_i32(args)
  m_character__code_point_count.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_count_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointCount", b"([CII)I", true,
)

///|
/// Returns the number of Unicode code points in a subarray of the `char` array argument.
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointCount(char[],%20int,%20int)>
pub fn Character::code_point_count_array_char_int_int(
  a : @JniRuntime.JCharArray,
  offset : Int32,
  count : Int32,
) -> Int32 {
  let args = m_character__code_point_count_array_char_int_int.borrow_args(3)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let value = m_character__code_point_count_array_char_int_int.invoke_static_i32(
    args,
  )
  m_character__code_point_count_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__code_point_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"codePointOf", b"(Ljava/lang/String;)I", true,
)

///|
/// Returns the code point value of the Unicode character specified by the given Unicode character name.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#codePointOf(java.lang.String)>
pub fn Character::code_point_of(
  name : String,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_character__code_point_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_character__code_point_of.invoke_static_i32(args)
  args.drop_locals()
  m_character__code_point_of.release_args()
  value
}

///|
pub fn Character::code_point_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_character__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"compare", b"(CC)I", true,
)

///|
/// Compares two `char` values numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Character#compare(char,%20char)>
pub fn Character::compare(x : UInt16, y : UInt16) -> Int32 {
  let args = m_character__compare.borrow_args(2)
  args.set_u16(0, x)
  args.set_u16(1, y)
  let value = m_character__compare.invoke_static_i32(args)
  m_character__compare.release_args()
  value
}

///|
let m_character__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"compareTo", b"(Ljava/lang/Character;)I", false,
)

///|
/// Compares two `Character` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Character#compareTo(java.lang.Character)>
pub fn[T : IsCharacter] Character::compare_to(
  self : Character,
  another_character : T,
) -> Int32 {
  let value = m_character__compare_to.invoke_i32_obj(
    self.0,
    another_character.as_character().as_jobject(),
  )
  value
}

///|
let m_character__digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"digit", b"(CI)I", true,
)

///|
/// Returns the numeric value of the character `ch` in the specified radix.
/// Docs: <https://developer.android.com/reference/java/lang/Character#digit(char,%20int)>
pub fn Character::digit(ch : UInt16, radix : Int32) -> Int32 {
  let args = m_character__digit.borrow_args(2)
  args.set_u16(0, ch)
  args.set_i32(1, radix)
  let value = m_character__digit.invoke_static_i32(args)
  m_character__digit.release_args()
  value
}

///|
let m_character__digit_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"digit", b"(II)I", true,
)

///|
/// Returns the numeric value of the specified character (Unicode code point) in the specified radix.
/// Docs: <https://developer.android.com/reference/java/lang/Character#digit(int,%20int)>
pub fn Character::digit_int_int(code_point : Int32, radix : Int32) -> Int32 {
  let args = m_character__digit_int_int.borrow_args(2)
  args.set_i32(0, code_point)
  args.set_i32(1, radix)
  let value = m_character__digit_int_int.invoke_static_i32(args)
  m_character__digit_int_int.release_args()
  value
}

///|
let m_character__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object against the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Character#equals(java.lang.Object)>
pub fn[T : IsObject] Character::equals(self : Character, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_character__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_character__for_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"forDigit", b"(II)C", true,
)

///|
/// Determines the character representation for a specific digit in the specified radix.
/// Docs: <https://developer.android.com/reference/java/lang/Character#forDigit(int,%20int)>
pub fn Character::for_digit(digit : Int32, radix : Int32) -> UInt16 {
  let args = m_character__for_digit.borrow_args(2)
  args.set_i32(0, digit)
  args.set_i32(1, radix)
  let value = m_character__for_digit.invoke_static_char(args)
  m_character__for_digit.release_args()
  value
}

///|
let m_character__get_directionality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getDirectionality", b"(C)B", true,
)

///|
/// Returns the Unicode directionality property for the given character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getDirectionality(char)>
pub fn Character::get_directionality(ch : UInt16) -> Byte {
  let args = m_character__get_directionality.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__get_directionality.invoke_static_byte(args)
  m_character__get_directionality.release_args()
  value
}

///|
let m_character__get_directionality_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getDirectionality", b"(I)B", true,
)

///|
/// Returns the Unicode directionality property for the given character (Unicode code point).
/// Docs: <https://developer.android.com/reference/java/lang/Character#getDirectionality(int)>
pub fn Character::get_directionality_int(code_point : Int32) -> Byte {
  let args = m_character__get_directionality_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__get_directionality_int.invoke_static_byte(args)
  m_character__get_directionality_int.release_args()
  value
}

///|
let m_character__get_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getName", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns the Unicode name of the specified character `codePoint`, or null if the code point is `#UNASSIGNED unassigned`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getName(int)>
pub fn Character::get_name(code_point : Int32) -> String? {
  let value = m_character__get_name.invoke_static_string_i32(code_point)
  value
}

///|
let m_character__get_numeric_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getNumericValue", b"(C)I", true,
)

///|
/// Returns the `int` value that the specified Unicode character represents.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getNumericValue(char)>
pub fn Character::get_numeric_value(ch : UInt16) -> Int32 {
  let args = m_character__get_numeric_value.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__get_numeric_value.invoke_static_i32(args)
  m_character__get_numeric_value.release_args()
  value
}

///|
let m_character__get_numeric_value_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getNumericValue", b"(I)I", true,
)

///|
/// Returns the `int` value that the specified character (Unicode code point) represents.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getNumericValue(int)>
pub fn Character::get_numeric_value_int(code_point : Int32) -> Int32 {
  let args = m_character__get_numeric_value_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__get_numeric_value_int.invoke_static_i32(args)
  m_character__get_numeric_value_int.release_args()
  value
}

///|
let m_character__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getType", b"(C)I", true,
)

///|
/// Returns a value indicating a character's general category.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getType(char)>
pub fn Character::get_type(ch : UInt16) -> Int32 {
  let args = m_character__get_type.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__get_type.invoke_static_i32(args)
  m_character__get_type.release_args()
  value
}

///|
let m_character__get_type_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"getType", b"(I)I", true,
)

///|
/// Returns a value indicating a character's general category.
/// Docs: <https://developer.android.com/reference/java/lang/Character#getType(int)>
pub fn Character::get_type_int(code_point : Int32) -> Int32 {
  let args = m_character__get_type_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__get_type_int.invoke_static_i32(args)
  m_character__get_type_int.release_args()
  value
}

///|
let m_character__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Character`; equal to the result of invoking `charValue()`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#hashCode()>
pub fn Character::hash_code(self : Character) -> Int32 {
  let value = m_character__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_character__hash_code_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"hashCode", b"(C)I", true,
)

///|
/// Returns a hash code for a `char` value; compatible with `Character.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#hashCode(char)>
pub fn Character::hash_code_char(value : UInt16) -> Int32 {
  let args = m_character__hash_code_char.borrow_args(1)
  args.set_u16(0, value)
  let value = m_character__hash_code_char.invoke_static_i32(args)
  m_character__hash_code_char.release_args()
  value
}

///|
let m_character__high_surrogate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"highSurrogate", b"(I)C", true,
)

///|
/// Returns the leading surrogate (a high surrogate code unit) of the surrogate pair representing the specified supplementary character (Unicode code point) in the UTF-16 encoding.
/// Docs: <https://developer.android.com/reference/java/lang/Character#highSurrogate(int)>
pub fn Character::high_surrogate(code_point : Int32) -> UInt16 {
  let args = m_character__high_surrogate.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__high_surrogate.invoke_static_char(args)
  m_character__high_surrogate.release_args()
  value
}

///|
let m_character__is_alphabetic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isAlphabetic", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is alphabetic.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isAlphabetic(int)>
pub fn Character::is_alphabetic(code_point : Int32) -> Bool {
  let args = m_character__is_alphabetic.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_alphabetic.invoke_static_bool(args)
  m_character__is_alphabetic.release_args()
  value
}

///|
let m_character__is_bmp_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isBmpCodePoint", b"(I)Z", true,
)

///|
/// Determines whether the specified character (Unicode code point) is in the Basic Multilingual Plane (BMP).
/// Docs: <https://developer.android.com/reference/java/lang/Character#isBmpCodePoint(int)>
pub fn Character::is_bmp_code_point(code_point : Int32) -> Bool {
  let args = m_character__is_bmp_code_point.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_bmp_code_point.invoke_static_bool(args)
  m_character__is_bmp_code_point.release_args()
  value
}

///|
let m_character__is_defined : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isDefined", b"(C)Z", true,
)

///|
/// Determines if a character is defined in Unicode.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isDefined(char)>
pub fn Character::is_defined(ch : UInt16) -> Bool {
  let args = m_character__is_defined.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_defined.invoke_static_bool(args)
  m_character__is_defined.release_args()
  value
}

///|
let m_character__is_defined_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isDefined", b"(I)Z", true,
)

///|
/// Determines if a character (Unicode code point) is defined in Unicode.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isDefined(int)>
pub fn Character::is_defined_int(code_point : Int32) -> Bool {
  let args = m_character__is_defined_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_defined_int.invoke_static_bool(args)
  m_character__is_defined_int.release_args()
  value
}

///|
let m_character__is_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isDigit", b"(C)Z", true,
)

///|
/// Determines if the specified character is a digit.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isDigit(char)>
pub fn Character::is_digit(ch : UInt16) -> Bool {
  let args = m_character__is_digit.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_digit.invoke_static_bool(args)
  m_character__is_digit.release_args()
  value
}

///|
let m_character__is_digit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isDigit", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a digit.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isDigit(int)>
pub fn Character::is_digit_int(code_point : Int32) -> Bool {
  let args = m_character__is_digit_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_digit_int.invoke_static_bool(args)
  m_character__is_digit_int.release_args()
  value
}

///|
let m_character__is_high_surrogate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isHighSurrogate", b"(C)Z", true,
)

///|
/// Determines if the given `char` value is a Unicode high-surrogate code unit (also known as leading-surrogate code unit).
/// Docs: <https://developer.android.com/reference/java/lang/Character#isHighSurrogate(char)>
pub fn Character::is_high_surrogate(ch : UInt16) -> Bool {
  let args = m_character__is_high_surrogate.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_high_surrogate.invoke_static_bool(args)
  m_character__is_high_surrogate.release_args()
  value
}

///|
let m_character__is_identifier_ignorable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isIdentifierIgnorable", b"(C)Z", true,
)

///|
/// Determines if the specified character should be regarded as an ignorable character in a Java identifier or a Unicode identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isIdentifierIgnorable(char)>
pub fn Character::is_identifier_ignorable(ch : UInt16) -> Bool {
  let args = m_character__is_identifier_ignorable.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_identifier_ignorable.invoke_static_bool(args)
  m_character__is_identifier_ignorable.release_args()
  value
}

///|
let m_character__is_identifier_ignorable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isIdentifierIgnorable", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) should be regarded as an ignorable character in a Java identifier or a Unicode identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isIdentifierIgnorable(int)>
pub fn Character::is_identifier_ignorable_int(code_point : Int32) -> Bool {
  let args = m_character__is_identifier_ignorable_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_identifier_ignorable_int.invoke_static_bool(args)
  m_character__is_identifier_ignorable_int.release_args()
  value
}

///|
let m_character__is_ideographic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isIdeographic", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a CJKV (Chinese, Japanese, Korean and Vietnamese) ideograph, as defined by the Unicode Standard.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isIdeographic(int)>
pub fn Character::is_ideographic(code_point : Int32) -> Bool {
  let args = m_character__is_ideographic.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_ideographic.invoke_static_bool(args)
  m_character__is_ideographic.release_args()
  value
}

///|
let m_character__is_iso_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isISOControl", b"(C)Z", true,
)

///|
/// Determines if the specified character is an ISO control character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isISOControl(char)>
pub fn Character::is_iso_control(ch : UInt16) -> Bool {
  let args = m_character__is_iso_control.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_iso_control.invoke_static_bool(args)
  m_character__is_iso_control.release_args()
  value
}

///|
let m_character__is_iso_control_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isISOControl", b"(I)Z", true,
)

///|
/// Determines if the referenced character (Unicode code point) is an ISO control character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isISOControl(int)>
pub fn Character::is_iso_control_int(code_point : Int32) -> Bool {
  let args = m_character__is_iso_control_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_iso_control_int.invoke_static_bool(args)
  m_character__is_iso_control_int.release_args()
  value
}

///|
let m_character__is_java_identifier_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaIdentifierPart", b"(C)Z", true,
)

///|
/// Determines if the specified character may be part of a Java identifier as other than the first character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaIdentifierPart(char)>
pub fn Character::is_java_identifier_part(ch : UInt16) -> Bool {
  let args = m_character__is_java_identifier_part.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_java_identifier_part.invoke_static_bool(args)
  m_character__is_java_identifier_part.release_args()
  value
}

///|
let m_character__is_java_identifier_part_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaIdentifierPart", b"(I)Z", true,
)

///|
/// Determines if the character (Unicode code point) may be part of a Java identifier as other than the first character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaIdentifierPart(int)>
pub fn Character::is_java_identifier_part_int(code_point : Int32) -> Bool {
  let args = m_character__is_java_identifier_part_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_java_identifier_part_int.invoke_static_bool(args)
  m_character__is_java_identifier_part_int.release_args()
  value
}

///|
let m_character__is_java_identifier_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaIdentifierStart", b"(C)Z", true,
)

///|
/// Determines if the specified character is permissible as the first character in a Java identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaIdentifierStart(char)>
pub fn Character::is_java_identifier_start(ch : UInt16) -> Bool {
  let args = m_character__is_java_identifier_start.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_java_identifier_start.invoke_static_bool(args)
  m_character__is_java_identifier_start.release_args()
  value
}

///|
let m_character__is_java_identifier_start_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaIdentifierStart", b"(I)Z", true,
)

///|
/// Determines if the character (Unicode code point) is permissible as the first character in a Java identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaIdentifierStart(int)>
pub fn Character::is_java_identifier_start_int(code_point : Int32) -> Bool {
  let args = m_character__is_java_identifier_start_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_java_identifier_start_int.invoke_static_bool(args)
  m_character__is_java_identifier_start_int.release_args()
  value
}

///|
let m_character__is_java_letter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaLetter", b"(C)Z", true,
)

///|
/// Determines if the specified character is permissible as the first character in a Java identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaLetter(char)>
pub fn Character::is_java_letter(ch : UInt16) -> Bool {
  let args = m_character__is_java_letter.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_java_letter.invoke_static_bool(args)
  m_character__is_java_letter.release_args()
  value
}

///|
let m_character__is_java_letter_or_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isJavaLetterOrDigit", b"(C)Z", true,
)

///|
/// Determines if the specified character may be part of a Java identifier as other than the first character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isJavaLetterOrDigit(char)>
pub fn Character::is_java_letter_or_digit(ch : UInt16) -> Bool {
  let args = m_character__is_java_letter_or_digit.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_java_letter_or_digit.invoke_static_bool(args)
  m_character__is_java_letter_or_digit.release_args()
  value
}

///|
let m_character__is_letter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLetter", b"(C)Z", true,
)

///|
/// Determines if the specified character is a letter.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLetter(char)>
pub fn Character::is_letter(ch : UInt16) -> Bool {
  let args = m_character__is_letter.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_letter.invoke_static_bool(args)
  m_character__is_letter.release_args()
  value
}

///|
let m_character__is_letter_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLetter", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a letter.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLetter(int)>
pub fn Character::is_letter_int(code_point : Int32) -> Bool {
  let args = m_character__is_letter_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_letter_int.invoke_static_bool(args)
  m_character__is_letter_int.release_args()
  value
}

///|
let m_character__is_letter_or_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLetterOrDigit", b"(C)Z", true,
)

///|
/// Determines if the specified character is a letter or digit.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLetterOrDigit(char)>
pub fn Character::is_letter_or_digit(ch : UInt16) -> Bool {
  let args = m_character__is_letter_or_digit.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_letter_or_digit.invoke_static_bool(args)
  m_character__is_letter_or_digit.release_args()
  value
}

///|
let m_character__is_letter_or_digit_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLetterOrDigit", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a letter or digit.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLetterOrDigit(int)>
pub fn Character::is_letter_or_digit_int(code_point : Int32) -> Bool {
  let args = m_character__is_letter_or_digit_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_letter_or_digit_int.invoke_static_bool(args)
  m_character__is_letter_or_digit_int.release_args()
  value
}

///|
let m_character__is_low_surrogate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLowSurrogate", b"(C)Z", true,
)

///|
/// Determines if the given `char` value is a Unicode low-surrogate code unit (also known as trailing-surrogate code unit).
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLowSurrogate(char)>
pub fn Character::is_low_surrogate(ch : UInt16) -> Bool {
  let args = m_character__is_low_surrogate.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_low_surrogate.invoke_static_bool(args)
  m_character__is_low_surrogate.release_args()
  value
}

///|
let m_character__is_lower_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLowerCase", b"(C)Z", true,
)

///|
/// Determines if the specified character is a lowercase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLowerCase(char)>
pub fn Character::is_lower_case(ch : UInt16) -> Bool {
  let args = m_character__is_lower_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_lower_case.invoke_static_bool(args)
  m_character__is_lower_case.release_args()
  value
}

///|
let m_character__is_lower_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isLowerCase", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a lowercase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isLowerCase(int)>
pub fn Character::is_lower_case_int(code_point : Int32) -> Bool {
  let args = m_character__is_lower_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_lower_case_int.invoke_static_bool(args)
  m_character__is_lower_case_int.release_args()
  value
}

///|
let m_character__is_mirrored : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isMirrored", b"(C)Z", true,
)

///|
/// Determines whether the character is mirrored according to the Unicode specification.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isMirrored(char)>
pub fn Character::is_mirrored(ch : UInt16) -> Bool {
  let args = m_character__is_mirrored.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_mirrored.invoke_static_bool(args)
  m_character__is_mirrored.release_args()
  value
}

///|
let m_character__is_mirrored_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isMirrored", b"(I)Z", true,
)

///|
/// Determines whether the specified character (Unicode code point) is mirrored according to the Unicode specification.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isMirrored(int)>
pub fn Character::is_mirrored_int(code_point : Int32) -> Bool {
  let args = m_character__is_mirrored_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_mirrored_int.invoke_static_bool(args)
  m_character__is_mirrored_int.release_args()
  value
}

///|
let m_character__is_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSpace", b"(C)Z", true,
)

///|
/// Determines if the specified character is ISO-LATIN-1 white space.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSpace(char)>
pub fn Character::is_space(ch : UInt16) -> Bool {
  let args = m_character__is_space.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_space.invoke_static_bool(args)
  m_character__is_space.release_args()
  value
}

///|
let m_character__is_space_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSpaceChar", b"(C)Z", true,
)

///|
/// Determines if the specified character is a Unicode space character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSpaceChar(char)>
pub fn Character::is_space_char(ch : UInt16) -> Bool {
  let args = m_character__is_space_char.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_space_char.invoke_static_bool(args)
  m_character__is_space_char.release_args()
  value
}

///|
let m_character__is_space_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSpaceChar", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a Unicode space character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSpaceChar(int)>
pub fn Character::is_space_char_int(code_point : Int32) -> Bool {
  let args = m_character__is_space_char_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_space_char_int.invoke_static_bool(args)
  m_character__is_space_char_int.release_args()
  value
}

///|
let m_character__is_supplementary_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSupplementaryCodePoint", b"(I)Z", true,
)

///|
/// Determines whether the specified character (Unicode code point) is in the supplementary character range.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSupplementaryCodePoint(int)>
pub fn Character::is_supplementary_code_point(code_point : Int32) -> Bool {
  let args = m_character__is_supplementary_code_point.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_supplementary_code_point.invoke_static_bool(args)
  m_character__is_supplementary_code_point.release_args()
  value
}

///|
let m_character__is_surrogate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSurrogate", b"(C)Z", true,
)

///|
/// Determines if the given `char` value is a Unicode surrogate code unit.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSurrogate(char)>
pub fn Character::is_surrogate(ch : UInt16) -> Bool {
  let args = m_character__is_surrogate.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_surrogate.invoke_static_bool(args)
  m_character__is_surrogate.release_args()
  value
}

///|
let m_character__is_surrogate_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isSurrogatePair", b"(CC)Z", true,
)

///|
/// Determines whether the specified pair of `char` values is a valid Unicode surrogate pair.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isSurrogatePair(char,%20char)>
pub fn Character::is_surrogate_pair(high : UInt16, low : UInt16) -> Bool {
  let args = m_character__is_surrogate_pair.borrow_args(2)
  args.set_u16(0, high)
  args.set_u16(1, low)
  let value = m_character__is_surrogate_pair.invoke_static_bool(args)
  m_character__is_surrogate_pair.release_args()
  value
}

///|
let m_character__is_title_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isTitleCase", b"(C)Z", true,
)

///|
/// Determines if the specified character is a titlecase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isTitleCase(char)>
pub fn Character::is_title_case(ch : UInt16) -> Bool {
  let args = m_character__is_title_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_title_case.invoke_static_bool(args)
  m_character__is_title_case.release_args()
  value
}

///|
let m_character__is_title_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isTitleCase", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is a titlecase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isTitleCase(int)>
pub fn Character::is_title_case_int(code_point : Int32) -> Bool {
  let args = m_character__is_title_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_title_case_int.invoke_static_bool(args)
  m_character__is_title_case_int.release_args()
  value
}

///|
let m_character__is_unicode_identifier_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUnicodeIdentifierPart", b"(C)Z", true,
)

///|
/// Determines if the specified character may be part of a Unicode identifier as other than the first character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUnicodeIdentifierPart(char)>
pub fn Character::is_unicode_identifier_part(ch : UInt16) -> Bool {
  let args = m_character__is_unicode_identifier_part.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_unicode_identifier_part.invoke_static_bool(args)
  m_character__is_unicode_identifier_part.release_args()
  value
}

///|
let m_character__is_unicode_identifier_part_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUnicodeIdentifierPart", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) may be part of a Unicode identifier as other than the first character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUnicodeIdentifierPart(int)>
pub fn Character::is_unicode_identifier_part_int(code_point : Int32) -> Bool {
  let args = m_character__is_unicode_identifier_part_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_unicode_identifier_part_int.invoke_static_bool(
    args,
  )
  m_character__is_unicode_identifier_part_int.release_args()
  value
}

///|
let m_character__is_unicode_identifier_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUnicodeIdentifierStart", b"(C)Z", true,
)

///|
/// Determines if the specified character is permissible as the first character in a Unicode identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUnicodeIdentifierStart(char)>
pub fn Character::is_unicode_identifier_start(ch : UInt16) -> Bool {
  let args = m_character__is_unicode_identifier_start.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_unicode_identifier_start.invoke_static_bool(args)
  m_character__is_unicode_identifier_start.release_args()
  value
}

///|
let m_character__is_unicode_identifier_start_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUnicodeIdentifierStart", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is permissible as the first character in a Unicode identifier.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUnicodeIdentifierStart(int)>
pub fn Character::is_unicode_identifier_start_int(code_point : Int32) -> Bool {
  let args = m_character__is_unicode_identifier_start_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_unicode_identifier_start_int.invoke_static_bool(
    args,
  )
  m_character__is_unicode_identifier_start_int.release_args()
  value
}

///|
let m_character__is_upper_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUpperCase", b"(C)Z", true,
)

///|
/// Determines if the specified character is an uppercase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUpperCase(char)>
pub fn Character::is_upper_case(ch : UInt16) -> Bool {
  let args = m_character__is_upper_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_upper_case.invoke_static_bool(args)
  m_character__is_upper_case.release_args()
  value
}

///|
let m_character__is_upper_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isUpperCase", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is an uppercase character.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isUpperCase(int)>
pub fn Character::is_upper_case_int(code_point : Int32) -> Bool {
  let args = m_character__is_upper_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_upper_case_int.invoke_static_bool(args)
  m_character__is_upper_case_int.release_args()
  value
}

///|
let m_character__is_valid_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isValidCodePoint", b"(I)Z", true,
)

///|
/// Determines whether the specified code point is a valid Unicode code point value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isValidCodePoint(int)>
pub fn Character::is_valid_code_point(code_point : Int32) -> Bool {
  let args = m_character__is_valid_code_point.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_valid_code_point.invoke_static_bool(args)
  m_character__is_valid_code_point.release_args()
  value
}

///|
let m_character__is_whitespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isWhitespace", b"(C)Z", true,
)

///|
/// Determines if the specified character is white space according to Java.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isWhitespace(char)>
pub fn Character::is_whitespace(ch : UInt16) -> Bool {
  let args = m_character__is_whitespace.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__is_whitespace.invoke_static_bool(args)
  m_character__is_whitespace.release_args()
  value
}

///|
let m_character__is_whitespace_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"isWhitespace", b"(I)Z", true,
)

///|
/// Determines if the specified character (Unicode code point) is white space according to Java.
/// Docs: <https://developer.android.com/reference/java/lang/Character#isWhitespace(int)>
pub fn Character::is_whitespace_int(code_point : Int32) -> Bool {
  let args = m_character__is_whitespace_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__is_whitespace_int.invoke_static_bool(args)
  m_character__is_whitespace_int.release_args()
  value
}

///|
let m_character__low_surrogate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"lowSurrogate", b"(I)C", true,
)

///|
/// Returns the trailing surrogate (a low surrogate code unit) of the surrogate pair representing the specified supplementary character (Unicode code point) in the UTF-16 encoding.
/// Docs: <https://developer.android.com/reference/java/lang/Character#lowSurrogate(int)>
pub fn Character::low_surrogate(code_point : Int32) -> UInt16 {
  let args = m_character__low_surrogate.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__low_surrogate.invoke_static_char(args)
  m_character__low_surrogate.release_args()
  value
}

///|
let m_character__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"<init>", b"(C)V", false,
)

///|
/// Constructs a newly allocated `Character` object that represents the specified `char` value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#Character(char)>
pub fn Character::new(value : UInt16) -> Character {
  let args = m_character__new.borrow_args(1)
  args.set_u16(0, value)
  let made = m_character__new.invoke_new(args)
  m_character__new.release_args()
  match made {
    Some(obj) => Character::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Character::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_character__offset_by_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"offsetByCodePoints", b"(Ljava/lang/CharSequence;II)I",
  true,
)

///|
/// Returns the index within the given char sequence that is offset from the given `index` by `codePointOffset` code points.
/// Docs: <https://developer.android.com/reference/java/lang/Character#offsetByCodePoints(java.lang.CharSequence,%20int,%20int)>
pub fn[T : ToCharSequence] Character::offset_by_code_points(
  seq : T,
  index : Int32,
  code_point_offset : Int32,
) -> Int32 {
  let args = m_character__offset_by_code_points.borrow_args(3)
  let held0 = seq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  args.set_i32(2, code_point_offset)
  let value = m_character__offset_by_code_points.invoke_static_i32(args)
  m_character__offset_by_code_points.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__offset_by_code_points_array_char_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"offsetByCodePoints", b"([CIIII)I", true,
)

///|
/// Returns the index within the given `char` subarray that is offset from the given `index` by `codePointOffset` code points.
/// Docs: <https://developer.android.com/reference/java/lang/Character#offsetByCodePoints(char[],%20int,%20int,%20int,%20int)>
pub fn Character::offset_by_code_points_array_char_int_int_int_int(
  a : @JniRuntime.JCharArray,
  start : Int32,
  count : Int32,
  index : Int32,
  code_point_offset : Int32,
) -> Int32 {
  let args = m_character__offset_by_code_points_array_char_int_int_int_int.borrow_args(
    5,
  )
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, count)
  args.set_i32(3, index)
  args.set_i32(4, code_point_offset)
  let value = m_character__offset_by_code_points_array_char_int_int_int_int.invoke_static_i32(
    args,
  )
  m_character__offset_by_code_points_array_char_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_character__reverse_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"reverseBytes", b"(C)C", true,
)

///|
/// Returns the value obtained by reversing the order of the bytes in the specified `char` value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#reverseBytes(char)>
pub fn Character::reverse_bytes(ch : UInt16) -> UInt16 {
  let args = m_character__reverse_bytes.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__reverse_bytes.invoke_static_char(args)
  m_character__reverse_bytes.release_args()
  value
}

///|
let m_character__to_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toChars", b"(I)[C", true,
)

///|
/// Converts the specified character (Unicode code point) to its UTF-16 representation stored in a `char` array.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toChars(int)>
pub fn Character::to_chars(code_point : Int32) -> @JniRuntime.JCharArray? {
  let value = m_character__to_chars.invoke_static_obj_i32(code_point)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_character__to_chars_array_char_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toChars", b"(I[CI)I", true,
)

///|
/// Converts the specified character (Unicode code point) to its UTF-16 representation.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toChars(int,%20char[],%20int)>
pub fn Character::to_chars_array_char_int(
  code_point : Int32,
  dst : @JniRuntime.JCharArray,
  dst_index : Int32,
) -> Int32 {
  let args = m_character__to_chars_array_char_int.borrow_args(3)
  args.set_i32(0, code_point)
  let held1 = dst.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dst_index)
  let value = m_character__to_chars_array_char_int.invoke_static_i32(args)
  m_character__to_chars_array_char_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_character__to_code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toCodePoint", b"(CC)I", true,
)

///|
/// Converts the specified surrogate pair to its supplementary code point value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toCodePoint(char,%20char)>
pub fn Character::to_code_point(high : UInt16, low : UInt16) -> Int32 {
  let args = m_character__to_code_point.borrow_args(2)
  args.set_u16(0, high)
  args.set_u16(1, low)
  let value = m_character__to_code_point.invoke_static_i32(args)
  m_character__to_code_point.release_args()
  value
}

///|
let m_character__to_lower_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toLowerCase", b"(C)C", true,
)

///|
/// Converts the character argument to lowercase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toLowerCase(char)>
pub fn Character::to_lower_case(ch : UInt16) -> UInt16 {
  let args = m_character__to_lower_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__to_lower_case.invoke_static_char(args)
  m_character__to_lower_case.release_args()
  value
}

///|
let m_character__to_lower_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toLowerCase", b"(I)I", true,
)

///|
/// Converts the character (Unicode code point) argument to lowercase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toLowerCase(int)>
pub fn Character::to_lower_case_int(code_point : Int32) -> Int32 {
  let args = m_character__to_lower_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__to_lower_case_int.invoke_static_i32(args)
  m_character__to_lower_case_int.release_args()
  value
}

///|
let m_character__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `Character`'s value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toString()>
pub fn Character::to_string_(self : Character) -> String {
  let value = m_character__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_character__to_string_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toString", b"(C)Ljava/lang/String;", true,
)

///|
/// Returns a `String` object representing the specified `char`.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toString(char)>
pub fn Character::to_string_char(c : UInt16) -> String {
  let args = m_character__to_string_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_character__to_string_char.invoke_static_string(args)
  m_character__to_string_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_character__to_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a `String` object representing the specified character (Unicode code point).
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Character#toString(int)>
pub fn Character::to_string_int(
  code_point : Int32,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_character__to_string_int.invoke_static_string_i32(code_point)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Character::to_string_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_character__to_title_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toTitleCase", b"(C)C", true,
)

///|
/// Converts the character argument to titlecase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toTitleCase(char)>
pub fn Character::to_title_case(ch : UInt16) -> UInt16 {
  let args = m_character__to_title_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__to_title_case.invoke_static_char(args)
  m_character__to_title_case.release_args()
  value
}

///|
let m_character__to_title_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toTitleCase", b"(I)I", true,
)

///|
/// Converts the character (Unicode code point) argument to titlecase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toTitleCase(int)>
pub fn Character::to_title_case_int(code_point : Int32) -> Int32 {
  let args = m_character__to_title_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__to_title_case_int.invoke_static_i32(args)
  m_character__to_title_case_int.release_args()
  value
}

///|
let m_character__to_upper_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toUpperCase", b"(C)C", true,
)

///|
/// Converts the character argument to uppercase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toUpperCase(char)>
pub fn Character::to_upper_case(ch : UInt16) -> UInt16 {
  let args = m_character__to_upper_case.borrow_args(1)
  args.set_u16(0, ch)
  let value = m_character__to_upper_case.invoke_static_char(args)
  m_character__to_upper_case.release_args()
  value
}

///|
let m_character__to_upper_case_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"toUpperCase", b"(I)I", true,
)

///|
/// Converts the character (Unicode code point) argument to uppercase using case mapping information from the UnicodeData file.
/// Docs: <https://developer.android.com/reference/java/lang/Character#toUpperCase(int)>
pub fn Character::to_upper_case_int(code_point : Int32) -> Int32 {
  let args = m_character__to_upper_case_int.borrow_args(1)
  args.set_i32(0, code_point)
  let value = m_character__to_upper_case_int.invoke_static_i32(args)
  m_character__to_upper_case_int.release_args()
  value
}

///|
let m_character__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Character", b"valueOf", b"(C)Ljava/lang/Character;", true,
)

///|
/// Returns a `Character` instance representing the specified `char` value.
/// Docs: <https://developer.android.com/reference/java/lang/Character#valueOf(char)>
pub fn Character::value_of(c : UInt16) -> Character {
  let args = m_character__value_of.borrow_args(1)
  args.set_u16(0, c)
  let value = m_character__value_of.invoke_static_obj(args)
  m_character__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Character::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Character::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Character::cast(obj : T) -> Character? {
  @JniRuntime.cast(obj.as_jobject())
}
