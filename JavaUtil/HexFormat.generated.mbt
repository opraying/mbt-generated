///|
/// `HexFormat` converts between bytes and chars and hex-encoded strings which may include additional formatting markup such as prefixes, suffixes, and delimiters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat>
/// java: java.util.HexFormat
pub struct HexFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HexFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HexFormat with fn from_jobject(obj) {
  HexFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for HexFormat with fn static_class_name() {
  Some(b"java/util/HexFormat")
}

///|
pub impl Eq for HexFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HexFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HexFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HexFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HexFormat with Eq::{equal, not_equal}

///|
pub extend HexFormat with Hash::{hash_combine, hash}

///|
pub extend HexFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for HexFormat with fn to_repr(self) {
  @debug.Repr::opaque_("HexFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HexFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsHexFormat {
  fn as_hex_format(Self) -> HexFormat
}

///|
pub impl IsHexFormat for HexFormat with fn as_hex_format(self) {
  self
}

///|
pub extend HexFormat with IsHexFormat::{as_hex_format}

///|
pub impl @JavaLang.IsObject for HexFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HexFormat with @JavaLang.IsObject::{as_object}

///|
let m_hex_format__delimiter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"delimiter", b"()Ljava/lang/String;", false,
)

///|
/// Returns the delimiter between hexadecimal values in formatted hexadecimal strings.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#delimiter()>
pub fn HexFormat::delimiter(
  self : HexFormat,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__delimiter.invoke_string_0(self.0)
  value
}

///|
pub fn HexFormat::delimiter_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if the other object is a `HexFormat` with the same parameters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HexFormat::equals(
  self : HexFormat,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn HexFormat::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__format_hex : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"formatHex", b"([B)Ljava/lang/String;", false,
)

///|
/// Returns a hexadecimal string formatted from a byte array.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#formatHex(byte[])>
pub fn HexFormat::format_hex(
  self : HexFormat,
  bytes : @JniRuntime.JByteArray,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__format_hex.invoke_string_obj(
    self.0,
    bytes.as_jobject(),
  )
  value
}

///|
pub fn HexFormat::format_hex_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__format_hex_appendable_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"formatHex", b"(Ljava/lang/Appendable;[B)Ljava/lang/Appendable;",
  false,
)

///|
/// Appends formatted hexadecimal strings from a byte array to the `Appendable`.
/// signature: <A::Ljava/lang/Appendable;>(TA;[B)TA;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#formatHex(java.lang.Appendable,%20byte[])>
pub fn[A : @JniRuntime.JavaObject] HexFormat::format_hex_appendable_array_byte(
  self : HexFormat,
  out : A,
  bytes : @JniRuntime.JByteArray,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__format_hex_appendable_array_byte.invoke_obj_obj_obj(
    self.0,
    out.as_jobject(),
    bytes.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn HexFormat::format_hex_appendable_array_byte_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__format_hex_appendable_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"formatHex", b"(Ljava/lang/Appendable;[BII)Ljava/lang/Appendable;",
  false,
)

///|
/// Appends formatted hexadecimal strings from a byte array range to the `Appendable`.
/// signature: <A::Ljava/lang/Appendable;>(TA;[BII)TA;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#formatHex(java.lang.Appendable,%20byte[],%20int,%20int)>
pub fn[A : @JniRuntime.JavaObject] HexFormat::format_hex_appendable_array_byte_int_int(
  self : HexFormat,
  out : A,
  bytes : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__format_hex_appendable_array_byte_int_int.borrow_args(
    4,
  )
  let held0 = out.as_jobject()
  args.set_obj(0, held0)
  let held1 = bytes.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, from_index)
  args.set_i32(3, to_index)
  let value = m_hex_format__format_hex_appendable_array_byte_int_int.invoke_obj(
    self.0,
    args,
  )
  m_hex_format__format_hex_appendable_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn HexFormat::format_hex_appendable_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__format_hex_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"formatHex", b"([BII)Ljava/lang/String;", false,
)

///|
/// Returns a hexadecimal string formatted from a byte array range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#formatHex(byte[],%20int,%20int)>
pub fn HexFormat::format_hex_int_int(
  self : HexFormat,
  bytes : @JniRuntime.JByteArray,
  from_index : Int32,
  to_index : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__format_hex_int_int.borrow_args(3)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let value = m_hex_format__format_hex_int_int.invoke_string(self.0, args)
  m_hex_format__format_hex_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn HexFormat::format_hex_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__from_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"fromHexDigit", b"(I)I", true,
)

