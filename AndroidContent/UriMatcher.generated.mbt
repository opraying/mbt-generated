///|
/// Utility class to aid in matching URIs in content providers.
/// Docs: <https://developer.android.com/reference/android/content/UriMatcher>
/// java: android.content.UriMatcher
pub struct UriMatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UriMatcher with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UriMatcher with fn from_jobject(obj) {
  UriMatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for UriMatcher with fn static_class_name() {
  Some(b"android/content/UriMatcher")
}

///|
pub impl Eq for UriMatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UriMatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UriMatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UriMatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UriMatcher with Eq::{equal, not_equal}

///|
pub extend UriMatcher with Hash::{hash_combine, hash}

///|
pub extend UriMatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for UriMatcher with fn to_repr(self) {
  @debug.Repr::opaque_("UriMatcher", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UriMatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsUriMatcher {
  fn as_uri_matcher(Self) -> UriMatcher
}

///|
pub impl IsUriMatcher for UriMatcher with fn as_uri_matcher(self) {
  self
}

///|
pub extend UriMatcher with IsUriMatcher::{as_uri_matcher}

///|
pub impl @JavaLang.IsObject for UriMatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UriMatcher with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/UriMatcher#NO_MATCH>
pub const UriMatcher_NO_MATCH : Int32 = -1

///|
let m_uri_matcher__add_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriMatcher", b"addURI", b"(Ljava/lang/String;Ljava/lang/String;I)V",
  false,
)

///|
/// Add a URI to match, and the code to return when this URI is matched.
/// Docs: <https://developer.android.com/reference/android/content/UriMatcher#addURI(java.lang.String,%20java.lang.String,%20int)>
pub fn UriMatcher::add_uri(
  self : UriMatcher,
  authority : String,
  path : String,
  code : Int32,
) -> Unit {
  let args = m_uri_matcher__add_uri.borrow_args(3)
  args.set_string(0, authority)
  args.set_string(1, path)
  args.set_i32(2, code)
  m_uri_matcher__add_uri.invoke_void(self.0, args)
  args.drop_locals()
  m_uri_matcher__add_uri.release_args()
}

///|
let m_uri_matcher__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriMatcher", b"match", b"(Landroid/net/Uri;)I", false,
)

///|
/// Try to match against the path in a url.
/// Docs: <https://developer.android.com/reference/android/content/UriMatcher#match(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] UriMatcher::match_(
  self : UriMatcher,
  uri : T,
) -> Int32 {
  let value = m_uri_matcher__match_.invoke_i32_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  value
}

///|
let m_uri_matcher__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriMatcher", b"<init>", b"(I)V", false,
)

///|
/// Creates the root node of the URI tree.
/// Docs: <https://developer.android.com/reference/android/content/UriMatcher#UriMatcher(int)>
pub fn UriMatcher::new(code : Int32) -> UriMatcher {
  let made = m_uri_matcher__new.invoke_new_i32(code)
  match made {
    Some(obj) => UriMatcher::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UriMatcher::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UriMatcher::cast(obj : T) -> UriMatcher? {
  @JniRuntime.cast(obj.as_jobject())
}
