///|
/// Helper for accessing `UriMatcher` to create Uri Predicate.
/// Docs: <https://developer.android.com/reference/androidx/core/content/UriMatcherCompat>
/// java: androidx.core.content.UriMatcherCompat
pub struct UriMatcherCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UriMatcherCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UriMatcherCompat with fn from_jobject(obj) {
  UriMatcherCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UriMatcherCompat with fn static_class_name() {
  Some(b"androidx/core/content/UriMatcherCompat")
}

///|
pub impl Eq for UriMatcherCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UriMatcherCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UriMatcherCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UriMatcherCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UriMatcherCompat with Eq::{equal, not_equal}

///|
pub extend UriMatcherCompat with Hash::{hash_combine, hash}

///|
pub extend UriMatcherCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for UriMatcherCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UriMatcherCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UriMatcherCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUriMatcherCompat {
  fn as_uri_matcher_compat(Self) -> UriMatcherCompat
}

///|
pub impl IsUriMatcherCompat for UriMatcherCompat with fn as_uri_matcher_compat(
  self,
) {
  self
}

///|
pub extend UriMatcherCompat with IsUriMatcherCompat::{as_uri_matcher_compat}

///|
pub impl @JavaLang.IsObject for UriMatcherCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UriMatcherCompat with @JavaLang.IsObject::{as_object}

///|
let m_uri_matcher_compat__as_predicate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/UriMatcherCompat", b"asPredicate", b"(Landroid/content/UriMatcher;)Landroidx/core/util/Predicate;",
  true,
)

///|
/// Creates a Uri predicate from a `UriMatcher`.
/// signature: (Landroid/content/UriMatcher;)Landroidx/core/util/Predicate<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/androidx/core/content/UriMatcherCompat#asPredicate(android.content.UriMatcher)>
pub fn[T : @AndroidContent.IsUriMatcher] UriMatcherCompat::as_predicate(
  matcher : T,
) -> @AndroidxCoreUtil.Predicate[@AndroidNet.Uri] {
  let value = m_uri_matcher_compat__as_predicate.invoke_static_obj_obj(
    matcher.as_uri_matcher().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreUtil.Predicate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreUtil.Predicate::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UriMatcherCompat::cast(
  obj : T,
) -> UriMatcherCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
