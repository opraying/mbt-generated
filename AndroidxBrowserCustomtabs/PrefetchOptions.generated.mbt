///|
/// Composes optional parameters used in `CustomTabsSession#prefetch(Uri,` PrefetchOptions)}.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions>
/// java: androidx.browser.customtabs.PrefetchOptions
pub struct PrefetchOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions with fn from_jobject(obj) {
  PrefetchOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchOptions with fn static_class_name() {
  Some(b"androidx/browser/customtabs/PrefetchOptions")
}

///|
pub impl Eq for PrefetchOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchOptions with Eq::{equal, not_equal}

///|
pub extend PrefetchOptions with Hash::{hash_combine, hash}

///|
pub extend PrefetchOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchOptions {
  fn as_prefetch_options(Self) -> PrefetchOptions
}

///|
pub impl IsPrefetchOptions for PrefetchOptions with fn as_prefetch_options(self) {
  self
}

///|
pub extend PrefetchOptions with IsPrefetchOptions::{as_prefetch_options}

///|
pub impl @JavaLang.IsObject for PrefetchOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchOptions with @JavaLang.IsObject::{as_object}

///|
let f_prefetch_options__requires_anonymous_ip_when_cross_origin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/PrefetchOptions", b"requiresAnonymousIpWhenCrossOrigin",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions#requiresAnonymousIpWhenCrossOrigin>
pub fn PrefetchOptions::get_requires_anonymous_ip_when_cross_origin(
  self : PrefetchOptions,
) -> Bool {
  f_prefetch_options__requires_anonymous_ip_when_cross_origin.get_bool(self.0)
}

///|
let f_prefetch_options__source_origin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/PrefetchOptions", b"sourceOrigin", b"Landroid/net/Uri;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PrefetchOptions#sourceOrigin>
pub fn PrefetchOptions::get_source_origin(
  self : PrefetchOptions,
) -> @AndroidNet.Uri? {
  match f_prefetch_options__source_origin.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchOptions::cast(
  obj : T,
) -> PrefetchOptions? {
  @JniRuntime.cast(obj.as_jobject())
}
