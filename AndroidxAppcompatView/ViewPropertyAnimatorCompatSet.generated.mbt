/// java: androidx.appcompat.view.ViewPropertyAnimatorCompatSet
/// shell: name only
pub struct ViewPropertyAnimatorCompatSet(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompatSet with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompatSet with from_jobject(obj) {
  ViewPropertyAnimatorCompatSet(obj)
}

pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompatSet with static_class_name() {
  Some(b"androidx/appcompat/view/ViewPropertyAnimatorCompatSet")
}

pub impl Eq for ViewPropertyAnimatorCompatSet with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewPropertyAnimatorCompatSet with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewPropertyAnimatorCompatSet with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewPropertyAnimatorCompatSet with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewPropertyAnimatorCompatSet with Eq::{equal, not_equal}

pub extend ViewPropertyAnimatorCompatSet with Hash::{hash_combine, hash}

pub extend ViewPropertyAnimatorCompatSet with Show::{output, to_string}

pub impl @debug.Debug for ViewPropertyAnimatorCompatSet with to_repr(self) {
  @debug.Repr::opaque_("ViewPropertyAnimatorCompatSet", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewPropertyAnimatorCompatSet with @debug.Debug::{to_repr}

pub(open) trait IsViewPropertyAnimatorCompatSet {
  as_view_property_animator_compat_set(Self) -> ViewPropertyAnimatorCompatSet
}

pub impl IsViewPropertyAnimatorCompatSet for ViewPropertyAnimatorCompatSet with as_view_property_animator_compat_set(self) {
  self
}

pub extend ViewPropertyAnimatorCompatSet with IsViewPropertyAnimatorCompatSet::{as_view_property_animator_compat_set}

