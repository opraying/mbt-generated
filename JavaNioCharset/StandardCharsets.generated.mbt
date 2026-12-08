///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets>
/// java: java.nio.charset.StandardCharsets
pub struct StandardCharsets(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StandardCharsets with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StandardCharsets with fn from_jobject(obj) {
  StandardCharsets(obj)
}

///|
pub impl @JniRuntime.JavaObject for StandardCharsets with fn static_class_name() {
  Some(b"java/nio/charset/StandardCharsets")
}

///|
pub impl Eq for StandardCharsets with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StandardCharsets with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StandardCharsets with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StandardCharsets with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StandardCharsets with Eq::{equal, not_equal}

///|
pub extend StandardCharsets with Hash::{hash_combine, hash}

///|
pub extend StandardCharsets with Show::{output, to_string}

///|
pub impl @debug.Debug for StandardCharsets with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StandardCharsets",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StandardCharsets with @debug.Debug::{to_repr}

///|
pub(open) trait IsStandardCharsets {
  fn as_standard_charsets(Self) -> StandardCharsets
}

///|
pub impl IsStandardCharsets for StandardCharsets with fn as_standard_charsets(
  self,
) {
  self
}

///|
pub extend StandardCharsets with IsStandardCharsets::{as_standard_charsets}

///|
pub impl @JavaLang.IsObject for StandardCharsets with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StandardCharsets with @JavaLang.IsObject::{as_object}

///|
let f_standard_charsets__iso_8859_1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"ISO_8859_1", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#ISO_8859_1>
pub fn StandardCharsets::get_iso_8859_1() -> Charset? {
  match f_standard_charsets__iso_8859_1.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let f_standard_charsets__us_ascii : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"US_ASCII", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#US_ASCII>
pub fn StandardCharsets::get_us_ascii() -> Charset? {
  match f_standard_charsets__us_ascii.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let f_standard_charsets__utf_16 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"UTF_16", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#UTF_16>
pub fn StandardCharsets::get_utf_16() -> Charset? {
  match f_standard_charsets__utf_16.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let f_standard_charsets__utf_16be : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"UTF_16BE", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#UTF_16BE>
pub fn StandardCharsets::get_utf_16be() -> Charset? {
  match f_standard_charsets__utf_16be.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let f_standard_charsets__utf_16le : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"UTF_16LE", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#UTF_16LE>
pub fn StandardCharsets::get_utf_16le() -> Charset? {
  match f_standard_charsets__utf_16le.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
let f_standard_charsets__utf_8 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/nio/charset/StandardCharsets", b"UTF_8", b"Ljava/nio/charset/Charset;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/StandardCharsets#UTF_8>
pub fn StandardCharsets::get_utf_8() -> Charset? {
  match f_standard_charsets__utf_8.get_static_obj() {
    None => None
    Some(obj) => Some(Charset::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StandardCharsets::cast(
  obj : T,
) -> StandardCharsets? {
  @JniRuntime.cast(obj.as_jobject())
}
