///|
/// Builder to create `DynamicDataValue` objects.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue.Builder>
/// java: androidx.wear.protolayout.expression.DynamicDataBuilders$DynamicDataValue$Builder
pub struct DynamicDataBuilders_DynamicDataValue_Builder[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue_Builder[
  T,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue_Builder[
  T,
] with fn from_jobject(obj) {
  DynamicDataBuilders_DynamicDataValue_Builder(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue_Builder[
  T,
] with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue$Builder",
  )
}

///|
pub impl[T] Eq for DynamicDataBuilders_DynamicDataValue_Builder[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DynamicDataBuilders_DynamicDataValue_Builder[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DynamicDataBuilders_DynamicDataValue_Builder[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with Show::{
  output,
  to_string,
}

///|
pub impl[T] @debug.Debug for DynamicDataBuilders_DynamicDataValue_Builder[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicDataBuilders_DynamicDataValue_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicDataBuilders_DynamicDataValue_Builder {
  fn as_dynamic_data_builders_dynamic_data_value_builder(Self) -> DynamicDataBuilders_DynamicDataValue_Builder[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsDynamicDataBuilders_DynamicDataValue_Builder for DynamicDataBuilders_DynamicDataValue_Builder[
  T,
] with fn as_dynamic_data_builders_dynamic_data_value_builder(self) {
  DynamicDataBuilders_DynamicDataValue_Builder::from_jobject(self.0)
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with IsDynamicDataBuilders_DynamicDataValue_Builder::{
  as_dynamic_data_builders_dynamic_data_value_builder,
}

///|
pub impl[T] @JavaLang.IsObject for DynamicDataBuilders_DynamicDataValue_Builder[
  T,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicDataBuilders_DynamicDataValue_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_data_builders_dynamic_data_value_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// signature: ()Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue.Builder#build()>
pub fn[T] DynamicDataBuilders_DynamicDataValue_Builder::build(
  self : DynamicDataBuilders_DynamicDataValue_Builder[T],
) -> DynamicDataBuilders_DynamicDataValue[T] {
  let value = m_dynamic_data_builders_dynamic_data_value_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DynamicDataBuilders_DynamicDataValue_Builder::cast(
  obj : W,
) -> DynamicDataBuilders_DynamicDataValue_Builder[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicDataBuilders$DynamicDataValue$Builder.build`.
pub fn[T] DynamicDataBuilders_DynamicDataValue_Builder::implement(
  build : () -> DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject] raise?,
) -> DynamicDataBuilders_DynamicDataValue_Builder[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue$Builder",
    ],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  DynamicDataBuilders_DynamicDataValue_Builder::from_jobject(__proxy)
}
