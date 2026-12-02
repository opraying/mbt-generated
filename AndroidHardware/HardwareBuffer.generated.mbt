/// java: android.hardware.HardwareBuffer
/// shell: name only
pub struct HardwareBuffer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for HardwareBuffer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for HardwareBuffer with from_jobject(obj) {
  HardwareBuffer(obj)
}

pub impl @JniRuntime.JavaObject for HardwareBuffer with static_class_name() {
  Some(b"android/hardware/HardwareBuffer")
}

pub impl Eq for HardwareBuffer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for HardwareBuffer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for HardwareBuffer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend HardwareBuffer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend HardwareBuffer with Eq::{equal, not_equal}

pub extend HardwareBuffer with Hash::{hash_combine, hash}

pub extend HardwareBuffer with Show::{output, to_string}

pub impl @debug.Debug for HardwareBuffer with to_repr(self) {
  @debug.Repr::opaque_("HardwareBuffer", @debug.Repr::literal(self.0.to_string()))
}

pub extend HardwareBuffer with @debug.Debug::{to_repr}

pub(open) trait IsHardwareBuffer {
  as_hardware_buffer(Self) -> HardwareBuffer
}

pub impl IsHardwareBuffer for HardwareBuffer with as_hardware_buffer(self) {
  self
}

pub extend HardwareBuffer with IsHardwareBuffer::{as_hardware_buffer}