///|
/// Returns the value for the hexadecimal character or codepoint.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#fromHexDigit(int)>
pub fn HexFormat::from_hex_digit(
  ch : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__from_hex_digit.borrow_args(1)
  args.set_i32(0, ch)
  let value = m_hex_format__from_hex_digit.invoke_static_i32(args)
  m_hex_format__from_hex_digit.release_args()
  value
}

///|
pub fn HexFormat::from_hex_digit_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__from_hex_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"fromHexDigits", b"(Ljava/lang/CharSequence;)I", true,
)

///|
/// Returns the `int` value parsed from a string of up to eight hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#fromHexDigits(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::from_hex_digits(
  string : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__from_hex_digits.invoke_static_i32_obj(
    string.to_char_sequence(),
  )
  value
}

///|
pub fn HexFormat::from_hex_digits_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__from_hex_digits_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"fromHexDigits", b"(Ljava/lang/CharSequence;II)I", true,
)

///|
/// Returns the `int` value parsed from a string range of up to eight hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#fromHexDigits(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::from_hex_digits_int_int(
  string : T,
  from_index : Int32,
  to_index : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__from_hex_digits_int_int.borrow_args(3)
  let held0 = string.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let value = m_hex_format__from_hex_digits_int_int.invoke_static_i32(args)
  m_hex_format__from_hex_digits_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn HexFormat::from_hex_digits_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__from_hex_digits_to_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"fromHexDigitsToLong", b"(Ljava/lang/CharSequence;)J",
  true,
)

///|
/// Returns the long value parsed from a string of up to sixteen hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#fromHexDigitsToLong(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::from_hex_digits_to_long(
  string : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__from_hex_digits_to_long.borrow_args(1)
  let held0 = string.to_char_sequence()
  args.set_obj(0, held0)
  let value = m_hex_format__from_hex_digits_to_long.invoke_static_i64(args)
  m_hex_format__from_hex_digits_to_long.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn HexFormat::from_hex_digits_to_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__from_hex_digits_to_long_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"fromHexDigitsToLong", b"(Ljava/lang/CharSequence;II)J",
  true,
)

///|
/// Returns the long value parsed from a string range of up to sixteen hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#fromHexDigitsToLong(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::from_hex_digits_to_long_int_int(
  string : T,
  from_index : Int32,
  to_index : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__from_hex_digits_to_long_int_int.borrow_args(3)
  let held0 = string.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let value = m_hex_format__from_hex_digits_to_long_int_int.invoke_static_i64(
    args,
  )
  m_hex_format__from_hex_digits_to_long_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn HexFormat::from_hex_digits_to_long_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"hashCode", b"()I", false,
)

///|
/// Returns a hashcode for this `HexFormat`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#hashCode()>
pub fn HexFormat::hash_code(
  self : HexFormat,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn HexFormat::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__is_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"isHexDigit", b"(I)Z", true,
)

///|
/// Returns `true` if the character is a valid hexadecimal character or codepoint.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#isHexDigit(int)>
pub fn HexFormat::is_hex_digit(ch : Int32) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__is_hex_digit.borrow_args(1)
  args.set_i32(0, ch)
  let value = m_hex_format__is_hex_digit.invoke_static_bool(args)
  m_hex_format__is_hex_digit.release_args()
  value
}

///|
pub fn HexFormat::is_hex_digit_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__is_upper_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"isUpperCase", b"()Z", false,
)

///|
/// Returns `true` if the hexadecimal digits are uppercase, otherwise `false`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#isUpperCase()>
pub fn HexFormat::is_upper_case(
  self : HexFormat,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__is_upper_case.invoke_bool_0(self.0)
  value
}

///|
pub fn HexFormat::is_upper_case_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"of", b"()Ljava/util/HexFormat;", true,
)

///|
/// Returns a hexadecimal formatter with no delimiter and lowercase characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#of()>
pub fn HexFormat::of() -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__of.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__of_delimiter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"ofDelimiter", b"(Ljava/lang/String;)Ljava/util/HexFormat;",
  true,
)

///|
/// Returns a hexadecimal formatter with the delimiter and lowercase characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#ofDelimiter(java.lang.String)>
pub fn HexFormat::of_delimiter(
  delimiter : String,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__of_delimiter.borrow_args(1)
  args.set_string(0, delimiter)
  let value = m_hex_format__of_delimiter.invoke_static_obj(args)
  args.drop_locals()
  m_hex_format__of_delimiter.release_args()
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::of_delimiter_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__parse_hex : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"parseHex", b"(Ljava/lang/CharSequence;)[B", false,
)

///|
/// Returns a byte array containing hexadecimal values parsed from the string.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#parseHex(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::parse_hex(
  self : HexFormat,
  string : T,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__parse_hex.invoke_obj_obj(
    self.0,
    string.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn HexFormat::parse_hex_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__parse_hex_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"parseHex", b"([CII)[B", false,
)

