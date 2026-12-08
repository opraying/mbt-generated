///|
/// Builder to create `DynamicString` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicString$Builder
pub struct DynamicBuilders_DynamicString_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicString_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_DynamicString_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicString_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicString_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicString_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicString_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicString_Builder with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicString_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicString_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicString_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicString_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicString_Builder {
  fn as_dynamic_builders_dynamic_string_builder(Self) -> DynamicBuilders_DynamicString_Builder
}

///|
pub impl IsDynamicBuilders_DynamicString_Builder for DynamicBuilders_DynamicString_Builder with fn as_dynamic_builders_dynamic_string_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicString_Builder with IsDynamicBuilders_DynamicString_Builder::{
  as_dynamic_builders_dynamic_string_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicString_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicString_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_dynamic_string_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString.Builder#build()>
pub fn DynamicBuilders_DynamicString_Builder::build(
  self : DynamicBuilders_DynamicString_Builder,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_string_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicString_Builder::cast(
  obj : T,
) -> DynamicBuilders_DynamicString_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicString$Builder.build`.
pub fn DynamicBuilders_DynamicString_Builder::implement(
  build : () -> DynamicBuilders_DynamicString raise?,
) -> DynamicBuilders_DynamicString_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString$Builder",
    ],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  DynamicBuilders_DynamicString_Builder::from_jobject(__proxy)
}
