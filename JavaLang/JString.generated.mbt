///|
/// The `String` class represents character strings.
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/lang/String;>;Ljava/lang/CharSequence;
/// Docs: <https://developer.android.com/reference/java/lang/String>
/// java: java.lang.String
pub struct JString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JString with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JString with fn from_jobject(obj) {
  JString(obj)
}

///|
pub impl @JniRuntime.JavaObject for JString with fn static_class_name() {
  Some(b"java/lang/String")
}

///|
pub impl Eq for JString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JString with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JString with Eq::{equal, not_equal}

///|
pub extend JString with Hash::{hash_combine, hash}

///|
pub extend JString with Show::{output, to_string}

///|
pub impl @debug.Debug for JString with fn to_repr(self) {
  @debug.Repr::opaque_("JString", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JString with @debug.Debug::{to_repr}

///|
pub(open) trait IsJString {
  fn as_j_string(Self) -> JString
}

///|
pub impl IsJString for JString with fn as_j_string(self) {
  self
}

///|
pub extend JString with IsJString::{as_j_string}

///|
pub fn JString::as_serializable(self : JString) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsCharSequence for JString with fn as_char_sequence(self) {
  CharSequence::from_jobject(self.0)
}

///|
pub extend JString with IsCharSequence::{as_char_sequence}

///|
pub impl IsComparable for JString with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend JString with IsComparable::{as_comparable}

///|
pub impl IsObject for JString with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend JString with IsObject::{as_object}

///|
let f_j_string__case_insensitive_order : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/String", b"CASE_INSENSITIVE_ORDER", b"Ljava/util/Comparator;", true,
)

///|
/// signature: Ljava/util/Comparator<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/lang/String#CASE_INSENSITIVE_ORDER>
pub fn JString::get_case_insensitive_order() -> @JniRuntime.JObject? {
  match f_j_string__case_insensitive_order.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_j_string__bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"getBytes", b"()[B", false,
)

///|
/// Encodes this `String` into a sequence of bytes using the platform's default charset, storing the result into a new byte array.
/// Docs: <https://developer.android.com/reference/java/lang/String#getBytes()>
pub fn JString::bytes(self : JString) -> @JniRuntime.JByteArray? {
  let value = m_j_string__bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_j_string__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"charAt", b"(I)C", false,
)

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#charAt(int)>
pub fn JString::char_at(self : JString, index : Int32) -> UInt16 {
  let value = m_j_string__char_at.invoke_char_i32(self.0, index)
  value
}

///|
let m_j_string__chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"chars", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/String#chars()>
pub fn JString::chars(self : JString) -> @JavaUtilStream.IntStream {
  let value = m_j_string__chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_j_string__code_point_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"codePointAt", b"(I)I", false,
)

///|
/// Returns the character (Unicode code point) at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#codePointAt(int)>
pub fn JString::code_point_at(self : JString, index : Int32) -> Int32 {
  let value = m_j_string__code_point_at.invoke_i32_i32(self.0, index)
  value
}

///|
let m_j_string__code_point_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"codePointBefore", b"(I)I", false,
)

///|
/// Returns the character (Unicode code point) before the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#codePointBefore(int)>
pub fn JString::code_point_before(self : JString, index : Int32) -> Int32 {
  let value = m_j_string__code_point_before.invoke_i32_i32(self.0, index)
  value
}

///|
let m_j_string__code_point_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"codePointCount", b"(II)I", false,
)

///|
/// Returns the number of Unicode code points in the specified text range of this `String`.
/// Docs: <https://developer.android.com/reference/java/lang/String#codePointCount(int,%20int)>
pub fn JString::code_point_count(
  self : JString,
  begin_index : Int32,
  end_index : Int32,
) -> Int32 {
  let value = m_j_string__code_point_count.invoke_i32_i32_i32(
    self.0,
    begin_index,
    end_index,
  )
  value
}

///|
let m_j_string__code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"codePoints", b"()Ljava/util/stream/IntStream;", false,
)

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/String#codePoints()>
pub fn JString::code_points(self : JString) -> @JavaUtilStream.IntStream {
  let value = m_j_string__code_points.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.IntStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.IntStream::from_jobject(obj)
  }
}

///|
let m_j_string__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"compareTo", b"(Ljava/lang/String;)I", false,
)

///|
/// Compares two strings lexicographically.
/// Docs: <https://developer.android.com/reference/java/lang/String#compareTo(java.lang.String)>
pub fn JString::compare_to(self : JString, another_string : String) -> Int32 {
  let args = m_j_string__compare_to.borrow_args(1)
  args.set_string(0, another_string)
  let value = m_j_string__compare_to.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__compare_to.release_args()
  value
}

///|
let m_j_string__compare_to_ignore_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"compareToIgnoreCase", b"(Ljava/lang/String;)I", false,
)

///|
/// Compares two strings lexicographically, ignoring case differences.
/// Docs: <https://developer.android.com/reference/java/lang/String#compareToIgnoreCase(java.lang.String)>
pub fn JString::compare_to_ignore_case(self : JString, str : String) -> Int32 {
  let args = m_j_string__compare_to_ignore_case.borrow_args(1)
  args.set_string(0, str)
  let value = m_j_string__compare_to_ignore_case.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__compare_to_ignore_case.release_args()
  value
}

///|
let m_j_string__concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"concat", b"(Ljava/lang/String;)Ljava/lang/String;", false,
)

