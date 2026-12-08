///|
/// Builder for `Int32ToFloatOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.Int32ToFloatOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$Int32ToFloatOp$Builder
pub struct DynamicBuilders_Int32ToFloatOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_Int32ToFloatOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_Int32ToFloatOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_Int32ToFloatOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_Int32ToFloatOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$Int32ToFloatOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_Int32ToFloatOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_Int32ToFloatOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_Int32ToFloatOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_Int32ToFloatOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_Int32ToFloatOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_Int32ToFloatOp_Builder {
  fn as_dynamic_builders_int32to_float_op_builder(Self) -> DynamicBuilders_Int32ToFloatOp_Builder
}

///|
pub impl IsDynamicBuilders_Int32ToFloatOp_Builder for DynamicBuilders_Int32ToFloatOp_Builder with fn as_dynamic_builders_int32to_float_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with IsDynamicBuilders_Int32ToFloatOp_Builder::{
  as_dynamic_builders_int32to_float_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicFloat_Builder for DynamicBuilders_Int32ToFloatOp_Builder with fn as_dynamic_builders_dynamic_float_builder(
  self,
) {
  DynamicBuilders_DynamicFloat_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with IsDynamicBuilders_DynamicFloat_Builder::{
  as_dynamic_builders_dynamic_float_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_Int32ToFloatOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_Int32ToFloatOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_int32to_float_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$Int32ToFloatOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.Int32ToFloatOp.Builder#Builder()>
pub fn DynamicBuilders_Int32ToFloatOp_Builder::new() -> DynamicBuilders_Int32ToFloatOp_Builder {
  let made = m_dynamic_builders_int32to_float_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_Int32ToFloatOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_Int32ToFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_int32to_float_op_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$Int32ToFloatOp$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$Int32ToFloatOp$Builder;",
  false,
)

///|
/// Sets the input Int32 to convert to a Float.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.Int32ToFloatOp.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_Int32ToFloatOp_Builder::set_input(
  self : DynamicBuilders_Int32ToFloatOp_Builder,
  input : T,
) -> DynamicBuilders_Int32ToFloatOp_Builder {
  let value = m_dynamic_builders_int32to_float_op_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_Int32ToFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_Int32ToFloatOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_Int32ToFloatOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_Int32ToFloatOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
