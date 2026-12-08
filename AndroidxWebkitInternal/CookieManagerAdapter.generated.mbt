///|
/// java: androidx.webkit.internal.CookieManagerAdapter
/// shell: name only
pub struct CookieManagerAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieManagerAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieManagerAdapter with fn from_jobject(
  obj,
) {
  CookieManagerAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieManagerAdapter with fn static_class_name() {
  Some(b"androidx/webkit/internal/CookieManagerAdapter")
}

///|
pub impl Eq for CookieManagerAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieManagerAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieManagerAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieManagerAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieManagerAdapter with Eq::{equal, not_equal}

///|
pub extend CookieManagerAdapter with Hash::{hash_combine, hash}

///|
pub extend CookieManagerAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieManagerAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CookieManagerAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CookieManagerAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieManagerAdapter {
  fn as_cookie_manager_adapter(Self) -> CookieManagerAdapter
}

///|
pub impl IsCookieManagerAdapter for CookieManagerAdapter with fn as_cookie_manager_adapter(
  self,
) {
  self
}

///|
pub extend CookieManagerAdapter with IsCookieManagerAdapter::{
  as_cookie_manager_adapter,
}
