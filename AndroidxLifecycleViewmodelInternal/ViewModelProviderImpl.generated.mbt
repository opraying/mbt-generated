///|
/// java: androidx.lifecycle.viewmodel.internal.ViewModelProviderImpl
/// shell: name only
pub struct ViewModelProviderImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProviderImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProviderImpl with fn from_jobject(
  obj,
) {
  ViewModelProviderImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProviderImpl with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/internal/ViewModelProviderImpl")
}

///|
pub impl Eq for ViewModelProviderImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProviderImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProviderImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProviderImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProviderImpl with Eq::{equal, not_equal}

///|
pub extend ViewModelProviderImpl with Hash::{hash_combine, hash}

///|
pub extend ViewModelProviderImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelProviderImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelProviderImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProviderImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelProviderImpl {
  fn as_view_model_provider_impl(Self) -> ViewModelProviderImpl
}

///|
pub impl IsViewModelProviderImpl for ViewModelProviderImpl with fn as_view_model_provider_impl(
  self,
) {
  self
}

///|
pub extend ViewModelProviderImpl with IsViewModelProviderImpl::{
  as_view_model_provider_impl,
}
