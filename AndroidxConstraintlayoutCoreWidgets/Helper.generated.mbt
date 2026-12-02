/// java: androidx.constraintlayout.core.widgets.Helper
/// shell: name only
pub struct Helper(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Helper with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Helper with from_jobject(obj) {
  Helper(obj)
}

pub impl @JniRuntime.JavaObject for Helper with static_class_name() {
  Some(b"androidx/constraintlayout/core/widgets/Helper")
}

pub impl Eq for Helper with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Helper with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Helper with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Helper with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Helper with Eq::{equal, not_equal}

pub extend Helper with Hash::{hash_combine, hash}

pub extend Helper with Show::{output, to_string}

pub impl @debug.Debug for Helper with to_repr(self) {
  @debug.Repr::opaque_("Helper", @debug.Repr::literal(self.0.to_string()))
}

pub extend Helper with @debug.Debug::{to_repr}

pub(open) trait IsHelper {
  as_helper(Self) -> Helper
}

pub impl IsHelper for Helper with as_helper(self) {
  self
}

pub extend Helper with IsHelper::{as_helper}

