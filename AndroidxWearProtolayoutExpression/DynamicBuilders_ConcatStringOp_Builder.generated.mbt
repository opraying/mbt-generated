///|
/// Builder for `ConcatStringOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConcatStringOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$ConcatStringOp$Builder
pub struct DynamicBuilders_ConcatStringOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConcatStringOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConcatStringOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_ConcatStringOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_ConcatStringOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_ConcatStringOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_ConcatStringOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_ConcatStringOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_ConcatStringOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_ConcatStringOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_ConcatStringOp_Builder {
  fn as_dynamic_builders_concat_string_op_builder(Self) -> DynamicBuilders_ConcatStringOp_Builder
}

///|
pub impl IsDynamicBuilders_ConcatStringOp_Builder for DynamicBuilders_ConcatStringOp_Builder with fn as_dynamic_builders_concat_string_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with IsDynamicBuilders_ConcatStringOp_Builder::{
  as_dynamic_builders_concat_string_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicString_Builder for DynamicBuilders_ConcatStringOp_Builder with fn as_dynamic_builders_dynamic_string_builder(
  self,
) {
  DynamicBuilders_DynamicString_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with IsDynamicBuilders_DynamicString_Builder::{
  as_dynamic_builders_dynamic_string_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_ConcatStringOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_ConcatStringOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_concat_string_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConcatStringOp.Builder#Builder()>
pub fn DynamicBuilders_ConcatStringOp_Builder::new() -> DynamicBuilders_ConcatStringOp_Builder {
  let made = m_dynamic_builders_concat_string_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_ConcatStringOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConcatStringOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_concat_string_op_builder__set_input_lhs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder",
  b"setInputLhs", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;)Landroidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder;",
  false,
)

///|
/// Sets left hand side of the concatenation operation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConcatStringOp.Builder#setInputLhs(androidx.wear.protolayout.expression.DynamicBuilders.DynamicString)>
pub fn[T : IsDynamicBuilders_DynamicString] DynamicBuilders_ConcatStringOp_Builder::set_input_lhs(
  self : DynamicBuilders_ConcatStringOp_Builder,
  input_lhs : T,
) -> DynamicBuilders_ConcatStringOp_Builder {
  let value = m_dynamic_builders_concat_string_op_builder__set_input_lhs.invoke_obj_obj(
    self.0,
    input_lhs.as_dynamic_builders_dynamic_string().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConcatStringOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ConcatStringOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_concat_string_op_builder__set_input_rhs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder",
  b"setInputRhs", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;)Landroidx/wear/protolayout/expression/DynamicBuilders$ConcatStringOp$Builder;",
  false,
)

///|
/// Sets right hand side of the concatenation operation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.ConcatStringOp.Builder#setInputRhs(androidx.wear.protolayout.expression.DynamicBuilders.DynamicString)>
pub fn[T : IsDynamicBuilders_DynamicString] DynamicBuilders_ConcatStringOp_Builder::set_input_rhs(
  self : DynamicBuilders_ConcatStringOp_Builder,
  input_rhs : T,
) -> DynamicBuilders_ConcatStringOp_Builder {
  let value = m_dynamic_builders_concat_string_op_builder__set_input_rhs.invoke_obj_obj(
    self.0,
    input_rhs.as_dynamic_builders_dynamic_string().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_ConcatStringOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_ConcatStringOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_ConcatStringOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_ConcatStringOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
