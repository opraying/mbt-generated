///|
/// Builder for `FloatToInt32Op`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatToInt32Op.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$FloatToInt32Op$Builder
pub struct DynamicBuilders_FloatToInt32Op_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatToInt32Op_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatToInt32Op_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_FloatToInt32Op_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_FloatToInt32Op_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_FloatToInt32Op_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_FloatToInt32Op_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_FloatToInt32Op_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_FloatToInt32Op_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_FloatToInt32Op_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_FloatToInt32Op_Builder {
  fn as_dynamic_builders_float_to_int32op_builder(Self) -> DynamicBuilders_FloatToInt32Op_Builder
}

///|
pub impl IsDynamicBuilders_FloatToInt32Op_Builder for DynamicBuilders_FloatToInt32Op_Builder with fn as_dynamic_builders_float_to_int32op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with IsDynamicBuilders_FloatToInt32Op_Builder::{
  as_dynamic_builders_float_to_int32op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_FloatToInt32Op_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_FloatToInt32Op_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_FloatToInt32Op_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_float_to_int32op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatToInt32Op.Builder#Builder()>
pub fn DynamicBuilders_FloatToInt32Op_Builder::new() -> DynamicBuilders_FloatToInt32Op_Builder {
  let made = m_dynamic_builders_float_to_int32op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_FloatToInt32Op_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatToInt32Op_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_float_to_int32op_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder;",
  false,
)

///|
/// Sets the float to round.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatToInt32Op.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_FloatToInt32Op_Builder::set_input(
  self : DynamicBuilders_FloatToInt32Op_Builder,
  input : T,
) -> DynamicBuilders_FloatToInt32Op_Builder {
  let value = m_dynamic_builders_float_to_int32op_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatToInt32Op_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatToInt32Op_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_float_to_int32op_builder__set_round_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder",
  b"setRoundMode", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$FloatToInt32Op$Builder;",
  false,
)

///|
/// Sets the rounding mode to use.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.FloatToInt32Op.Builder#setRoundMode(int)>
pub fn DynamicBuilders_FloatToInt32Op_Builder::set_round_mode(
  self : DynamicBuilders_FloatToInt32Op_Builder,
  round_mode : Int32,
) -> DynamicBuilders_FloatToInt32Op_Builder {
  let value = m_dynamic_builders_float_to_int32op_builder__set_round_mode.invoke_obj_i32(
    self.0,
    round_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_FloatToInt32Op_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_FloatToInt32Op_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_FloatToInt32Op_Builder::cast(
  obj : T,
) -> DynamicBuilders_FloatToInt32Op_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
