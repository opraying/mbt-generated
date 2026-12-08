///|
/// java: androidx.lifecycle.viewmodel.internal.ViewModelImpl
/// shell: name only
pub struct ViewModelImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelImpl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelImpl with fn from_jobject(obj) {
  ViewModelImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelImpl with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/internal/ViewModelImpl")
}

///|
pub impl Eq for ViewModelImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelImpl with Eq::{equal, not_equal}

///|
pub extend ViewModelImpl with Hash::{hash_combine, hash}

///|
pub extend ViewModelImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelImpl {
  fn as_view_model_impl(Self) -> ViewModelImpl
}

///|
pub impl IsViewModelImpl for ViewModelImpl with fn as_view_model_impl(self) {
  self
}

///|
pub extend ViewModelImpl with IsViewModelImpl::{as_view_model_impl}
