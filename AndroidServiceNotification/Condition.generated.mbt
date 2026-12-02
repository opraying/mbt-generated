/// java: android.service.notification.Condition
/// shell: name only
pub struct Condition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Condition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Condition with from_jobject(obj) {
  Condition(obj)
}

pub impl @JniRuntime.JavaObject for Condition with static_class_name() {
  Some(b"android/service/notification/Condition")
}

pub impl Eq for Condition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Condition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Condition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Condition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Condition with Eq::{equal, not_equal}

pub extend Condition with Hash::{hash_combine, hash}

pub extend Condition with Show::{output, to_string}

pub impl @debug.Debug for Condition with to_repr(self) {
  @debug.Repr::opaque_("Condition", @debug.Repr::literal(self.0.to_string()))
}

pub extend Condition with @debug.Debug::{to_repr}

pub(open) trait IsCondition {
  as_condition(Self) -> Condition
}

pub impl IsCondition for Condition with as_condition(self) {
  self
}

pub extend Condition with IsCondition::{as_condition}

