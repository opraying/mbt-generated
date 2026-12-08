///|
/// java: androidx.activity.contextaware.ContextAware
/// shell: name only
pub struct ContextAware(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextAware with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextAware with fn from_jobject(obj) {
  ContextAware(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextAware with fn static_class_name() {
  Some(b"androidx/activity/contextaware/ContextAware")
}

///|
pub impl Eq for ContextAware with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextAware with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextAware with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextAware with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextAware with Eq::{equal, not_equal}

///|
pub extend ContextAware with Hash::{hash_combine, hash}

///|
pub extend ContextAware with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextAware with fn to_repr(self) {
  @debug.Repr::opaque_("ContextAware", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ContextAware with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextAware {
  fn as_context_aware(Self) -> ContextAware
}

///|
pub impl IsContextAware for ContextAware with fn as_context_aware(self) {
  self
}

///|
pub extend ContextAware with IsContextAware::{as_context_aware}