///|
/// Concatenates the specified string to the end of this string.
/// Docs: <https://developer.android.com/reference/java/lang/String#concat(java.lang.String)>
pub fn JString::concat(self : JString, str : String) -> String {
  let args = m_j_string__concat.borrow_args(1)
  args.set_string(0, str)
  let value = m_j_string__concat.invoke_string(self.0, args)
  args.drop_locals()
  m_j_string__concat.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"contains", b"(Ljava/lang/CharSequence;)Z", false,
)

///|
/// Returns true if and only if this string contains the specified sequence of char values.
/// Docs: <https://developer.android.com/reference/java/lang/String#contains(java.lang.CharSequence)>
pub fn[T : ToCharSequence] JString::contains(self : JString, s : T) -> Bool {
  let value = m_j_string__contains.invoke_bool_obj(self.0, s.to_char_sequence())
  value
}

///|
let m_j_string__content_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"contentEquals", b"(Ljava/lang/CharSequence;)Z", false,
)

///|
/// Compares this string to the specified `CharSequence`.
/// Docs: <https://developer.android.com/reference/java/lang/String#contentEquals(java.lang.CharSequence)>
pub fn[T : ToCharSequence] JString::content_equals(
  self : JString,
  cs : T,
) -> Bool {
  let value = m_j_string__content_equals.invoke_bool_obj(
    self.0,
    cs.to_char_sequence(),
  )
  value
}

///|
let m_j_string__content_equals_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"contentEquals", b"(Ljava/lang/StringBuffer;)Z", false,
)

///|
/// Compares this string to the specified `StringBuffer`.
/// Docs: <https://developer.android.com/reference/java/lang/String#contentEquals(java.lang.StringBuffer)>
pub fn[T : IsStringBuffer] JString::content_equals_string_buffer(
  self : JString,
  sb : T,
) -> Bool {
  let value = m_j_string__content_equals_string_buffer.invoke_bool_obj(
    self.0,
    sb.as_string_buffer().as_jobject(),
  )
  value
}

///|
let m_j_string__copy_value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"copyValueOf", b"([C)Ljava/lang/String;", true,
)

///|
/// Equivalent to `#valueOf(char[])`.
/// Docs: <https://developer.android.com/reference/java/lang/String#copyValueOf(char[])>
pub fn JString::copy_value_of(data : @JniRuntime.JCharArray) -> String {
  let value = m_j_string__copy_value_of.invoke_static_string_obj(
    data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__copy_value_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"copyValueOf", b"([CII)Ljava/lang/String;", true,
)

///|
/// Equivalent to `#valueOf(char[], int, int)`.
/// Docs: <https://developer.android.com/reference/java/lang/String#copyValueOf(char[],%20int,%20int)>
pub fn JString::copy_value_of_int_int(
  data : @JniRuntime.JCharArray,
  offset : Int32,
  count : Int32,
) -> String {
  let args = m_j_string__copy_value_of_int_int.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let value = m_j_string__copy_value_of_int_int.invoke_static_string(args)
  m_j_string__copy_value_of_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__ends_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"endsWith", b"(Ljava/lang/String;)Z", false,
)

///|
/// Tests if this string ends with the specified suffix.
/// Docs: <https://developer.android.com/reference/java/lang/String#endsWith(java.lang.String)>
pub fn JString::ends_with(self : JString, suffix : String) -> Bool {
  let args = m_j_string__ends_with.borrow_args(1)
  args.set_string(0, suffix)
  let value = m_j_string__ends_with.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__ends_with.release_args()
  value
}

///|
let m_j_string__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this string to the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/String#equals(java.lang.Object)>
pub fn[T : IsObject] JString::equals(self : JString, an_object : T?) -> Bool {
  let held0 = match an_object {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_j_string__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_j_string__equals_ignore_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"equalsIgnoreCase", b"(Ljava/lang/String;)Z", false,
)

///|
/// Compares this `String` to another `String`, ignoring case considerations.
/// Docs: <https://developer.android.com/reference/java/lang/String#equalsIgnoreCase(java.lang.String)>
pub fn JString::equals_ignore_case(
  self : JString,
  another_string : String?,
) -> Bool {
  let args = m_j_string__equals_ignore_case.borrow_args(1)
  args.set_string_opt(0, another_string)
  let value = m_j_string__equals_ignore_case.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__equals_ignore_case.release_args()
  value
}

///|
let m_j_string__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"format", b"(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;",
  true,
)

///|
/// Returns a formatted string using the specified format string and arguments.
/// Docs: <https://developer.android.com/reference/java/lang/String#format(java.lang.String,%20java.lang.Object[])>
pub fn JString::format(
  format : String,
  args_ : @JniRuntime.JObjectArray[Object],
) -> String {
  let args = m_j_string__format.borrow_args(2)
  args.set_string(0, format)
  let held1 = args_.as_jobject()
  args.set_obj(1, held1)
  let value = m_j_string__format.invoke_static_string(args)
  args.drop_locals()
  m_j_string__format.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__format_locale_string_array_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"format", b"(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;",
  true,
)

///|
/// Returns a formatted string using the specified locale, format string, and arguments.
/// Docs: <https://developer.android.com/reference/java/lang/String#format(java.util.Locale,%20java.lang.String,%20java.lang.Object[])>
pub fn JString::format_locale_string_array_object(
  l : @JniRuntime.JObject,
  format : String,
  args_ : @JniRuntime.JObjectArray[Object],
) -> String {
  let args = m_j_string__format_locale_string_array_object.borrow_args(3)
  let held0 = l.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, format)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  let value = m_j_string__format_locale_string_array_object.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_j_string__format_locale_string_array_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__formatted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"formatted", b"([Ljava/lang/Object;)Ljava/lang/String;",
  false,
)

