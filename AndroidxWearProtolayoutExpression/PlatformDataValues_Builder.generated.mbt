///|
/// Builder for `PlatformDataValues`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues.Builder>
/// java: androidx.wear.protolayout.expression.PlatformDataValues$Builder
pub struct PlatformDataValues_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues_Builder with fn from_jobject(
  obj,
) {
  PlatformDataValues_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/PlatformDataValues$Builder")
}

///|
pub impl Eq for PlatformDataValues_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformDataValues_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformDataValues_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformDataValues_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformDataValues_Builder with Eq::{equal, not_equal}

///|
pub extend PlatformDataValues_Builder with Hash::{hash_combine, hash}

///|
pub extend PlatformDataValues_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformDataValues_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformDataValues_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformDataValues_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformDataValues_Builder {
  fn as_platform_data_values_builder(Self) -> PlatformDataValues_Builder
}

///|
pub impl IsPlatformDataValues_Builder for PlatformDataValues_Builder with fn as_platform_data_values_builder(
  self,
) {
  self
}

///|
pub extend PlatformDataValues_Builder with IsPlatformDataValues_Builder::{
  as_platform_data_values_builder,
}

///|
pub impl @JavaLang.IsObject for PlatformDataValues_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformDataValues_Builder with @JavaLang.IsObject::{as_object}

///|
let m_platform_data_values_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues$Builder", b"build", b"()Landroidx/wear/protolayout/expression/PlatformDataValues;",
  false,
)

///|
/// Builds the `PlatformDataValues`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues.Builder#build()>
pub fn PlatformDataValues_Builder::build(
  self : PlatformDataValues_Builder,
) -> PlatformDataValues {
  let value = m_platform_data_values_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformDataValues::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataValues::from_jobject(obj)
  }
}

///|
let m_platform_data_values_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues$Builder", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues.Builder#Builder()>
pub fn PlatformDataValues_Builder::new() -> PlatformDataValues_Builder {
  let made = m_platform_data_values_builder__new.invoke_new_0()
  match made {
    Some(obj) => PlatformDataValues_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlatformDataValues_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_platform_data_values_builder__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues$Builder", b"put", b"(Landroidx/wear/protolayout/expression/PlatformDataKey;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;)Landroidx/wear/protolayout/expression/PlatformDataValues$Builder;",
  false,
)

///|
/// Puts a key/value pair.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>(Landroidx/wear/protolayout/expression/PlatformDataKey<TT;>;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<TT;>;)Landroidx/wear/protolayout/expression/PlatformDataValues$Builder;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues.Builder#put(androidx.wear.protolayout.expression.PlatformDataKey,%20androidx.wear.protolayout.expression.DynamicDataBuilders.DynamicDataValue)>
pub fn[T0 : IsPlatformDataKey, T1 : IsDynamicDataBuilders_DynamicDataValue] PlatformDataValues_Builder::put(
  self : PlatformDataValues_Builder,
  key : T0,
  value : T1,
) -> PlatformDataValues_Builder {
  let value = m_platform_data_values_builder__put.invoke_obj_obj_obj(
    self.0,
    key.as_platform_data_key().as_jobject(),
    value.as_dynamic_data_builders_dynamic_data_value().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformDataValues_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataValues_Builder::from_jobject(obj)
  }
}

///|
let m_platform_data_values_builder__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues$Builder", b"putAll",
  b"(Landroidx/wear/protolayout/expression/PlatformDataValues;)Landroidx/wear/protolayout/expression/PlatformDataValues$Builder;",
  false,
)

///|
/// Puts all values from another `PlatformDataValues`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues.Builder#putAll(androidx.wear.protolayout.expression.PlatformDataValues)>
pub fn[T : IsPlatformDataValues] PlatformDataValues_Builder::put_all(
  self : PlatformDataValues_Builder,
  other : T,
) -> PlatformDataValues_Builder {
  let value = m_platform_data_values_builder__put_all.invoke_obj_obj(
    self.0,
    other.as_platform_data_values().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformDataValues_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataValues_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformDataValues_Builder::cast(
  obj : T,
) -> PlatformDataValues_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
