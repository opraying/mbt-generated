///|
/// Builder for `ArithmeticFloatOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ArithmeticFloatOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$ArithmeticFloatOp$Builder
pub struct DynamicBuilders_ArithmeticFloatOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ArithmeticFloatOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ArithmeticFloatOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_ArithmeticFloatOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ArithmeticFloatOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_ArithmeticFloatOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_ArithmeticFloatOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_ArithmeticFloatOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_ArithmeticFloatOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_ArithmeticFloatOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_ArithmeticFloatOp_Builder {
  fn as_dynamic_builders_arithmetic_float_op_builder(Self) -> DynamicBuilders_ArithmeticFloatOp_Builder
}

///|
pub impl IsDynamicBuilders_ArithmeticFloatOp_Builder for DynamicBuilders_ArithmeticFloatOp_Builder with fn as_dynamic_builders_arithmetic_float_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with IsDynamicBuilders_ArithmeticFloatOp_Builder::{
  as_dynamic_builders_arithmetic_float_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicFloat_Builder for DynamicBuilders_ArithmeticFloatOp_Builder with fn as_dynamic_builders_dynamic_float_builder(
  self,
) {
  DynamicBuilders_DynamicFloat_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with IsDynamicBuilders_DynamicFloat_Builder::{
  as_dynamic_builders_dynamic_float_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_ArithmeticFloatOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ArithmeticFloatOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_arithmetic_float_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ArithmeticFloatOp.Builder#Builder()>
pub fn DynamicBuilders_ArithmeticFloatOp_Builder::new() -> DynamicBuilders_ArithmeticFloatOp_Builder {
  let made = m_dynamic_builders_arithmetic_float_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_arithmetic_float_op_builder__set_input_lhs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder",
  b"setInputLhs", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder;",
  false,
)

///|
/// Sets left hand side of the arithmetic operation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ArithmeticFloatOp.Builder#setInputLhs(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_ArithmeticFloatOp_Builder::set_input_lhs(
  self : DynamicBuilders_ArithmeticFloatOp_Builder,
  input_lhs : T,
) -> DynamicBuilders_ArithmeticFloatOp_Builder {
  let value = m_dynamic_builders_arithmetic_float_op_builder__set_input_lhs.invoke_obj_obj(
    self.0,
    input_lhs.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_arithmetic_float_op_builder__set_input_rhs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder",
  b"setInputRhs", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder;",
  false,
)

///|
/// Sets right hand side of the arithmetic operation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ArithmeticFloatOp.Builder#setInputRhs(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_ArithmeticFloatOp_Builder::set_input_rhs(
  self : DynamicBuilders_ArithmeticFloatOp_Builder,
  input_rhs : T,
) -> DynamicBuilders_ArithmeticFloatOp_Builder {
  let value = m_dynamic_builders_arithmetic_float_op_builder__set_input_rhs.invoke_obj_obj(
    self.0,
    input_rhs.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_arithmetic_float_op_builder__set_operation_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder",
  b"setOperationType", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$ArithmeticFloatOp$Builder;",
  false,
)

///|
/// Sets the type of operation to carry out.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ArithmeticFloatOp.Builder#setOperationType(int)>
pub fn DynamicBuilders_ArithmeticFloatOp_Builder::set_operation_type(
  self : DynamicBuilders_ArithmeticFloatOp_Builder,
  operation_type : Int32,
) -> DynamicBuilders_ArithmeticFloatOp_Builder {
  let value = m_dynamic_builders_arithmetic_float_op_builder__set_operation_type.invoke_obj_i32(
    self.0,
    operation_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ArithmeticFloatOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_ArithmeticFloatOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_ArithmeticFloatOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