///|
/// Formats using this string as the format string, and the supplied arguments.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#formatted(java.lang.Object[])>
pub fn JString::formatted(
  self : JString,
  args_ : @JniRuntime.JObjectArray[Object],
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_j_string__formatted.invoke_string_obj(
    self.0,
    args_.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::formatted_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_j_string__get_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"getBytes", b"(Ljava/lang/String;)[B", false,
)

///|
/// Encodes this `String` into a sequence of bytes using the named charset, storing the result into a new byte array.
/// Docs: <https://developer.android.com/reference/java/lang/String#getBytes(java.lang.String)>
pub fn JString::get_bytes(
  self : JString,
  charset_name : String,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  let args = m_j_string__get_bytes.borrow_args(1)
  args.set_string(0, charset_name)
  let value = m_j_string__get_bytes.invoke_obj(self.0, args)
  args.drop_locals()
  m_j_string__get_bytes.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_j_string__get_bytes_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"getBytes", b"(Ljava/nio/charset/Charset;)[B", false,
)

///|
/// Encodes this `String` into a sequence of bytes using the given `java.nio.charset.Charset charset`, storing the result into a new byte array.
/// Docs: <https://developer.android.com/reference/java/lang/String#getBytes(java.nio.charset.Charset)>
pub fn JString::get_bytes_charset(
  self : JString,
  charset : @JniRuntime.JObject,
) -> @JniRuntime.JByteArray? {
  let value = m_j_string__get_bytes_charset.invoke_obj_obj(
    self.0,
    charset.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_j_string__get_bytes_int_int_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"getBytes", b"(II[BI)V", false,
)

///|
/// Copies characters from this string into the destination byte array.
/// Docs: <https://developer.android.com/reference/java/lang/String#getBytes(int,%20int,%20byte[],%20int)>
pub fn JString::get_bytes_int_int_array_byte_int(
  self : JString,
  src_begin : Int32,
  src_end : Int32,
  dst : @JniRuntime.JByteArray,
  dst_begin : Int32,
) -> Unit {
  let args = m_j_string__get_bytes_int_int_array_byte_int.borrow_args(4)
  args.set_i32(0, src_begin)
  args.set_i32(1, src_end)
  let held2 = dst.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dst_begin)
  m_j_string__get_bytes_int_int_array_byte_int.invoke_void(self.0, args)
  m_j_string__get_bytes_int_int_array_byte_int.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_j_string__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"getChars", b"(II[CI)V", false,
)

///|
/// Copies characters from this string into the destination character array.
/// Docs: <https://developer.android.com/reference/java/lang/String#getChars(int,%20int,%20char[],%20int)>
pub fn JString::get_chars(
  self : JString,
  src_begin : Int32,
  src_end : Int32,
  dst : @JniRuntime.JCharArray,
  dst_begin : Int32,
) -> Unit {
  let args = m_j_string__get_chars.borrow_args(4)
  args.set_i32(0, src_begin)
  args.set_i32(1, src_end)
  let held2 = dst.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, dst_begin)
  m_j_string__get_chars.invoke_void(self.0, args)
  m_j_string__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_j_string__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this string.
/// Docs: <https://developer.android.com/reference/java/lang/String#hashCode()>
pub fn JString::hash_code(self : JString) -> Int32 {
  let value = m_j_string__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_j_string__indent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"indent", b"(I)Ljava/lang/String;", false,
)

///|
/// Adjusts the indentation of each line of this string based on the value of `n`, and normalizes line termination characters.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#indent(int)>
pub fn JString::indent(
  self : JString,
  n : Int32,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_j_string__indent.invoke_string_i32(self.0, n)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::indent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_j_string__index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"indexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Returns the index within this string of the first occurrence of the specified substring.
/// Docs: <https://developer.android.com/reference/java/lang/String#indexOf(java.lang.String)>
pub fn JString::index_of(self : JString, str : String) -> Int32 {
  let args = m_j_string__index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_j_string__index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__index_of.release_args()
  value
}

///|
let m_j_string__index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"indexOf", b"(I)I", false,
)

///|
/// Returns the index within this string of the first occurrence of the specified character.
/// Docs: <https://developer.android.com/reference/java/lang/String#indexOf(int)>
pub fn JString::index_of_int(self : JString, ch : Int32) -> Int32 {
  let value = m_j_string__index_of_int.invoke_i32_i32(self.0, ch)
  value
}

///|
let m_j_string__index_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"indexOf", b"(II)I", false,
)

///|
/// Returns the index within this string of the first occurrence of the specified character, starting the search at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#indexOf(int,%20int)>
pub fn JString::index_of_int_int(
  self : JString,
  ch : Int32,
  from_index : Int32,
) -> Int32 {
  let value = m_j_string__index_of_int_int.invoke_i32_i32_i32(
    self.0,
    ch,
    from_index,
  )
  value
}

///|
let m_j_string__index_of_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"indexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Returns the index within this string of the first occurrence of the specified substring, starting at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#indexOf(java.lang.String,%20int)>
pub fn JString::index_of_int_int_int(
  self : JString,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_j_string__index_of_int_int_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_j_string__index_of_int_int_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__index_of_int_int_int.release_args()
  value
}

///|
let m_j_string__intern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"intern", b"()Ljava/lang/String;", false,
)

///|
/// Returns a canonical representation for the string object.
/// Docs: <https://developer.android.com/reference/java/lang/String#intern()>
pub fn JString::intern(self : JString) -> String {
  let value = m_j_string__intern.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__is_blank : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"isBlank", b"()Z", false,
)

