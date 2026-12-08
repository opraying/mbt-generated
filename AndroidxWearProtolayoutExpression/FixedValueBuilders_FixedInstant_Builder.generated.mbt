///|
/// Builder for `FixedInstant`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedInstant.Builder>
/// java: androidx.wear.protolayout.expression.FixedValueBuilders$FixedInstant$Builder
pub struct FixedValueBuilders_FixedInstant_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedInstant_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedInstant_Builder with fn from_jobject(
  obj,
) {
  FixedValueBuilders_FixedInstant_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedInstant_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedInstant$Builder",
  )
}

///|
pub impl Eq for FixedValueBuilders_FixedInstant_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FixedValueBuilders_FixedInstant_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedValueBuilders_FixedInstant_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with Eq::{equal, not_equal}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FixedValueBuilders_FixedInstant_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FixedValueBuilders_FixedInstant_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedValueBuilders_FixedInstant_Builder {
  fn as_fixed_value_builders_fixed_instant_builder(Self) -> FixedValueBuilders_FixedInstant_Builder
}

///|
pub impl IsFixedValueBuilders_FixedInstant_Builder for FixedValueBuilders_FixedInstant_Builder with fn as_fixed_value_builders_fixed_instant_builder(
  self,
) {
  self
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with IsFixedValueBuilders_FixedInstant_Builder::{
  as_fixed_value_builders_fixed_instant_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInstant_Builder for FixedValueBuilders_FixedInstant_Builder with fn as_dynamic_builders_dynamic_instant_builder(
  self,
) {
  DynamicBuilders_DynamicInstant_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with IsDynamicBuilders_DynamicInstant_Builder::{
  as_dynamic_builders_dynamic_instant_builder,
}

///|
pub impl @JavaLang.IsObject for FixedValueBuilders_FixedInstant_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedInstant_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fixed_value_builders_fixed_instant_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedInstant$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedInstant.Builder#Builder()>
pub fn FixedValueBuilders_FixedInstant_Builder::new() -> FixedValueBuilders_FixedInstant_Builder {
  let made = m_fixed_value_builders_fixed_instant_builder__new.invoke_new_0()
  match made {
    Some(obj) => FixedValueBuilders_FixedInstant_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedInstant_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fixed_value_builders_fixed_instant_builder__set_epoch_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedInstant$Builder",
  b"setEpochSeconds", b"(J)Landroidx/wear/protolayout/expression/FixedValueBuilders$FixedInstant$Builder;",
  false,
)

///|
/// Sets the number of seconds that have elapsed since 00:00:00 UTC on 1 January 1970.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedInstant.Builder#setEpochSeconds(long)>
pub fn FixedValueBuilders_FixedInstant_Builder::set_epoch_seconds(
  self : FixedValueBuilders_FixedInstant_Builder,
  epoch_seconds : Int64,
) -> FixedValueBuilders_FixedInstant_Builder {
  let value = m_fixed_value_builders_fixed_instant_builder__set_epoch_seconds.invoke_obj_i64(
    self.0,
    epoch_seconds,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedInstant_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => FixedValueBuilders_FixedInstant_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FixedValueBuilders_FixedInstant_Builder::cast(
  obj : T,
) -> FixedValueBuilders_FixedInstant_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
