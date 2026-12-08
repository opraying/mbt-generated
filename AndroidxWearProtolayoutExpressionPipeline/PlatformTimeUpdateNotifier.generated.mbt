///|
/// java: androidx.wear.protolayout.expression.pipeline.PlatformTimeUpdateNotifier
/// shell: name only
pub struct PlatformTimeUpdateNotifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformTimeUpdateNotifier with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformTimeUpdateNotifier with fn from_jobject(
  obj,
) {
  PlatformTimeUpdateNotifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformTimeUpdateNotifier with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/pipeline/PlatformTimeUpdateNotifier",
  )
}

///|
pub impl Eq for PlatformTimeUpdateNotifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformTimeUpdateNotifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformTimeUpdateNotifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformTimeUpdateNotifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformTimeUpdateNotifier with Eq::{equal, not_equal}

///|
pub extend PlatformTimeUpdateNotifier with Hash::{hash_combine, hash}

///|
pub extend PlatformTimeUpdateNotifier with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformTimeUpdateNotifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformTimeUpdateNotifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformTimeUpdateNotifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformTimeUpdateNotifier {
  fn as_platform_time_update_notifier(Self) -> PlatformTimeUpdateNotifier
}

///|
pub impl IsPlatformTimeUpdateNotifier for PlatformTimeUpdateNotifier with fn as_platform_time_update_notifier(
  self,
) {
  self
}

///|
pub extend PlatformTimeUpdateNotifier with IsPlatformTimeUpdateNotifier::{
  as_platform_time_update_notifier,
}
