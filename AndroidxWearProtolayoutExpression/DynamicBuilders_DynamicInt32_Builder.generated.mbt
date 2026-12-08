///|
/// Builder to create `DynamicInt32` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32$Builder
pub struct DynamicBuilders_DynamicInt32_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicInt32_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicInt32_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicInt32_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicInt32_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicInt32_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicInt32_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicInt32_Builder {
  fn as_dynamic_builders_dynamic_int32_builder(Self) -> DynamicBuilders_DynamicInt32_Builder
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_DynamicInt32_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicInt32_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInt32_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_int32_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$Builder", b"build",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32.Builder#build()>
pub fn DynamicBuilders_DynamicInt32_Builder::build(
  self : DynamicBuilders_DynamicInt32_Builder,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicInt32_Builder::cast(
  obj : T,
) -> DynamicBuilders_DynamicInt32_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32$Builder.build`.
pub fn DynamicBuilders_DynamicInt32_Builder::implement(
  build : () -> DynamicBuilders_DynamicInt32 raise?,
) -> DynamicBuilders_DynamicInt32_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$Builder",
    ],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  DynamicBuilders_DynamicInt32_Builder::from_jobject(__proxy)
}
