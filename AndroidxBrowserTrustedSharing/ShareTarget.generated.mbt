///|
/// java: androidx.browser.trusted.sharing.ShareTarget
/// shell: name only
pub struct ShareTarget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShareTarget with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShareTarget with fn from_jobject(obj) {
  ShareTarget(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShareTarget with fn static_class_name() {
  Some(b"androidx/browser/trusted/sharing/ShareTarget")
}

///|
pub impl Eq for ShareTarget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShareTarget with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShareTarget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShareTarget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShareTarget with Eq::{equal, not_equal}

///|
pub extend ShareTarget with Hash::{hash_combine, hash}

///|
pub extend ShareTarget with Show::{output, to_string}

///|
pub impl @debug.Debug for ShareTarget with fn to_repr(self) {
  @debug.Repr::opaque_("ShareTarget", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ShareTarget with @debug.Debug::{to_repr}

///|
pub(open) trait IsShareTarget {
  fn as_share_target(Self) -> ShareTarget
}

///|
pub impl IsShareTarget for ShareTarget with fn as_share_target(self) {
  self
}

///|
pub extend ShareTarget with IsShareTarget::{as_share_target}