///|
/// Returns a byte array containing hexadecimal values parsed from a range of the character array.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#parseHex(char[],%20int,%20int)>
pub fn HexFormat::parse_hex_array_char_int_int(
  self : HexFormat,
  chars : @JniRuntime.JCharArray,
  from_index : Int32,
  to_index : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__parse_hex_array_char_int_int.borrow_args(3)
  let held0 = chars.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let value = m_hex_format__parse_hex_array_char_int_int.invoke_obj(
    self.0,
    args,
  )
  m_hex_format__parse_hex_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn HexFormat::parse_hex_array_char_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__parse_hex_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"parseHex", b"(Ljava/lang/CharSequence;II)[B", false,
)

///|
/// Returns a byte array containing hexadecimal values parsed from a range of the string.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#parseHex(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] HexFormat::parse_hex_int_int(
  self : HexFormat,
  string : T,
  from_index : Int32,
  to_index : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__parse_hex_int_int.borrow_args(3)
  let held0 = string.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, from_index)
  args.set_i32(2, to_index)
  let value = m_hex_format__parse_hex_int_int.invoke_obj(self.0, args)
  m_hex_format__parse_hex_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn HexFormat::parse_hex_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"prefix", b"()Ljava/lang/String;", false,
)

///|
/// Returns the prefix used for each hexadecimal value in formatted hexadecimal strings.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#prefix()>
pub fn HexFormat::prefix(
  self : HexFormat,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__prefix.invoke_string_0(self.0)
  value
}

///|
pub fn HexFormat::prefix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"suffix", b"()Ljava/lang/String;", false,
)

///|
/// Returns the suffix used for each hexadecimal value in formatted hexadecimal strings.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#suffix()>
pub fn HexFormat::suffix(
  self : HexFormat,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__suffix.invoke_string_0(self.0)
  value
}

///|
pub fn HexFormat::suffix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(B)Ljava/lang/String;", false,
)

///|
/// Returns the two hexadecimal characters for the `byte` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(byte)>
pub fn HexFormat::to_hex_digits(
  self : HexFormat,
  value : Byte,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits.borrow_args(1)
  args.set_byte(0, value)
  let value = m_hex_format__to_hex_digits.invoke_string(self.0, args)
  m_hex_format__to_hex_digits.release_args()
  value
}

///|
pub fn HexFormat::to_hex_digits_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_appendable_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(Ljava/lang/Appendable;B)Ljava/lang/Appendable;",
  false,
)

///|
/// Appends two hexadecimal characters for the byte value to the `Appendable`.
/// signature: <A::Ljava/lang/Appendable;>(TA;B)TA;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(java.lang.Appendable,%20byte)>
pub fn[A : @JniRuntime.JavaObject] HexFormat::to_hex_digits_appendable_byte(
  self : HexFormat,
  out : A,
  value : Byte,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits_appendable_byte.borrow_args(2)
  let held0 = out.as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, value)
  let value = m_hex_format__to_hex_digits_appendable_byte.invoke_obj(
    self.0,
    args,
  )
  m_hex_format__to_hex_digits_appendable_byte.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn HexFormat::to_hex_digits_appendable_byte_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(C)Ljava/lang/String;", false,
)

///|
/// Returns the four hexadecimal characters for the `char` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(char)>
pub fn HexFormat::to_hex_digits_char(
  self : HexFormat,
  value : UInt16,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits_char.borrow_args(1)
  args.set_u16(0, value)
  let value = m_hex_format__to_hex_digits_char.invoke_string(self.0, args)
  m_hex_format__to_hex_digits_char.release_args()
  value
}

///|
pub fn HexFormat::to_hex_digits_char_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns the eight hexadecimal characters for the `int` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(int)>
pub fn HexFormat::to_hex_digits_int(
  self : HexFormat,
  value : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__to_hex_digits_int.invoke_string_i32(self.0, value)
  value
}

///|
pub fn HexFormat::to_hex_digits_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(J)Ljava/lang/String;", false,
)

///|
/// Returns the sixteen hexadecimal characters for the `long` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(long)>
pub fn HexFormat::to_hex_digits_long(
  self : HexFormat,
  value : Int64,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits_long.borrow_args(1)
  args.set_i64(0, value)
  let value = m_hex_format__to_hex_digits_long.invoke_string(self.0, args)
  m_hex_format__to_hex_digits_long.release_args()
  value
}

///|
pub fn HexFormat::to_hex_digits_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(JI)Ljava/lang/String;", false,
)

