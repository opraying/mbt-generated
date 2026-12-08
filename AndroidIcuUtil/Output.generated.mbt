///|
/// java: android.icu.util.Output
/// shell: name only
pub struct Output[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Output[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Output[T] with fn from_jobject(obj) {
  Output(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Output[T] with fn static_class_name() {
  Some(b"android/icu/util/Output")
}

///|
pub impl[T] Eq for Output[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Output[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Output[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Output with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Output with Eq::{equal, not_equal}

///|
pub extend Output with Hash::{hash_combine, hash}

///|
pub extend Output with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Output[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Output", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Output with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutput {
  fn as_output(Self) -> Output[@JniRuntime.JObject]
}

///|
pub impl[T] IsOutput for Output[T] with fn as_output(self) {
  Output::from_jobject(self.0)
}

///|
pub extend Output with IsOutput::{as_output}
