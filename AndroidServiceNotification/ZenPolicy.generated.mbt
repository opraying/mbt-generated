///|
/// java: android.service.notification.ZenPolicy
/// shell: name only
pub struct ZenPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZenPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZenPolicy with fn from_jobject(obj) {
  ZenPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZenPolicy with fn static_class_name() {
  Some(b"android/service/notification/ZenPolicy")
}

///|
pub impl Eq for ZenPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZenPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZenPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZenPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZenPolicy with Eq::{equal, not_equal}

///|
pub extend ZenPolicy with Hash::{hash_combine, hash}

///|
pub extend ZenPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for ZenPolicy with fn to_repr(self) {
  @debug.Repr::opaque_("ZenPolicy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ZenPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsZenPolicy {
  fn as_zen_policy(Self) -> ZenPolicy
}

///|
pub impl IsZenPolicy for ZenPolicy with fn as_zen_policy(self) {
  self
}

///|
pub extend ZenPolicy with IsZenPolicy::{as_zen_policy}
