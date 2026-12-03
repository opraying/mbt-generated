/// java: androidx.wear.watchface.data.DeviceConfig
/// shell: name only
pub struct DeviceConfig(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DeviceConfig with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DeviceConfig with from_jobject(obj) {
  DeviceConfig(obj)
}

pub impl @JniRuntime.JavaObject for DeviceConfig with static_class_name() {
  Some(b"androidx/wear/watchface/data/DeviceConfig")
}

pub impl Eq for DeviceConfig with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DeviceConfig with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DeviceConfig with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DeviceConfig with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DeviceConfig with Eq::{equal, not_equal}

pub extend DeviceConfig with Hash::{hash_combine, hash}

pub extend DeviceConfig with Show::{output, to_string}

pub impl @debug.Debug for DeviceConfig with to_repr(self) {
  @debug.Repr::opaque_("DeviceConfig", @debug.Repr::literal(self.0.to_string()))
}

pub extend DeviceConfig with @debug.Debug::{to_repr}

pub(open) trait IsDeviceConfig {
  as_device_config(Self) -> DeviceConfig
}

pub impl IsDeviceConfig for DeviceConfig with as_device_config(self) {
  self
}

pub extend DeviceConfig with IsDeviceConfig::{as_device_config}

