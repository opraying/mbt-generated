/// java: java.text.FieldPosition
/// shell: name only
pub struct FieldPosition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FieldPosition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FieldPosition with from_jobject(obj) {
  FieldPosition(obj)
}

pub impl @JniRuntime.JavaObject for FieldPosition with static_class_name() {
  Some(b"java/text/FieldPosition")
}

pub impl Eq for FieldPosition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FieldPosition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FieldPosition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FieldPosition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FieldPosition with Eq::{equal, not_equal}

pub extend FieldPosition with Hash::{hash_combine, hash}

pub extend FieldPosition with Show::{output, to_string}

pub impl @debug.Debug for FieldPosition with to_repr(self) {
  @debug.Repr::opaque_("FieldPosition", @debug.Repr::literal(self.0.to_string()))
}

pub extend FieldPosition with @debug.Debug::{to_repr}

pub(open) trait IsFieldPosition {
  as_field_position(Self) -> FieldPosition
}

pub impl IsFieldPosition for FieldPosition with as_field_position(self) {
  self
}

pub extend FieldPosition with IsFieldPosition::{as_field_position}

