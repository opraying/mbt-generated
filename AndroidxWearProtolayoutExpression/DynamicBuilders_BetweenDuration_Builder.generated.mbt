///|
/// Builder for `BetweenDuration`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.BetweenDuration.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$BetweenDuration$Builder
pub struct DynamicBuilders_BetweenDuration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_BetweenDuration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_BetweenDuration_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_BetweenDuration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_BetweenDuration_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_BetweenDuration_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_BetweenDuration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_BetweenDuration_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_BetweenDuration_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_BetweenDuration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_BetweenDuration_Builder {
  fn as_dynamic_builders_between_duration_builder(Self) -> DynamicBuilders_BetweenDuration_Builder
}

///|
pub impl IsDynamicBuilders_BetweenDuration_Builder for DynamicBuilders_BetweenDuration_Builder with fn as_dynamic_builders_between_duration_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with IsDynamicBuilders_BetweenDuration_Builder::{
  as_dynamic_builders_between_duration_builder,
}

///|
pub impl IsDynamicBuilders_DynamicDuration_Builder for DynamicBuilders_BetweenDuration_Builder with fn as_dynamic_builders_dynamic_duration_builder(
  self,
) {
  DynamicBuilders_DynamicDuration_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with IsDynamicBuilders_DynamicDuration_Builder::{
  as_dynamic_builders_dynamic_duration_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_BetweenDuration_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_BetweenDuration_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_between_duration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.BetweenDuration.Builder#Builder()>
pub fn DynamicBuilders_BetweenDuration_Builder::new() -> DynamicBuilders_BetweenDuration_Builder {
  let made = m_dynamic_builders_between_duration_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_BetweenDuration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_BetweenDuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_between_duration_builder__set_end_exclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder",
  b"setEndExclusive", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder;",
  false,
)

///|
/// Sets the time instant value marking the end of the duration.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.BetweenDuration.Builder#setEndExclusive(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_BetweenDuration_Builder::set_end_exclusive(
  self : DynamicBuilders_BetweenDuration_Builder,
  end_exclusive : T,
) -> DynamicBuilders_BetweenDuration_Builder {
  let value = m_dynamic_builders_between_duration_builder__set_end_exclusive.invoke_obj_obj(
    self.0,
    end_exclusive.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_BetweenDuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_BetweenDuration_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_between_duration_builder__set_start_inclusive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder",
  b"setStartInclusive", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$BetweenDuration$Builder;",
  false,
)

///|
/// Sets the time instant value marking the start of the duration.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.BetweenDuration.Builder#setStartInclusive(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_BetweenDuration_Builder::set_start_inclusive(
  self : DynamicBuilders_BetweenDuration_Builder,
  start_inclusive : T,
) -> DynamicBuilders_BetweenDuration_Builder {
  let value = m_dynamic_builders_between_duration_builder__set_start_inclusive.invoke_obj_obj(
    self.0,
    start_inclusive.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_BetweenDuration_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_BetweenDuration_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_BetweenDuration_Builder::cast(
  obj : T,
) -> DynamicBuilders_BetweenDuration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
