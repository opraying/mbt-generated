///|
/// Builder for `InstantToZonedDateTimeOp`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.InstantToZonedDateTimeOp.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$InstantToZonedDateTimeOp$Builder
pub struct DynamicBuilders_InstantToZonedDateTimeOp_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_InstantToZonedDateTimeOp_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_InstantToZonedDateTimeOp_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_InstantToZonedDateTimeOp_Builder {
  fn as_dynamic_builders_instant_to_zoned_date_time_op_builder(Self) -> DynamicBuilders_InstantToZonedDateTimeOp_Builder
}

///|
pub impl IsDynamicBuilders_InstantToZonedDateTimeOp_Builder for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn as_dynamic_builders_instant_to_zoned_date_time_op_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with IsDynamicBuilders_InstantToZonedDateTimeOp_Builder::{
  as_dynamic_builders_instant_to_zoned_date_time_op_builder,
}

///|
pub impl IsDynamicBuilders_DynamicZonedDateTime_Builder for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn as_dynamic_builders_dynamic_zoned_date_time_builder(
  self,
) {
  DynamicBuilders_DynamicZonedDateTime_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with IsDynamicBuilders_DynamicZonedDateTime_Builder::{
  as_dynamic_builders_dynamic_zoned_date_time_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_InstantToZonedDateTimeOp_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_InstantToZonedDateTimeOp_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_instant_to_zoned_date_time_op_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.InstantToZonedDateTimeOp.Builder#Builder()>
pub fn DynamicBuilders_InstantToZonedDateTimeOp_Builder::new() -> DynamicBuilders_InstantToZonedDateTimeOp_Builder {
  let made = m_dynamic_builders_instant_to_zoned_date_time_op_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder",
  b"setInstant", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder;",
  false,
)

///|
/// Sets the instant to convert.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.InstantToZonedDateTimeOp.Builder#setInstant(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_InstantToZonedDateTimeOp_Builder::set_instant(
  self : DynamicBuilders_InstantToZonedDateTimeOp_Builder,
  instant : T,
) -> DynamicBuilders_InstantToZonedDateTimeOp_Builder {
  let value = m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_instant.invoke_obj_obj(
    self.0,
    instant.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_zone_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder",
  b"setZoneId", b"(Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicBuilders$InstantToZonedDateTimeOp$Builder;",
  false,
)

///|
/// Sets the ZoneId following the time-zone ID format used by java `ZoneId`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.InstantToZonedDateTimeOp.Builder#setZoneId(java.lang.String)>
pub fn DynamicBuilders_InstantToZonedDateTimeOp_Builder::set_zone_id(
  self : DynamicBuilders_InstantToZonedDateTimeOp_Builder,
  zone_id : String,
) -> DynamicBuilders_InstantToZonedDateTimeOp_Builder {
  let args = m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_zone_id.borrow_args(
    1,
  )
  args.set_string(0, zone_id)
  let value = m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_zone_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_dynamic_builders_instant_to_zoned_date_time_op_builder__set_zone_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_InstantToZonedDateTimeOp_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_InstantToZonedDateTimeOp_Builder::cast(
  obj : T,
) -> DynamicBuilders_InstantToZonedDateTimeOp_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
