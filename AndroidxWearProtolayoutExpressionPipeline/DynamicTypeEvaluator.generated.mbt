///|
/// java: androidx.wear.protolayout.expression.pipeline.DynamicTypeEvaluator
/// shell: name only
pub struct DynamicTypeEvaluator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicTypeEvaluator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicTypeEvaluator with fn from_jobject(
  obj,
) {
  DynamicTypeEvaluator(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicTypeEvaluator with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/pipeline/DynamicTypeEvaluator")
}

///|
pub impl Eq for DynamicTypeEvaluator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicTypeEvaluator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicTypeEvaluator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicTypeEvaluator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicTypeEvaluator with Eq::{equal, not_equal}

///|
pub extend DynamicTypeEvaluator with Hash::{hash_combine, hash}

///|
pub extend DynamicTypeEvaluator with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicTypeEvaluator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicTypeEvaluator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicTypeEvaluator with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicTypeEvaluator {
  fn as_dynamic_type_evaluator(Self) -> DynamicTypeEvaluator
}

///|
pub impl IsDynamicTypeEvaluator for DynamicTypeEvaluator with fn as_dynamic_type_evaluator(
  self,
) {
  self
}

///|
pub extend DynamicTypeEvaluator with IsDynamicTypeEvaluator::{
  as_dynamic_type_evaluator,
}
