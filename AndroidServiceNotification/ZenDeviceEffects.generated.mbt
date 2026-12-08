///|
/// java: android.service.notification.ZenDeviceEffects
/// shell: name only
pub struct ZenDeviceEffects(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ZenDeviceEffects with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ZenDeviceEffects with fn from_jobject(obj) {
  ZenDeviceEffects(obj)
}

///|
pub impl @JniRuntime.JavaObject for ZenDeviceEffects with fn static_class_name() {
  Some(b"android/service/notification/ZenDeviceEffects")
}

///|
pub impl Eq for ZenDeviceEffects with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ZenDeviceEffects with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ZenDeviceEffects with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ZenDeviceEffects with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ZenDeviceEffects with Eq::{equal, not_equal}

///|
pub extend ZenDeviceEffects with Hash::{hash_combine, hash}

///|
pub extend ZenDeviceEffects with Show::{output, to_string}

///|
pub impl @debug.Debug for ZenDeviceEffects with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ZenDeviceEffects",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ZenDeviceEffects with @debug.Debug::{to_repr}

///|
pub(open) trait IsZenDeviceEffects {
  fn as_zen_device_effects(Self) -> ZenDeviceEffects
}

///|
pub impl IsZenDeviceEffects for ZenDeviceEffects with fn as_zen_device_effects(
  self,
) {
  self
}

///|
pub extend ZenDeviceEffects with IsZenDeviceEffects::{as_zen_device_effects}
