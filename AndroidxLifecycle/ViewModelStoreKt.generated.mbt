/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreKt>
/// java: androidx.lifecycle.ViewModelStoreKt
pub struct ViewModelStoreKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ViewModelStoreKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ViewModelStoreKt with from_jobject(obj) {
  ViewModelStoreKt(obj)
}

pub impl @JniRuntime.JavaObject for ViewModelStoreKt with static_class_name() {
  Some(b"androidx/lifecycle/ViewModelStoreKt")
}

pub impl Eq for ViewModelStoreKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ViewModelStoreKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ViewModelStoreKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ViewModelStoreKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ViewModelStoreKt with Eq::{equal, not_equal}

pub extend ViewModelStoreKt with Hash::{hash_combine, hash}

pub extend ViewModelStoreKt with Show::{output, to_string}

pub impl @debug.Debug for ViewModelStoreKt with to_repr(self) {
  @debug.Repr::opaque_("ViewModelStoreKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend ViewModelStoreKt with @debug.Debug::{to_repr}

pub(open) trait IsViewModelStoreKt {
  as_view_model_store_kt(Self) -> ViewModelStoreKt
}

pub impl IsViewModelStoreKt for ViewModelStoreKt with as_view_model_store_kt(self) {
  self
}

pub extend ViewModelStoreKt with IsViewModelStoreKt::{as_view_model_store_kt}

pub impl @JavaLang.IsObject for ViewModelStoreKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend ViewModelStoreKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] ViewModelStoreKt::cast(obj : T) -> ViewModelStoreKt? {
  @JniRuntime.cast(obj.as_jobject())
}

