///|
/// A functor used to sanitize a single query value.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ValueSanitizer>
/// java: android.net.UrlQuerySanitizer$ValueSanitizer
pub struct UrlQuerySanitizer_ValueSanitizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ValueSanitizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ValueSanitizer with fn from_jobject(
  obj,
) {
  UrlQuerySanitizer_ValueSanitizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ValueSanitizer with fn static_class_name() {
  Some(b"android/net/UrlQuerySanitizer$ValueSanitizer")
}

///|
pub impl Eq for UrlQuerySanitizer_ValueSanitizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UrlQuerySanitizer_ValueSanitizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UrlQuerySanitizer_ValueSanitizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with Eq::{equal, not_equal}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with Hash::{hash_combine, hash}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with Show::{output, to_string}

///|
pub impl @debug.Debug for UrlQuerySanitizer_ValueSanitizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UrlQuerySanitizer_ValueSanitizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsUrlQuerySanitizer_ValueSanitizer {
  fn as_url_query_sanitizer_value_sanitizer(Self) -> UrlQuerySanitizer_ValueSanitizer
}

///|
pub impl IsUrlQuerySanitizer_ValueSanitizer for UrlQuerySanitizer_ValueSanitizer with fn as_url_query_sanitizer_value_sanitizer(
  self,
) {
  self
}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with IsUrlQuerySanitizer_ValueSanitizer::{
  as_url_query_sanitizer_value_sanitizer,
}

///|
pub impl @JavaLang.IsObject for UrlQuerySanitizer_ValueSanitizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UrlQuerySanitizer_ValueSanitizer with @JavaLang.IsObject::{as_object}

///|
let m_url_query_sanitizer_value_sanitizer__sanitize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer$ValueSanitizer", b"sanitize", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Sanitize an unencoded value.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ValueSanitizer#sanitize(java.lang.String)>
pub fn UrlQuerySanitizer_ValueSanitizer::sanitize(
  self : UrlQuerySanitizer_ValueSanitizer,
  value : String,
) -> String? {
  let args = m_url_query_sanitizer_value_sanitizer__sanitize.borrow_args(1)
  args.set_string(0, value)
  let value = m_url_query_sanitizer_value_sanitizer__sanitize.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_url_query_sanitizer_value_sanitizer__sanitize.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UrlQuerySanitizer_ValueSanitizer::cast(
  obj : T,
) -> UrlQuerySanitizer_ValueSanitizer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.net.UrlQuerySanitizer$ValueSanitizer.sanitize`.
pub fn UrlQuerySanitizer_ValueSanitizer::implement(
  sanitize : (String?) -> String? raise?,
) -> UrlQuerySanitizer_ValueSanitizer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/net/UrlQuerySanitizer$ValueSanitizer"],
    (__sig, __args) => {
      if __sig == "sanitize(Ljava/lang/String;)Ljava/lang/String;" &&
        __args.length() >= 1 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        match sanitize(__a0) {
          None => None
          Some(__s) => @JniRuntime.jstring(__s)
        }
      } else {
        None
      }
    },
  )
  UrlQuerySanitizer_ValueSanitizer::from_jobject(__proxy)
}
