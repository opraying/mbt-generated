///|
/// java: android.hardware.HardwareBuffer
/// shell: name only
pub struct HardwareBuffer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HardwareBuffer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HardwareBuffer with fn from_jobject(obj) {
  HardwareBuffer(obj)
}

///|
pub impl @JniRuntime.JavaObject for HardwareBuffer with fn static_class_name() {
  Some(b"android/hardware/HardwareBuffer")
}

///|
pub impl Eq for HardwareBuffer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HardwareBuffer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HardwareBuffer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HardwareBuffer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HardwareBuffer with Eq::{equal, not_equal}

///|
pub extend HardwareBuffer with Hash::{hash_combine, hash}

///|
pub extend HardwareBuffer with Show::{output, to_string}

///|
pub impl @debug.Debug for HardwareBuffer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HardwareBuffer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HardwareBuffer with @debug.Debug::{to_repr}

///|
pub(open) trait IsHardwareBuffer {
  fn as_hardware_buffer(Self) -> HardwareBuffer
}

///|
pub impl IsHardwareBuffer for HardwareBuffer with fn as_hardware_buffer(self) {
  self
}

///|
pub extend HardwareBuffer with IsHardwareBuffer::{as_hardware_buffer}
