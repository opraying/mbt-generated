///|
/// java: androidx.core.internal.view.SupportMenu
/// shell: name only
pub struct SupportMenu(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SupportMenu with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SupportMenu with fn from_jobject(obj) {
  SupportMenu(obj)
}

///|
pub impl @JniRuntime.JavaObject for SupportMenu with fn static_class_name() {
  Some(b"androidx/core/internal/view/SupportMenu")
}

///|
pub impl Eq for SupportMenu with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SupportMenu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SupportMenu with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SupportMenu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SupportMenu with Eq::{equal, not_equal}

///|
pub extend SupportMenu with Hash::{hash_combine, hash}

///|
pub extend SupportMenu with Show::{output, to_string}

///|
pub impl @debug.Debug for SupportMenu with fn to_repr(self) {
  @debug.Repr::opaque_("SupportMenu", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SupportMenu with @debug.Debug::{to_repr}

///|
pub(open) trait IsSupportMenu {
  fn as_support_menu(Self) -> SupportMenu
}

///|
pub impl IsSupportMenu for SupportMenu with fn as_support_menu(self) {
  self
}

///|
pub extend SupportMenu with IsSupportMenu::{as_support_menu}
