///|
/// Typed mapping of `PlatformDataKey` to `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues>
/// java: androidx.wear.protolayout.expression.PlatformDataValues
pub struct PlatformDataValues(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues with fn from_jobject(obj) {
  PlatformDataValues(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformDataValues with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/PlatformDataValues")
}

///|
pub impl Eq for PlatformDataValues with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformDataValues with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformDataValues with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformDataValues with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformDataValues with Eq::{equal, not_equal}

///|
pub extend PlatformDataValues with Hash::{hash_combine, hash}

///|
pub extend PlatformDataValues with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformDataValues with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformDataValues",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformDataValues with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformDataValues {
  fn as_platform_data_values(Self) -> PlatformDataValues
}

///|
pub impl IsPlatformDataValues for PlatformDataValues with fn as_platform_data_values(
  self,
) {
  self
}

///|
pub extend PlatformDataValues with IsPlatformDataValues::{
  as_platform_data_values,
}

///|
pub impl @JavaLang.IsObject for PlatformDataValues with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformDataValues with @JavaLang.IsObject::{as_object}

///|
let m_platform_data_values__all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues", b"getAll", b"()Ljava/util/Map;",
  false,
)

///|
/// Returns the key-value mapping.
/// signature: ()Ljava/util/Map<Landroidx/wear/protolayout/expression/PlatformDataKey<*>;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<*>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues#getAll()>
pub fn PlatformDataValues::all(
  self : PlatformDataValues,
) -> @JavaUtil.Map[
  PlatformDataKey[@JniRuntime.JObject],
  DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject],
] {
  let value = m_platform_data_values__all.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_platform_data_values__of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues", b"of", b"(Landroidx/wear/protolayout/expression/PlatformDataKey;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;)Landroidx/wear/protolayout/expression/PlatformDataValues;",
  true,
)

///|
/// Creates a `PlatformDataValues` from a single key/value pair.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>(Landroidx/wear/protolayout/expression/PlatformDataKey<TT;>;Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<TT;>;)Landroidx/wear/protolayout/expression/PlatformDataValues;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues#of(androidx.wear.protolayout.expression.PlatformDataKey,%20androidx.wear.protolayout.expression.DynamicDataBuilders.DynamicDataValue)>
pub fn[T0 : IsPlatformDataKey, T1 : IsDynamicDataBuilders_DynamicDataValue] PlatformDataValues::of(
  key : T0,
  value : T1,
) -> PlatformDataValues {
  let args = m_platform_data_values__of.borrow_args(2)
  let held0 = key.as_platform_data_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_dynamic_data_builders_dynamic_data_value().as_jobject()
  args.set_obj(1, held1)
  let value = m_platform_data_values__of.invoke_static_obj(args)
  m_platform_data_values__of.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformDataValues::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PlatformDataValues::from_jobject(obj)
  }
}

///|
let m_platform_data_values__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataValues", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataValues#toString()>
pub fn PlatformDataValues::to_string_(self : PlatformDataValues) -> String {
  let value = m_platform_data_values__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformDataValues::cast(
  obj : T,
) -> PlatformDataValues? {
  @JniRuntime.cast(obj.as_jobject())
}
