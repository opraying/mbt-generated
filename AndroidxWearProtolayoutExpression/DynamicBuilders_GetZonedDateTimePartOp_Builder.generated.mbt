///|
/// Builder for `GetZonedDateTimePartOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetZonedDateTimePartOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$GetZonedDateTimePartOp$Builder
pub struct DynamicBuilders_GetZonedDateTimePartOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_GetZonedDateTimePartOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$GetZonedDateTimePartOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_GetZonedDateTimePartOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_GetZonedDateTimePartOp_Builder {
  fn as_dynamic_builders_get_zoned_date_time_part_op_builder(Self) -> DynamicBuilders_GetZonedDateTimePartOp_Builder
}

///|
pub impl IsDynamicBuilders_GetZonedDateTimePartOp_Builder for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn as_dynamic_builders_get_zoned_date_time_part_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with IsDynamicBuilders_GetZonedDateTimePartOp_Builder::{
  as_dynamic_builders_get_zoned_date_time_part_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_GetZonedDateTimePartOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_GetZonedDateTimePartOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_get_zoned_date_time_part_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$GetZonedDateTimePartOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetZonedDateTimePartOp.Builder#Builder()>
pub fn DynamicBuilders_GetZonedDateTimePartOp_Builder::new() -> DynamicBuilders_GetZonedDateTimePartOp_Builder {
  let made = m_dynamic_builders_get_zoned_date_time_part_op_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_GetZonedDateTimePartOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_GetZonedDateTimePartOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_get_zoned_date_time_part_op_builder__set_part_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$GetZonedDateTimePartOp$Builder",
  b"setPartType", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$GetZonedDateTimePartOp$Builder;",
  false,
)

///|
/// Sets the date-time part to retrieve.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.GetZonedDateTimePartOp.Builder#setPartType(int)>
pub fn DynamicBuilders_GetZonedDateTimePartOp_Builder::set_part_type(
  self : DynamicBuilders_GetZonedDateTimePartOp_Builder,
  part_type : Int32,
) -> DynamicBuilders_GetZonedDateTimePartOp_Builder {
  let value = m_dynamic_builders_get_zoned_date_time_part_op_builder__set_part_type.invoke_obj_i32(
    self.0,
    part_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_GetZonedDateTimePartOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_GetZonedDateTimePartOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_GetZonedDateTimePartOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_GetZonedDateTimePartOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