///|
/// Returns `true` if the string is empty or contains only `Character#isWhitespace(int) white space` codepoints, otherwise `false`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#isBlank()>
pub fn JString::is_blank(self : JString) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__is_blank.invoke_bool_0(self.0)
  value
}

///|
pub fn JString::is_blank_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"isEmpty", b"()Z", false,
)

///|
/// Returns `true` if, and only if, `#length()` is `0`.
/// Docs: <https://developer.android.com/reference/java/lang/String#isEmpty()>
pub fn JString::is_empty(self : JString) -> Bool {
  let value = m_j_string__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_j_string__join : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"join", b"(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;",
  true,
)

///|
/// Returns a new `String` composed of copies of the `CharSequence elements` joined together with a copy of the specified `delimiter`.
/// signature: (Ljava/lang/CharSequence;Ljava/lang/Iterable<+Ljava/lang/CharSequence;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/java/lang/String#join(java.lang.CharSequence,%20java.lang.Iterable)>
pub fn[T0 : ToCharSequence, T1 : IsIterable] JString::join(
  delimiter : T0,
  elements : T1,
) -> String {
  let args = m_j_string__join.borrow_args(2)
  let held0 = delimiter.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = elements.as_iterable().as_jobject()
  args.set_obj(1, held1)
  let value = m_j_string__join.invoke_static_string(args)
  m_j_string__join.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__join_array_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"join", b"(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;",
  true,
)

///|
/// Returns a new String composed of copies of the `CharSequence elements` joined together with a copy of the specified `delimiter`.
/// Docs: <https://developer.android.com/reference/java/lang/String#join(java.lang.CharSequence,%20java.lang.CharSequence[])>
pub fn[T : ToCharSequence] JString::join_array_char_sequence(
  delimiter : T,
  elements : @JniRuntime.JObjectArray[CharSequence]?,
) -> String {
  let args = m_j_string__join_array_char_sequence.borrow_args(2)
  let held0 = delimiter.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = match elements {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_j_string__join_array_char_sequence.invoke_static_string(args)
  m_j_string__join_array_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__last_index_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"lastIndexOf", b"(Ljava/lang/String;)I", false,
)

///|
/// Returns the index within this string of the last occurrence of the specified substring.
/// Docs: <https://developer.android.com/reference/java/lang/String#lastIndexOf(java.lang.String)>
pub fn JString::last_index_of(self : JString, str : String) -> Int32 {
  let args = m_j_string__last_index_of.borrow_args(1)
  args.set_string(0, str)
  let value = m_j_string__last_index_of.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__last_index_of.release_args()
  value
}

///|
let m_j_string__last_index_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"lastIndexOf", b"(I)I", false,
)

///|
/// Returns the index within this string of the last occurrence of the specified character.
/// Docs: <https://developer.android.com/reference/java/lang/String#lastIndexOf(int)>
pub fn JString::last_index_of_int(self : JString, ch : Int32) -> Int32 {
  let value = m_j_string__last_index_of_int.invoke_i32_i32(self.0, ch)
  value
}

///|
let m_j_string__last_index_of_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"lastIndexOf", b"(II)I", false,
)

///|
/// Returns the index within this string of the last occurrence of the specified character, searching backward starting at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#lastIndexOf(int,%20int)>
pub fn JString::last_index_of_int_int(
  self : JString,
  ch : Int32,
  from_index : Int32,
) -> Int32 {
  let value = m_j_string__last_index_of_int_int.invoke_i32_i32_i32(
    self.0,
    ch,
    from_index,
  )
  value
}

///|
let m_j_string__last_index_of_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"lastIndexOf", b"(Ljava/lang/String;I)I", false,
)

///|
/// Returns the index within this string of the last occurrence of the specified substring, searching backward starting at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/String#lastIndexOf(java.lang.String,%20int)>
pub fn JString::last_index_of_int_int_int(
  self : JString,
  str : String,
  from_index : Int32,
) -> Int32 {
  let args = m_j_string__last_index_of_int_int_int.borrow_args(2)
  args.set_string(0, str)
  args.set_i32(1, from_index)
  let value = m_j_string__last_index_of_int_int_int.invoke_i32(self.0, args)
  args.drop_locals()
  m_j_string__last_index_of_int_int_int.release_args()
  value
}

///|
let m_j_string__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"length", b"()I", false,
)

///|
/// Returns the length of this string.
/// Docs: <https://developer.android.com/reference/java/lang/String#length()>
pub fn JString::length(self : JString) -> Int32 {
  let value = m_j_string__length.invoke_i32_0(self.0)
  value
}

///|
let m_j_string__lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"lines", b"()Ljava/util/stream/Stream;", false,
)

///|
/// Returns a stream of lines extracted from this string, separated by line terminators.
/// signature: ()Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#lines()>
pub fn JString::lines(
  self : JString,
) -> @JavaUtilStream.Stream[JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__lines.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilStream.Stream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtilStream.Stream::from_jobject(obj)
  }
}

///|
pub fn JString::lines_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"matches", b"(Ljava/lang/String;)Z", false,
)

///|
/// Tells whether or not this string matches the given <a href="../util/regex/Pattern.html#sum">regular expression.
/// Docs: <https://developer.android.com/reference/java/lang/String#matches(java.lang.String)>
pub fn JString::matches(self : JString, regex : String) -> Bool {
  let args = m_j_string__matches.borrow_args(1)
  args.set_string(0, regex)
  let value = m_j_string__matches.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__matches.release_args()
  value
}

///|
let m_j_string__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"()V", false,
)

