///|
/// Builder for `PlatformTimeSource`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.PlatformTimeSource.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$PlatformTimeSource$Builder
pub struct DynamicBuilders_PlatformTimeSource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformTimeSource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformTimeSource_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_PlatformTimeSource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformTimeSource_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$PlatformTimeSource$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_PlatformTimeSource_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_PlatformTimeSource_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_PlatformTimeSource_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_PlatformTimeSource_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_PlatformTimeSource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_PlatformTimeSource_Builder {
  fn as_dynamic_builders_platform_time_source_builder(Self) -> DynamicBuilders_PlatformTimeSource_Builder
}

///|
pub impl IsDynamicBuilders_PlatformTimeSource_Builder for DynamicBuilders_PlatformTimeSource_Builder with fn as_dynamic_builders_platform_time_source_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with IsDynamicBuilders_PlatformTimeSource_Builder::{
  as_dynamic_builders_platform_time_source_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInstant_Builder for DynamicBuilders_PlatformTimeSource_Builder with fn as_dynamic_builders_dynamic_instant_builder(
  self,
) {
  DynamicBuilders_DynamicInstant_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with IsDynamicBuilders_DynamicInstant_Builder::{
  as_dynamic_builders_dynamic_instant_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_PlatformTimeSource_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_PlatformTimeSource_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_platform_time_source_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$PlatformTimeSource$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.PlatformTimeSource.Builder#Builder()>
pub fn DynamicBuilders_PlatformTimeSource_Builder::new() -> DynamicBuilders_PlatformTimeSource_Builder {
  let made = m_dynamic_builders_platform_time_source_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_PlatformTimeSource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_PlatformTimeSource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_PlatformTimeSource_Builder::cast(
  obj : T,
) -> DynamicBuilders_PlatformTimeSource_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
