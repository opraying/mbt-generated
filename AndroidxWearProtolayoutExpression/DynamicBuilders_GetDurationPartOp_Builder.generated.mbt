///|
/// Builder for `GetDurationPartOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetDurationPartOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$GetDurationPartOp$Builder
pub struct DynamicBuilders_GetDurationPartOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetDurationPartOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetDurationPartOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_GetDurationPartOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetDurationPartOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_GetDurationPartOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_GetDurationPartOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_GetDurationPartOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_GetDurationPartOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_GetDurationPartOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_GetDurationPartOp_Builder {
  fn as_dynamic_builders_get_duration_part_op_builder(Self) -> DynamicBuilders_GetDurationPartOp_Builder
}

///|
pub impl IsDynamicBuilders_GetDurationPartOp_Builder for DynamicBuilders_GetDurationPartOp_Builder with fn as_dynamic_builders_get_duration_part_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with IsDynamicBuilders_GetDurationPartOp_Builder::{
  as_dynamic_builders_get_duration_part_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_GetDurationPartOp_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_GetDurationPartOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_GetDurationPartOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_get_duration_part_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetDurationPartOp.Builder#Builder()>
pub fn DynamicBuilders_GetDurationPartOp_Builder::new() -> DynamicBuilders_GetDurationPartOp_Builder {
  let made = m_dynamic_builders_get_duration_part_op_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_GetDurationPartOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_GetDurationPartOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_get_duration_part_op_builder__set_duration_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder",
  b"setDurationPart", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder;",
  false,
)

///|
/// Sets the duration part to retrieve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetDurationPartOp.Builder#setDurationPart(int)>
pub fn DynamicBuilders_GetDurationPartOp_Builder::set_duration_part(
  self : DynamicBuilders_GetDurationPartOp_Builder,
  duration_part : Int32,
) -> DynamicBuilders_GetDurationPartOp_Builder {
  let value = m_dynamic_builders_get_duration_part_op_builder__set_duration_part.invoke_obj_i32(
    self.0,
    duration_part,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_GetDurationPartOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_GetDurationPartOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_get_duration_part_op_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;)Landroidx/wear/protolayout/expression/DynamicBuilders$GetDurationPartOp$Builder;",
  false,
)

///|
/// Sets the duration input.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetDurationPartOp.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicDuration)>
pub fn[T : IsDynamicBuilders_DynamicDuration] DynamicBuilders_GetDurationPartOp_Builder::set_input(
  self : DynamicBuilders_GetDurationPartOp_Builder,
  input : T,
) -> DynamicBuilders_GetDurationPartOp_Builder {
  let value = m_dynamic_builders_get_duration_part_op_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_GetDurationPartOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_GetDurationPartOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_GetDurationPartOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_GetDurationPartOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
