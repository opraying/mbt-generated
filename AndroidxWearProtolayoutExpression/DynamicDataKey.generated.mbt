///|
/// Represent a key that references a dynamic value source, such as state pushed by app/tile or real-time data from the platform.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey>
/// java: androidx.wear.protolayout.expression.DynamicDataKey
pub struct DynamicDataKey[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataKey[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataKey[T] with fn from_jobject(
  obj,
) {
  DynamicDataKey(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataKey[T] with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicDataKey")
}

///|
pub impl[T] Eq for DynamicDataKey[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DynamicDataKey[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DynamicDataKey[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataKey with Eq::{equal, not_equal}

///|
pub extend DynamicDataKey with Hash::{hash_combine, hash}

///|
pub extend DynamicDataKey with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DynamicDataKey[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicDataKey",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicDataKey {
  fn as_dynamic_data_key(Self) -> DynamicDataKey[@JniRuntime.JObject]
}

///|
pub impl[T] IsDynamicDataKey for DynamicDataKey[T] with fn as_dynamic_data_key(
  self,
) {
  DynamicDataKey::from_jobject(self.0)
}

///|
pub extend DynamicDataKey with IsDynamicDataKey::{as_dynamic_data_key}

///|
pub impl[T] @JavaLang.IsObject for DynamicDataKey[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicDataKey with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_data_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataKey", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] DynamicDataKey::equals(
  self : DynamicDataKey[T],
  other : W?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_dynamic_data_key__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_dynamic_data_key__get_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataKey", b"getNamespace", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the namespace of the key for the dynamic data source.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getNamespace()>
pub fn[T] DynamicDataKey::get_namespace(self : DynamicDataKey[T]) -> String {
  let value = m_dynamic_data_key__get_namespace.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_dynamic_data_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataKey", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#hashCode()>
pub fn[T] DynamicDataKey::hash_code(self : DynamicDataKey[T]) -> Int32 {
  let value = m_dynamic_data_key__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_dynamic_data_key__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataKey", b"getKey", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the key that references the dynamic data source
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getKey()>
pub fn[T] DynamicDataKey::key(self : DynamicDataKey[T]) -> String {
  let value = m_dynamic_data_key__key.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_dynamic_data_key__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataKey", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#toString()>
pub fn[T] DynamicDataKey::to_string_(self : DynamicDataKey[T]) -> String {
  let value = m_dynamic_data_key__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DynamicDataKey::cast(
  obj : W,
) -> DynamicDataKey[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
