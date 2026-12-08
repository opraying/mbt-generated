///|
/// java: androidx.lifecycle.viewmodel.ViewModelInitializer
/// shell: name only
pub struct ViewModelInitializer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ViewModelInitializer[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ViewModelInitializer[T] with fn from_jobject(
  obj,
) {
  ViewModelInitializer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ViewModelInitializer[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/ViewModelInitializer")
}

///|
pub impl[T] Eq for ViewModelInitializer[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ViewModelInitializer[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ViewModelInitializer[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelInitializer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelInitializer with Eq::{equal, not_equal}

///|
pub extend ViewModelInitializer with Hash::{hash_combine, hash}

///|
pub extend ViewModelInitializer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ViewModelInitializer[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelInitializer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelInitializer with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelInitializer {
  fn as_view_model_initializer(Self) -> ViewModelInitializer[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsViewModelInitializer for ViewModelInitializer[T] with fn as_view_model_initializer(
  self,
) {
  ViewModelInitializer::from_jobject(self.0)
}

///|
pub extend ViewModelInitializer with IsViewModelInitializer::{
  as_view_model_initializer,
}
