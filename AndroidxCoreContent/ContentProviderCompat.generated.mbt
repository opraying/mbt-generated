///|
/// Helper for accessing features in `android.content.ContentProvider` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentProviderCompat>
/// java: androidx.core.content.ContentProviderCompat
pub struct ContentProviderCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProviderCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderCompat with fn from_jobject(
  obj,
) {
  ContentProviderCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderCompat with fn static_class_name() {
  Some(b"androidx/core/content/ContentProviderCompat")
}

///|
pub impl Eq for ContentProviderCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProviderCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProviderCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProviderCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProviderCompat with Eq::{equal, not_equal}

///|
pub extend ContentProviderCompat with Hash::{hash_combine, hash}

///|
pub extend ContentProviderCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProviderCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProviderCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProviderCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProviderCompat {
  fn as_content_provider_compat(Self) -> ContentProviderCompat
}

///|
pub impl IsContentProviderCompat for ContentProviderCompat with fn as_content_provider_compat(
  self,
) {
  self
}

///|
pub extend ContentProviderCompat with IsContentProviderCompat::{
  as_content_provider_compat,
}

///|
pub impl @JavaLang.IsObject for ContentProviderCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProviderCompat with @JavaLang.IsObject::{as_object}

///|
let m_content_provider_compat__require_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/ContentProviderCompat", b"requireContext", b"(Landroid/content/ContentProvider;)Landroid/content/Context;",
  true,
)

///|
/// Returns NonNull context associated with given `android.content.ContentProvider`.
/// Docs: <https://developer.android.com/reference/androidx/core/content/ContentProviderCompat#requireContext(android.content.ContentProvider)>
pub fn[T : @AndroidContent.IsContentProvider] ContentProviderCompat::require_context(
  provider : T,
) -> @AndroidContent.Context {
  let value = m_content_provider_compat__require_context.invoke_static_obj_obj(
    provider.as_content_provider().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProviderCompat::cast(
  obj : T,
) -> ContentProviderCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
