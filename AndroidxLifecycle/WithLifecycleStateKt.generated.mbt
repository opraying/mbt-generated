/// Docs: <https://developer.android.com/reference/androidx/lifecycle/WithLifecycleStateKt>
/// java: androidx.lifecycle.WithLifecycleStateKt
pub struct WithLifecycleStateKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WithLifecycleStateKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WithLifecycleStateKt with from_jobject(obj) {
  WithLifecycleStateKt(obj)
}

pub impl @JniRuntime.JavaObject for WithLifecycleStateKt with static_class_name() {
  Some(b"androidx/lifecycle/WithLifecycleStateKt")
}

pub impl Eq for WithLifecycleStateKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WithLifecycleStateKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WithLifecycleStateKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WithLifecycleStateKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WithLifecycleStateKt with Eq::{equal, not_equal}

pub extend WithLifecycleStateKt with Hash::{hash_combine, hash}

pub extend WithLifecycleStateKt with Show::{output, to_string}

pub impl @debug.Debug for WithLifecycleStateKt with to_repr(self) {
  @debug.Repr::opaque_("WithLifecycleStateKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend WithLifecycleStateKt with @debug.Debug::{to_repr}

pub(open) trait IsWithLifecycleStateKt {
  as_with_lifecycle_state_kt(Self) -> WithLifecycleStateKt
}

pub impl IsWithLifecycleStateKt for WithLifecycleStateKt with as_with_lifecycle_state_kt(self) {
  self
}

pub extend WithLifecycleStateKt with IsWithLifecycleStateKt::{as_with_lifecycle_state_kt}

pub impl @JavaLang.IsObject for WithLifecycleStateKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WithLifecycleStateKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] WithLifecycleStateKt::cast(obj : T) -> WithLifecycleStateKt? {
  @JniRuntime.cast(obj.as_jobject())
}

