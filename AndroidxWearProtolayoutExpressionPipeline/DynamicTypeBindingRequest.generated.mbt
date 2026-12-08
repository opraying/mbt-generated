///|
/// java: androidx.wear.protolayout.expression.pipeline.DynamicTypeBindingRequest
/// shell: name only
pub struct DynamicTypeBindingRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicTypeBindingRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicTypeBindingRequest with fn from_jobject(
  obj,
) {
  DynamicTypeBindingRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicTypeBindingRequest with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/pipeline/DynamicTypeBindingRequest",
  )
}

///|
pub impl Eq for DynamicTypeBindingRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicTypeBindingRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicTypeBindingRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicTypeBindingRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicTypeBindingRequest with Eq::{equal, not_equal}

///|
pub extend DynamicTypeBindingRequest with Hash::{hash_combine, hash}

///|
pub extend DynamicTypeBindingRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicTypeBindingRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicTypeBindingRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicTypeBindingRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicTypeBindingRequest {
  fn as_dynamic_type_binding_request(Self) -> DynamicTypeBindingRequest
}

///|
pub impl IsDynamicTypeBindingRequest for DynamicTypeBindingRequest with fn as_dynamic_type_binding_request(
  self,
) {
  self
}

///|
pub extend DynamicTypeBindingRequest with IsDynamicTypeBindingRequest::{
  as_dynamic_type_binding_request,
}
