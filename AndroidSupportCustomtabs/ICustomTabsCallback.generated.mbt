///|
/// java: android.support.customtabs.ICustomTabsCallback
/// shell: name only
pub struct ICustomTabsCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback with fn from_jobject(
  obj,
) {
  ICustomTabsCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ICustomTabsCallback with fn static_class_name() {
  Some(b"android/support/customtabs/ICustomTabsCallback")
}

///|
pub impl Eq for ICustomTabsCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ICustomTabsCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ICustomTabsCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ICustomTabsCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ICustomTabsCallback with Eq::{equal, not_equal}

///|
pub extend ICustomTabsCallback with Hash::{hash_combine, hash}

///|
pub extend ICustomTabsCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ICustomTabsCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ICustomTabsCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ICustomTabsCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsICustomTabsCallback {
  fn as_i_custom_tabs_callback(Self) -> ICustomTabsCallback
}

///|
pub impl IsICustomTabsCallback for ICustomTabsCallback with fn as_i_custom_tabs_callback(
  self,
) {
  self
}

///|
pub extend ICustomTabsCallback with IsICustomTabsCallback::{
  as_i_custom_tabs_callback,
}
