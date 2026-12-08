///|
/// Sanitize values based on which characters they contain.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer>
/// java: android.net.UrlQuerySanitizer$IllegalCharacterValueSanitizer
pub struct UrlQuerySanitizer_IllegalCharacterValueSanitizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn from_jobject(
  obj,
) {
  UrlQuerySanitizer_IllegalCharacterValueSanitizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn static_class_name() {
  Some(b"android/net/UrlQuerySanitizer$IllegalCharacterValueSanitizer")
}

///|
pub impl Eq for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with Eq::{
  equal,
  not_equal,
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with Hash::{
  hash_combine,
  hash,
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UrlQuerySanitizer_IllegalCharacterValueSanitizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsUrlQuerySanitizer_IllegalCharacterValueSanitizer {
  fn as_url_query_sanitizer_illegal_character_value_sanitizer(Self) -> UrlQuerySanitizer_IllegalCharacterValueSanitizer
}

///|
pub impl IsUrlQuerySanitizer_IllegalCharacterValueSanitizer for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn as_url_query_sanitizer_illegal_character_value_sanitizer(
  self,
) {
  self
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with IsUrlQuerySanitizer_IllegalCharacterValueSanitizer::{
  as_url_query_sanitizer_illegal_character_value_sanitizer,
}

///|
pub impl IsUrlQuerySanitizer_ValueSanitizer for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn as_url_query_sanitizer_value_sanitizer(
  self,
) {
  UrlQuerySanitizer_ValueSanitizer::from_jobject(self.0)
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with IsUrlQuerySanitizer_ValueSanitizer::{
  as_url_query_sanitizer_value_sanitizer,
}

///|
pub impl @JavaLang.IsObject for UrlQuerySanitizer_IllegalCharacterValueSanitizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UrlQuerySanitizer_IllegalCharacterValueSanitizer with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_BUT_NUL_AND_ANGLE_BRACKETS_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_BUT_NUL_AND_ANGLE_BRACKETS_LEGAL : Int32 = 1439

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_BUT_NUL_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_BUT_NUL_LEGAL : Int32 = 1535

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_BUT_WHITESPACE_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_BUT_WHITESPACE_LEGAL : Int32 = 1532

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_ILLEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_ILLEGAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_OK : Int32 = 2047

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#ALL_WHITESPACE_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_ALL_WHITESPACE_OK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#AMP_AND_SPACE_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_AMP_AND_SPACE_LEGAL : Int32 = 129

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#AMP_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_AMP_LEGAL : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#AMP_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_AMP_OK : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#DQUOTE_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_DQUOTE_OK : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#GT_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_GT_OK : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#LT_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_LT_OK : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#NON_7_BIT_ASCII_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_NON_7_BIT_ASCII_OK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#NUL_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_NUL_OK : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#OTHER_WHITESPACE_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_OTHER_WHITESPACE_OK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#PCT_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_PCT_OK : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#SCRIPT_URL_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_SCRIPT_URL_OK : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#SPACE_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_SPACE_LEGAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#SPACE_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_SPACE_OK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#SQUOTE_OK>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_SQUOTE_OK : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#URL_AND_SPACE_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_URL_AND_SPACE_LEGAL : Int32 = 405

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#URL_LEGAL>
pub const UrlQuerySanitizer_IllegalCharacterValueSanitizer_URL_LEGAL : Int32 = 404

///|
let m_url_query_sanitizer_illegal_character_value_sanitizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer$IllegalCharacterValueSanitizer", b"<init>", b"(I)V",
  false,
)

///|
/// Construct a sanitizer.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#IllegalCharacterValueSanitizer(int)>
pub fn UrlQuerySanitizer_IllegalCharacterValueSanitizer::new(
  flags : Int32,
) -> UrlQuerySanitizer_IllegalCharacterValueSanitizer {
  let made = m_url_query_sanitizer_illegal_character_value_sanitizer__new.invoke_new_i32(
    flags,
  )
  match made {
    Some(obj) =>
      UrlQuerySanitizer_IllegalCharacterValueSanitizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UrlQuerySanitizer_IllegalCharacterValueSanitizer::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_url_query_sanitizer_illegal_character_value_sanitizer__sanitize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer$IllegalCharacterValueSanitizer", b"sanitize", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Sanitize a value. If script URLs are not OK, they will be removed.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.IllegalCharacterValueSanitizer#sanitize(java.lang.String)>
pub fn UrlQuerySanitizer_IllegalCharacterValueSanitizer::sanitize(
  self : UrlQuerySanitizer_IllegalCharacterValueSanitizer,
  value : String,
) -> String? {
  let args = m_url_query_sanitizer_illegal_character_value_sanitizer__sanitize.borrow_args(
    1,
  )
  args.set_string(0, value)
  let value = m_url_query_sanitizer_illegal_character_value_sanitizer__sanitize.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_query_sanitizer_illegal_character_value_sanitizer__sanitize.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UrlQuerySanitizer_IllegalCharacterValueSanitizer::cast(
  obj : T,
) -> UrlQuerySanitizer_IllegalCharacterValueSanitizer? {
  @JniRuntime.cast(obj.as_jobject())
}
