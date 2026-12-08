///|
/// Docs: <https://developer.android.com/reference/androidx/work/ConstraintsKt>
/// java: androidx.work.ConstraintsKt
pub struct ConstraintsKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintsKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintsKt with fn from_jobject(obj) {
  ConstraintsKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintsKt with fn static_class_name() {
  Some(b"androidx/work/ConstraintsKt")
}

///|
pub impl Eq for ConstraintsKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintsKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintsKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintsKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintsKt with Eq::{equal, not_equal}

///|
pub extend ConstraintsKt with Hash::{hash_combine, hash}

///|
pub extend ConstraintsKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintsKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintsKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintsKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintsKt {
  fn as_constraints_kt(Self) -> ConstraintsKt
}

///|
pub impl IsConstraintsKt for ConstraintsKt with fn as_constraints_kt(self) {
  self
}

///|
pub extend ConstraintsKt with IsConstraintsKt::{as_constraints_kt}

///|
pub impl @JavaLang.IsObject for ConstraintsKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintsKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ConstraintsKt#CONSTRAINTS_COLUMNS>
pub const ConstraintsKt_CONSTRAINTS_COLUMNS : String = "required_network_type, required_network_request, requires_charging, requires_device_idle, requires_battery_not_low, requires_storage_not_low, trigger_content_update_delay, trigger_max_content_delay, content_uri_triggers"

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintsKt::cast(
  obj : T,
) -> ConstraintsKt? {
  @JniRuntime.cast(obj.as_jobject())
}