///|
/// Initializes a newly created `String` object so that it represents an empty character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/String#String()>
pub fn JString::new() -> JString {
  let made = m_j_string__new.invoke_new_0()
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([B)V", false,
)

///|
/// Constructs a new `String` by decoding the specified array of bytes using the platform's default charset.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[])>
pub fn JString::new_array_byte(bytes : @JniRuntime.JByteArray) -> JString {
  let made = m_j_string__new_array_byte.invoke_new_obj(bytes.as_jobject())
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BLjava/nio/charset/Charset;)V", false,
)

///|
/// Constructs a new `String` by decoding the specified array of bytes using the specified `java.nio.charset.Charset charset`.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20java.nio.charset.Charset)>
pub fn JString::new_array_byte_charset(
  bytes : @JniRuntime.JByteArray,
  charset : @JniRuntime.JObject,
) -> JString {
  let args = m_j_string__new_array_byte_charset.borrow_args(2)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  let held1 = charset.as_jobject()
  args.set_obj(1, held1)
  let made = m_j_string__new_array_byte_charset.invoke_new(args)
  m_j_string__new_array_byte_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BI)V", false,
)

///|
/// Allocates a new `String` containing characters constructed from an array of 8-bit integer values.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20int)>
pub fn JString::new_array_byte_int(
  ascii : @JniRuntime.JByteArray,
  hibyte : Int32,
) -> JString {
  let args = m_j_string__new_array_byte_int.borrow_args(2)
  let held0 = ascii.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, hibyte)
  let made = m_j_string__new_array_byte_int.invoke_new(args)
  m_j_string__new_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BII)V", false,
)

///|
/// Constructs a new `String` by decoding the specified subarray of bytes using the platform's default charset.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20int,%20int)>
pub fn JString::new_array_byte_int_int(
  bytes : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> JString {
  let args = m_j_string__new_array_byte_int_int.borrow_args(3)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let made = m_j_string__new_array_byte_int_int.invoke_new(args)
  m_j_string__new_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_int_int_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BIILjava/nio/charset/Charset;)V", false,
)

///|
/// Constructs a new `String` by decoding the specified subarray of bytes using the specified `java.nio.charset.Charset charset`.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20int,%20int,%20java.nio.charset.Charset)>
pub fn JString::new_array_byte_int_int_charset(
  bytes : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  charset : @JniRuntime.JObject,
) -> JString {
  let args = m_j_string__new_array_byte_int_int_charset.borrow_args(4)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let held3 = charset.as_jobject()
  args.set_obj(3, held3)
  let made = m_j_string__new_array_byte_int_int_charset.invoke_new(args)
  m_j_string__new_array_byte_int_int_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BIII)V", false,
)

///|
/// Allocates a new `String` constructed from a subarray of an array of 8-bit integer values.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20int,%20int,%20int)>
pub fn JString::new_array_byte_int_int_int(
  ascii : @JniRuntime.JByteArray,
  hibyte : Int32,
  offset : Int32,
  count : Int32,
) -> JString {
  let args = m_j_string__new_array_byte_int_int_int.borrow_args(4)
  let held0 = ascii.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, hibyte)
  args.set_i32(2, offset)
  args.set_i32(3, count)
  let made = m_j_string__new_array_byte_int_int_int.invoke_new(args)
  m_j_string__new_array_byte_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_byte_int_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BIILjava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20int,%20int,%20java.lang.String)>
