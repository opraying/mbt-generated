///|
/// Builder for `PlatformInt32Source`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.PlatformInt32Source.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$PlatformInt32Source$Builder
pub struct DynamicBuilders_PlatformInt32Source_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformInt32Source_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformInt32Source_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_PlatformInt32Source_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_PlatformInt32Source_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$PlatformInt32Source$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_PlatformInt32Source_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_PlatformInt32Source_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_PlatformInt32Source_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_PlatformInt32Source_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_PlatformInt32Source_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_PlatformInt32Source_Builder {
  fn as_dynamic_builders_platform_int32source_builder(Self) -> DynamicBuilders_PlatformInt32Source_Builder
}

///|
pub impl IsDynamicBuilders_PlatformInt32Source_Builder for DynamicBuilders_PlatformInt32Source_Builder with fn as_dynamic_builders_platform_int32source_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with IsDynamicBuilders_PlatformInt32Source_Builder::{
  as_dynamic_builders_platform_int32source_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_PlatformInt32Source_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_PlatformInt32Source_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_PlatformInt32Source_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_platform_int32source_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$PlatformInt32Source$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.PlatformInt32Source.Builder#Builder()>
pub fn DynamicBuilders_PlatformInt32Source_Builder::new() -> DynamicBuilders_PlatformInt32Source_Builder {
  let made = m_dynamic_builders_platform_int32source_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_PlatformInt32Source_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_PlatformInt32Source_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_platform_int32source_builder__set_source_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$PlatformInt32Source$Builder",
  b"setSourceType", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$PlatformInt32Source$Builder;",
  false,
)

///|
/// Sets the source to load data from.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.PlatformInt32Source.Builder#setSourceType(int)>
pub fn DynamicBuilders_PlatformInt32Source_Builder::set_source_type(
  self : DynamicBuilders_PlatformInt32Source_Builder,
  source_type : Int32,
) -> DynamicBuilders_PlatformInt32Source_Builder {
  let value = m_dynamic_builders_platform_int32source_builder__set_source_type.invoke_obj_i32(
    self.0,
    source_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_PlatformInt32Source_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_PlatformInt32Source_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_PlatformInt32Source_Builder::cast(
  obj : T,
) -> DynamicBuilders_PlatformInt32Source_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
