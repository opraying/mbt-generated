///|
/// java: androidx.core.content.res.ResourcesCompat$FontCallback
/// shell: name only
pub struct ResourcesCompat_FontCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourcesCompat_FontCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCompat_FontCallback with fn from_jobject(
  obj,
) {
  ResourcesCompat_FontCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourcesCompat_FontCallback with fn static_class_name() {
  Some(b"androidx/core/content/res/ResourcesCompat$FontCallback")
}

///|
pub impl Eq for ResourcesCompat_FontCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourcesCompat_FontCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourcesCompat_FontCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourcesCompat_FontCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourcesCompat_FontCallback with Eq::{equal, not_equal}

///|
pub extend ResourcesCompat_FontCallback with Hash::{hash_combine, hash}

///|
pub extend ResourcesCompat_FontCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourcesCompat_FontCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourcesCompat_FontCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourcesCompat_FontCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourcesCompat_FontCallback {
  fn as_resources_compat_font_callback(Self) -> ResourcesCompat_FontCallback
}

///|
pub impl IsResourcesCompat_FontCallback for ResourcesCompat_FontCallback with fn as_resources_compat_font_callback(
  self,
) {
  self
}

///|
pub extend ResourcesCompat_FontCallback with IsResourcesCompat_FontCallback::{
  as_resources_compat_font_callback,
}
