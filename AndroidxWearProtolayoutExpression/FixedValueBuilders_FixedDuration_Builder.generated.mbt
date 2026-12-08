///|
/// Builder for `FixedDuration`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedDuration.Builder>
/// java: androidx.wear.protolayout.expression.FixedValueBuilders$FixedDuration$Builder
pub struct FixedValueBuilders_FixedDuration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedDuration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedDuration_Builder with fn from_jobject(
  obj,
) {
  FixedValueBuilders_FixedDuration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FixedValueBuilders_FixedDuration_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedDuration$Builder",
  )
}

///|
pub impl Eq for FixedValueBuilders_FixedDuration_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FixedValueBuilders_FixedDuration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FixedValueBuilders_FixedDuration_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with Eq::{equal, not_equal}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FixedValueBuilders_FixedDuration_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FixedValueBuilders_FixedDuration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFixedValueBuilders_FixedDuration_Builder {
  fn as_fixed_value_builders_fixed_duration_builder(Self) -> FixedValueBuilders_FixedDuration_Builder
}

///|
pub impl IsFixedValueBuilders_FixedDuration_Builder for FixedValueBuilders_FixedDuration_Builder with fn as_fixed_value_builders_fixed_duration_builder(
  self,
) {
  self
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with IsFixedValueBuilders_FixedDuration_Builder::{
  as_fixed_value_builders_fixed_duration_builder,
}

///|
pub impl IsDynamicBuilders_DynamicDuration_Builder for FixedValueBuilders_FixedDuration_Builder with fn as_dynamic_builders_dynamic_duration_builder(
  self,
) {
  DynamicBuilders_DynamicDuration_Builder::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with IsDynamicBuilders_DynamicDuration_Builder::{
  as_dynamic_builders_dynamic_duration_builder,
}

///|
pub impl @JavaLang.IsObject for FixedValueBuilders_FixedDuration_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FixedValueBuilders_FixedDuration_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_fixed_value_builders_fixed_duration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedDuration$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedDuration.Builder#Builder()>
pub fn FixedValueBuilders_FixedDuration_Builder::new() -> FixedValueBuilders_FixedDuration_Builder {
  let made = m_fixed_value_builders_fixed_duration_builder__new.invoke_new_0()
  match made {
    Some(obj) => FixedValueBuilders_FixedDuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedDuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_fixed_value_builders_fixed_duration_builder__set_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/FixedValueBuilders$FixedDuration$Builder",
  b"setSeconds", b"(J)Landroidx/wear/protolayout/expression/FixedValueBuilders$FixedDuration$Builder;",
  false,
)

///|
/// Sets duration in seconds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/FixedValueBuilders.FixedDuration.Builder#setSeconds(long)>
pub fn FixedValueBuilders_FixedDuration_Builder::set_seconds(
  self : FixedValueBuilders_FixedDuration_Builder,
  seconds : Int64,
) -> FixedValueBuilders_FixedDuration_Builder {
  let value = m_fixed_value_builders_fixed_duration_builder__set_seconds.invoke_obj_i64(
    self.0,
    seconds,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      FixedValueBuilders_FixedDuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => FixedValueBuilders_FixedDuration_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FixedValueBuilders_FixedDuration_Builder::cast(
  obj : T,
) -> FixedValueBuilders_FixedDuration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
