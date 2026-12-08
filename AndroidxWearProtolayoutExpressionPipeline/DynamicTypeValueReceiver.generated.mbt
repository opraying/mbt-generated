///|
/// java: androidx.wear.protolayout.expression.pipeline.DynamicTypeValueReceiver
/// shell: name only
pub struct DynamicTypeValueReceiver[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DynamicTypeValueReceiver[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicTypeValueReceiver[T] with fn from_jobject(
  obj,
) {
  DynamicTypeValueReceiver(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicTypeValueReceiver[T] with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/pipeline/DynamicTypeValueReceiver",
  )
}

///|
pub impl[T] Eq for DynamicTypeValueReceiver[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DynamicTypeValueReceiver[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DynamicTypeValueReceiver[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicTypeValueReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicTypeValueReceiver with Eq::{equal, not_equal}

///|
pub extend DynamicTypeValueReceiver with Hash::{hash_combine, hash}

///|
pub extend DynamicTypeValueReceiver with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DynamicTypeValueReceiver[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicTypeValueReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicTypeValueReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicTypeValueReceiver {
  fn as_dynamic_type_value_receiver(Self) -> DynamicTypeValueReceiver[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsDynamicTypeValueReceiver for DynamicTypeValueReceiver[T] with fn as_dynamic_type_value_receiver(
  self,
) {
  DynamicTypeValueReceiver::from_jobject(self.0)
}

///|
pub extend DynamicTypeValueReceiver with IsDynamicTypeValueReceiver::{
  as_dynamic_type_value_receiver,
}