pub fn JString::new_array_byte_int_int_string(
  bytes : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  charset_name : String,
) -> JString raise @JniRuntime.JniError {
  let args = m_j_string__new_array_byte_int_int_string.borrow_args(4)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  args.set_string(3, charset_name)
  let made = m_j_string__new_array_byte_int_int_string.invoke_new(args)
  args.drop_locals()
  m_j_string__new_array_byte_int_int_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_j_string__new_array_byte_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([BLjava/lang/String;)V", false,
)

///|
/// Constructs a new `String` by decoding the specified array of bytes using the specified `java.nio.charset.Charset charset`.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(byte[],%20java.lang.String)>
pub fn JString::new_array_byte_string(
  bytes : @JniRuntime.JByteArray,
  charset_name : String,
) -> JString raise @JniRuntime.JniError {
  let args = m_j_string__new_array_byte_string.borrow_args(2)
  let held0 = bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_j_string__new_array_byte_string.invoke_new(args)
  args.drop_locals()
  m_j_string__new_array_byte_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_j_string__new_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([C)V", false,
)

///|
/// Allocates a new `String` so that it represents the sequence of characters currently contained in the character array argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(char[])>
pub fn JString::new_array_char(value : @JniRuntime.JCharArray) -> JString {
  let made = m_j_string__new_array_char.invoke_new_obj(value.as_jobject())
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([CII)V", false,
)

///|
/// Allocates a new `String` that contains characters from a subarray of the character array argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(char[],%20int,%20int)>
pub fn JString::new_array_char_int_int(
  value : @JniRuntime.JCharArray,
  offset : Int32,
  count : Int32,
) -> JString {
  let args = m_j_string__new_array_char_int_int.borrow_args(3)
  let held0 = value.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let made = m_j_string__new_array_char_int_int.invoke_new(args)
  m_j_string__new_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_array_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"([III)V", false,
)

///|
/// Allocates a new `String` that contains characters from a subarray of the Unicode code point array argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(int[],%20int,%20int)>
pub fn JString::new_array_int_int_int(
  code_points : @JniRuntime.JIntArray,
  offset : Int32,
  count : Int32,
) -> JString {
  let args = m_j_string__new_array_int_int_int.borrow_args(3)
  let held0 = code_points.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let made = m_j_string__new_array_int_int_int.invoke_new(args)
  m_j_string__new_array_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Initializes a newly created `String` object so that it represents the same sequence of characters as the argument; in other words, the newly created string is a copy of the argument
/// Docs: <https://developer.android.com/reference/java/lang/String#String(java.lang.String)>
pub fn JString::new_string(original : String) -> JString {
  let args = m_j_string__new_string.borrow_args(1)
  args.set_string(0, original)
  let made = m_j_string__new_string.invoke_new(args)
  args.drop_locals()
  m_j_string__new_string.release_args()
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"(Ljava/lang/StringBuffer;)V", false,
)

///|
/// Allocates a new string that contains the sequence of characters currently contained in the string buffer argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(java.lang.StringBuffer)>
pub fn[T : IsStringBuffer] JString::new_string_buffer(buffer : T) -> JString {
  let made = m_j_string__new_string_buffer.invoke_new_obj(
    buffer.as_string_buffer().as_jobject(),
  )
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__new_string_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"<init>", b"(Ljava/lang/StringBuilder;)V", false,
)

///|
/// Allocates a new string that contains the sequence of characters currently contained in the string builder argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#String(java.lang.StringBuilder)>
pub fn[T : IsStringBuilder] JString::new_string_builder(builder : T) -> JString {
  let made = m_j_string__new_string_builder.invoke_new_obj(
    builder.as_string_builder().as_jobject(),
  )
  match made {
    Some(obj) => JString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_string__offset_by_code_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"offsetByCodePoints", b"(II)I", false,
)

///|
/// Returns the index within this `String` that is offset from the given `index` by `codePointOffset` code points.
/// Docs: <https://developer.android.com/reference/java/lang/String#offsetByCodePoints(int,%20int)>
pub fn JString::offset_by_code_points(
  self : JString,
  index : Int32,
  code_point_offset : Int32,
) -> Int32 {
  let value = m_j_string__offset_by_code_points.invoke_i32_i32_i32(
    self.0,
    index,
    code_point_offset,
  )
  value
}

///|
let m_j_string__region_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"regionMatches", b"(ILjava/lang/String;II)Z", false,
)

///|
/// Tests if two string regions are equal.
/// Docs: <https://developer.android.com/reference/java/lang/String#regionMatches(int,%20java.lang.String,%20int,%20int)>
pub fn JString::region_matches(
  self : JString,
  toffset : Int32,
  other : String,
  ooffset : Int32,
  len : Int32,
) -> Bool {
  let args = m_j_string__region_matches.borrow_args(4)
  args.set_i32(0, toffset)
  args.set_string(1, other)
  args.set_i32(2, ooffset)
  args.set_i32(3, len)
  let value = m_j_string__region_matches.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__region_matches.release_args()
  value
}

///|
let m_j_string__region_matches_bool_int_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"regionMatches", b"(ZILjava/lang/String;II)Z", false,
)

///|
/// Tests if two string regions are equal.
/// Docs: <https://developer.android.com/reference/java/lang/String#regionMatches(boolean,%20int,%20java.lang.String,%20int,%20int)>
pub fn JString::region_matches_bool_int_string_int_int(
  self : JString,
  ignore_case : Bool,
  toffset : Int32,
  other : String,
  ooffset : Int32,
  len : Int32,
) -> Bool {
  let args = m_j_string__region_matches_bool_int_string_int_int.borrow_args(5)
  args.set_bool(0, ignore_case)
  args.set_i32(1, toffset)
  args.set_string(2, other)
  args.set_i32(3, ooffset)
  args.set_i32(4, len)
  let value = m_j_string__region_matches_bool_int_string_int_int.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_j_string__region_matches_bool_int_string_int_int.release_args()
  value
}

///|
let m_j_string__repeat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"repeat", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is the concatenation of this string repeated `count` times.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#repeat(int)>
pub fn JString::repeat(
  self : JString,
  count : Int32,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__repeat.invoke_string_i32(self.0, count)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::repeat_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"replace", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;",
  false,
)

///|
/// Replaces each substring of this string that matches the literal target sequence with the specified literal replacement sequence.
/// Docs: <https://developer.android.com/reference/java/lang/String#replace(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : ToCharSequence, T1 : ToCharSequence] JString::replace(
  self : JString,
  target : T0,
  replacement : T1,
) -> String {
  let value = m_j_string__replace.invoke_string_obj_obj(
    self.0,
    target.to_char_sequence(),
    replacement.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"replaceAll", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Replaces each substring of this string that matches the given <a href="../util/regex/Pattern.html#sum">regular expression with the given replacement.
/// Docs: <https://developer.android.com/reference/java/lang/String#replaceAll(java.lang.String,%20java.lang.String)>
pub fn JString::replace_all(
  self : JString,
  regex : String,
  replacement : String,
) -> String {
  let args = m_j_string__replace_all.borrow_args(2)
  args.set_string(0, regex)
  args.set_string(1, replacement)
  let value = m_j_string__replace_all.invoke_string(self.0, args)
  args.drop_locals()
  m_j_string__replace_all.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__replace_char_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"replace", b"(CC)Ljava/lang/String;", false,
)

///|
/// Returns a string resulting from replacing all occurrences of `oldChar` in this string with `newChar`.
/// Docs: <https://developer.android.com/reference/java/lang/String#replace(char,%20char)>
pub fn JString::replace_char_char(
  self : JString,
  old_char : UInt16,
  new_char : UInt16,
) -> String {
  let args = m_j_string__replace_char_char.borrow_args(2)
  args.set_u16(0, old_char)
  args.set_u16(1, new_char)
  let value = m_j_string__replace_char_char.invoke_string(self.0, args)
  m_j_string__replace_char_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__replace_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"replaceFirst", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Replaces the first substring of this string that matches the given <a href="../util/regex/Pattern.html#sum">regular expression with the given replacement.
/// Docs: <https://developer.android.com/reference/java/lang/String#replaceFirst(java.lang.String,%20java.lang.String)>
pub fn JString::replace_first(
  self : JString,
  regex : String,
  replacement : String,
) -> String {
  let args = m_j_string__replace_first.borrow_args(2)
  args.set_string(0, regex)
  args.set_string(1, replacement)
  let value = m_j_string__replace_first.invoke_string(self.0, args)
  args.drop_locals()
  m_j_string__replace_first.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"split", b"(Ljava/lang/String;)[Ljava/lang/String;", false,
)

///|
/// Splits this string around matches of the given <a href="../util/regex/Pattern.html#sum">regular expression.
/// Docs: <https://developer.android.com/reference/java/lang/String#split(java.lang.String)>
pub fn JString::split(
  self : JString,
  regex : String,
) -> @JniRuntime.JObjectArray[JString] {
  let args = m_j_string__split.borrow_args(1)
  args.set_string(0, regex)
  let value = m_j_string__split.invoke_obj(self.0, args)
  args.drop_locals()
  m_j_string__split.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_j_string__split_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"split", b"(Ljava/lang/String;I)[Ljava/lang/String;", false,
)

///|
/// Splits this string around matches of the given regular expression.
/// Docs: <https://developer.android.com/reference/java/lang/String#split(java.lang.String,%20int)>
pub fn JString::split_int(
  self : JString,
  regex : String,
  limit : Int32,
) -> @JniRuntime.JObjectArray[JString] {
  let args = m_j_string__split_int.borrow_args(2)
  args.set_string(0, regex)
  args.set_i32(1, limit)
  let value = m_j_string__split_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_j_string__split_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_j_string__starts_with : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"startsWith", b"(Ljava/lang/String;)Z", false,
)

///|
/// Tests if this string starts with the specified prefix.
/// Docs: <https://developer.android.com/reference/java/lang/String#startsWith(java.lang.String)>
pub fn JString::starts_with(self : JString, prefix : String) -> Bool {
  let args = m_j_string__starts_with.borrow_args(1)
  args.set_string(0, prefix)
  let value = m_j_string__starts_with.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__starts_with.release_args()
  value
}

///|
let m_j_string__starts_with_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"startsWith", b"(Ljava/lang/String;I)Z", false,
)

///|
/// Tests if the substring of this string beginning at the specified index starts with the specified prefix.
/// Docs: <https://developer.android.com/reference/java/lang/String#startsWith(java.lang.String,%20int)>
pub fn JString::starts_with_int(
  self : JString,
  prefix : String,
  toffset : Int32,
) -> Bool {
  let args = m_j_string__starts_with_int.borrow_args(2)
  args.set_string(0, prefix)
  args.set_i32(1, toffset)
  let value = m_j_string__starts_with_int.invoke_bool(self.0, args)
  args.drop_locals()
  m_j_string__starts_with_int.release_args()
  value
}

///|
let m_j_string__strip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"strip", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with all leading and trailing `Character#isWhitespace(int) white space` removed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#strip()>
pub fn JString::strip(self : JString) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__strip.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::strip_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__strip_indent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"stripIndent", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with incidental `Character#isWhitespace(int) white space` removed from the beginning and end of every line.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#stripIndent()>
pub fn JString::strip_indent(
  self : JString,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_j_string__strip_indent.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::strip_indent_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_j_string__strip_leading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"stripLeading", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with all leading `Character#isWhitespace(int) white space` removed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#stripLeading()>
pub fn JString::strip_leading(
  self : JString,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__strip_leading.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::strip_leading_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__strip_trailing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"stripTrailing", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with all trailing `Character#isWhitespace(int) white space` removed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#stripTrailing()>
pub fn JString::strip_trailing(
  self : JString,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_j_string__strip_trailing.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::strip_trailing_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_j_string__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"subSequence", b"(II)Ljava/lang/CharSequence;", false,
)

///|
/// Returns a character sequence that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/String#subSequence(int,%20int)>
pub fn JString::sub_sequence(
  self : JString,
  begin_index : Int32,
  end_index : Int32,
) -> CharSequence {
  let value = m_j_string__sub_sequence.invoke_obj_i32_i32(
    self.0,
    begin_index,
    end_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CharSequence::from_jobject(obj)
  }
}

///|
let m_j_string__substring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"substring", b"(I)Ljava/lang/String;", false,
)

///|
/// Returns a string that is a substring of this string.
/// Docs: <https://developer.android.com/reference/java/lang/String#substring(int)>
pub fn JString::substring(self : JString, begin_index : Int32) -> String {
  let value = m_j_string__substring.invoke_string_i32(self.0, begin_index)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__substring_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"substring", b"(II)Ljava/lang/String;", false,
)

///|
/// Returns a string that is a substring of this string.
/// Docs: <https://developer.android.com/reference/java/lang/String#substring(int,%20int)>
pub fn JString::substring_int(
  self : JString,
  begin_index : Int32,
  end_index : Int32,
) -> String {
  let value = m_j_string__substring_int.invoke_string_i32_i32(
    self.0,
    begin_index,
    end_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__to_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toCharArray", b"()[C", false,
)

///|
/// Converts this string to a new character array.
/// Docs: <https://developer.android.com/reference/java/lang/String#toCharArray()>
pub fn JString::to_char_array(self : JString) -> @JniRuntime.JCharArray? {
  let value = m_j_string__to_char_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_j_string__to_lower_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toLowerCase", b"()Ljava/lang/String;", false,
)

///|
/// Converts all of the characters in this `String` to lower case using the rules of the default locale.
/// Docs: <https://developer.android.com/reference/java/lang/String#toLowerCase()>
pub fn JString::to_lower_case(self : JString) -> String {
  let value = m_j_string__to_lower_case.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__to_lower_case_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toLowerCase", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Converts all of the characters in this `String` to lower case using the rules of the given `Locale`.
/// Docs: <https://developer.android.com/reference/java/lang/String#toLowerCase(java.util.Locale)>
pub fn JString::to_lower_case_locale(
  self : JString,
  locale : @JniRuntime.JObject,
) -> String {
  let value = m_j_string__to_lower_case_locale.invoke_string_obj(
    self.0,
    locale.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// This object (which is already a string!) is itself returned.
/// Docs: <https://developer.android.com/reference/java/lang/String#toString()>
pub fn JString::to_string_(self : JString) -> String {
  let value = m_j_string__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__to_upper_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toUpperCase", b"()Ljava/lang/String;", false,
)

///|
/// Converts all of the characters in this `String` to upper case using the rules of the default locale.
/// Docs: <https://developer.android.com/reference/java/lang/String#toUpperCase()>
pub fn JString::to_upper_case(self : JString) -> String {
  let value = m_j_string__to_upper_case.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__to_upper_case_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"toUpperCase", b"(Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Converts all of the characters in this `String` to upper case using the rules of the given `Locale`.
/// Docs: <https://developer.android.com/reference/java/lang/String#toUpperCase(java.util.Locale)>
pub fn JString::to_upper_case_locale(
  self : JString,
  locale : @JniRuntime.JObject,
) -> String {
  let value = m_j_string__to_upper_case_locale.invoke_string_obj(
    self.0,
    locale.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"transform", b"(Ljava/util/function/Function;)Ljava/lang/Object;",
  false,
)

///|
/// This method allows the application of a function to `this` string.
/// signature: <R:Ljava/lang/Object;>(Ljava/util/function/Function<-Ljava/lang/String;+TR;>;)TR;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#transform(java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] JString::transform(
  self : JString,
  f : T,
) -> Object? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_j_string__transform.invoke_obj_obj(
    self.0,
    f.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Object::from_jobject(obj))
  }
}

///|
pub fn JString::transform_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_j_string__translate_escapes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"translateEscapes", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with escape sequences translated as if in a string literal.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/String#translateEscapes()>
pub fn JString::translate_escapes(
  self : JString,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_j_string__translate_escapes.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn JString::translate_escapes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_j_string__trim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"trim", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string whose value is this string, with all leading and trailing space removed, where space is defined as any character whose codepoint is less than or equal to `'U+0020'`
/// Docs: <https://developer.android.com/reference/java/lang/String#trim()>
pub fn JString::trim(self : JString) -> String {
  let value = m_j_string__trim.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(Ljava/lang/Object;)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `Object` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(java.lang.Object)>
pub fn[T : IsObject] JString::value_of(obj : T?) -> String {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_j_string__value_of.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"([C)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `char` array argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(char[])>
pub fn JString::value_of_array_char(data : @JniRuntime.JCharArray) -> String {
  let value = m_j_string__value_of_array_char.invoke_static_string_obj(
    data.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"([CII)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of a specific subarray of the `char` array argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(char[],%20int,%20int)>
pub fn JString::value_of_array_char_int_int(
  data : @JniRuntime.JCharArray,
  offset : Int32,
  count : Int32,
) -> String {
  let args = m_j_string__value_of_array_char_int_int.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let value = m_j_string__value_of_array_char_int_int.invoke_static_string(args)
  m_j_string__value_of_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(Z)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `boolean` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(boolean)>
pub fn JString::value_of_bool(b : Bool) -> String {
  let args = m_j_string__value_of_bool.borrow_args(1)
  args.set_bool(0, b)
  let value = m_j_string__value_of_bool.invoke_static_string(args)
  m_j_string__value_of_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(C)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `char` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(char)>
pub fn JString::value_of_char(c : UInt16) -> String {
  let args = m_j_string__value_of_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_j_string__value_of_char.invoke_static_string(args)
  m_j_string__value_of_char.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(D)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `double` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(double)>
pub fn JString::value_of_double(d : Double) -> String {
  let args = m_j_string__value_of_double.borrow_args(1)
  args.set_f64(0, d)
  let value = m_j_string__value_of_double.invoke_static_string(args)
  m_j_string__value_of_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(F)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `float` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(float)>
pub fn JString::value_of_float(f : Float) -> String {
  let args = m_j_string__value_of_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_j_string__value_of_float.invoke_static_string(args)
  m_j_string__value_of_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `int` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(int)>
pub fn JString::value_of_int(i : Int32) -> String {
  let value = m_j_string__value_of_int.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_string__value_of_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/String", b"valueOf", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns the string representation of the `long` argument.
/// Docs: <https://developer.android.com/reference/java/lang/String#valueOf(long)>
pub fn JString::value_of_long(l : Int64) -> String {
  let args = m_j_string__value_of_long.borrow_args(1)
  args.set_i64(0, l)
  let value = m_j_string__value_of_long.invoke_static_string(args)
  m_j_string__value_of_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JString::cast(obj : T) -> JString? {
  @JniRuntime.cast(obj.as_jobject())
}
