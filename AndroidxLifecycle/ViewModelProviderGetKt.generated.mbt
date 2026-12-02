/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProviderGetKt>
/// java: androidx.lifecycle.ViewModelProviderGetKt
pub struct ViewModelProviderGetKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewModelProviderGetKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewModelProviderGetKt with from_jobject(obj) {
  ViewModelProviderGetKt(obj)
}

pub impl @JniRuntime.JavaObject for ViewModelProviderGetKt with static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProviderGetKt")
}

pub impl Eq for ViewModelProviderGetKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewModelProviderGetKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewModelProviderGetKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewModelProviderGetKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewModelProviderGetKt with Eq::{equal, not_equal}

pub extend ViewModelProviderGetKt with Hash::{hash_combine, hash}

pub extend ViewModelProviderGetKt with Show::{output, to_string}

pub impl @debug.Debug for ViewModelProviderGetKt with to_repr(self) {
  @debug.Repr::opaque_("ViewModelProviderGetKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewModelProviderGetKt with @debug.Debug::{to_repr}

pub(open) trait IsViewModelProviderGetKt {
  as_view_model_provider_get_kt(Self) -> ViewModelProviderGetKt
}

pub impl IsViewModelProviderGetKt for ViewModelProviderGetKt with as_view_model_provider_get_kt(self) {
  self
}

pub extend ViewModelProviderGetKt with IsViewModelProviderGetKt::{as_view_model_provider_get_kt}

pub impl @JavaLang.IsObject for ViewModelProviderGetKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewModelProviderGetKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ViewModelProviderGetKt::cast(obj : T) -> ViewModelProviderGetKt? {
  @JniRuntime.cast(obj.as_jobject())
}