///|
/// Returns up to sixteen hexadecimal characters for the `long` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(long,%20int)>
pub fn HexFormat::to_hex_digits_long_int(
  self : HexFormat,
  value : Int64,
  digits : Int32,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits_long_int.borrow_args(2)
  args.set_i64(0, value)
  args.set_i32(1, digits)
  let value = m_hex_format__to_hex_digits_long_int.invoke_string(self.0, args)
  m_hex_format__to_hex_digits_long_int.release_args()
  value
}

///|
pub fn HexFormat::to_hex_digits_long_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_hex_digits_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHexDigits", b"(S)Ljava/lang/String;", false,
)

///|
/// Returns the four hexadecimal characters for the `short` value.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHexDigits(short)>
pub fn HexFormat::to_hex_digits_short(
  self : HexFormat,
  value : Int16,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__to_hex_digits_short.borrow_args(1)
  args.set_i16(0, value)
  let value = m_hex_format__to_hex_digits_short.invoke_string(self.0, args)
  m_hex_format__to_hex_digits_short.release_args()
  value
}

///|
pub fn HexFormat::to_hex_digits_short_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_high_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toHighHexDigit", b"(I)C", false,
)

///|
/// Returns the hexadecimal character for the high 4 bits of the value considering it to be a byte.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toHighHexDigit(int)>
pub fn HexFormat::to_high_hex_digit(
  self : HexFormat,
  value : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__to_high_hex_digit.invoke_char_i32(self.0, value)
  value
}

///|
pub fn HexFormat::to_high_hex_digit_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_low_hex_digit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toLowHexDigit", b"(I)C", false,
)

///|
/// Returns the hexadecimal character for the low 4 bits of the value considering it to be a byte.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toLowHexDigit(int)>
pub fn HexFormat::to_low_hex_digit(
  self : HexFormat,
  value : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__to_low_hex_digit.invoke_char_i32(self.0, value)
  value
}

///|
pub fn HexFormat::to_low_hex_digit_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a description of the formatter parameters for uppercase, delimiter, prefix, and suffix.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#toString()>
pub fn HexFormat::to_string_(
  self : HexFormat,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn HexFormat::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__with_delimiter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"withDelimiter", b"(Ljava/lang/String;)Ljava/util/HexFormat;",
  false,
)

///|
/// Returns a copy of this `HexFormat` with the delimiter.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#withDelimiter(java.lang.String)>
pub fn HexFormat::with_delimiter(
  self : HexFormat,
  delimiter : String,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__with_delimiter.borrow_args(1)
  args.set_string(0, delimiter)
  let value = m_hex_format__with_delimiter.invoke_obj(self.0, args)
  args.drop_locals()
  m_hex_format__with_delimiter.release_args()
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::with_delimiter_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__with_lower_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"withLowerCase", b"()Ljava/util/HexFormat;", false,
)

///|
/// Returns a copy of this `HexFormat` to use lowercase hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#withLowerCase()>
pub fn HexFormat::with_lower_case(
  self : HexFormat,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__with_lower_case.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::with_lower_case_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__with_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"withPrefix", b"(Ljava/lang/String;)Ljava/util/HexFormat;",
  false,
)

///|
/// Returns a copy of this `HexFormat` with the prefix.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#withPrefix(java.lang.String)>
pub fn HexFormat::with_prefix(
  self : HexFormat,
  prefix : String,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__with_prefix.borrow_args(1)
  args.set_string(0, prefix)
  let value = m_hex_format__with_prefix.invoke_obj(self.0, args)
  args.drop_locals()
  m_hex_format__with_prefix.release_args()
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::with_prefix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__with_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"withSuffix", b"(Ljava/lang/String;)Ljava/util/HexFormat;",
  false,
)

///|
/// Returns a copy of this `HexFormat` with the suffix.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#withSuffix(java.lang.String)>
pub fn HexFormat::with_suffix(
  self : HexFormat,
  suffix : String,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_hex_format__with_suffix.borrow_args(1)
  args.set_string(0, suffix)
  let value = m_hex_format__with_suffix.invoke_obj(self.0, args)
  args.drop_locals()
  m_hex_format__with_suffix.release_args()
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::with_suffix_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_hex_format__with_upper_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/HexFormat", b"withUpperCase", b"()Ljava/util/HexFormat;", false,
)

///|
/// Returns a copy of this `HexFormat` to use uppercase hexadecimal characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/HexFormat#withUpperCase()>
pub fn HexFormat::with_upper_case(
  self : HexFormat,
) -> HexFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_hex_format__with_upper_case.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(HexFormat::from_jobject(obj))
  }
}

///|
pub fn HexFormat::with_upper_case_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] HexFormat::cast(obj : T) -> HexFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
