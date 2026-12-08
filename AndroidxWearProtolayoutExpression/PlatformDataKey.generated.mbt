///|
/// Represent a `DynamicDataKey` that references real-time data from the platform.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>Landroidx/wear/protolayout/expression/DynamicDataKey<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataKey>
/// java: androidx.wear.protolayout.expression.PlatformDataKey
pub struct PlatformDataKey[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for PlatformDataKey[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for PlatformDataKey[T] with fn from_jobject(
  obj,
) {
  PlatformDataKey(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for PlatformDataKey[T] with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/PlatformDataKey")
}

///|
pub impl[T] Eq for PlatformDataKey[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for PlatformDataKey[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for PlatformDataKey[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformDataKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformDataKey with Eq::{equal, not_equal}

///|
pub extend PlatformDataKey with Hash::{hash_combine, hash}

///|
pub extend PlatformDataKey with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for PlatformDataKey[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformDataKey",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformDataKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformDataKey {
  fn as_platform_data_key(Self) -> PlatformDataKey[@JniRuntime.JObject]
}

///|
pub impl[T] IsPlatformDataKey for PlatformDataKey[T] with fn as_platform_data_key(
  self,
) {
  PlatformDataKey::from_jobject(self.0)
}

///|
pub extend PlatformDataKey with IsPlatformDataKey::{as_platform_data_key}

///|
pub impl[T] IsDynamicDataKey for PlatformDataKey[T] with fn as_dynamic_data_key(
  self,
) {
  DynamicDataKey::from_jobject(self.0)
}

///|
pub extend PlatformDataKey with IsDynamicDataKey::{as_dynamic_data_key}

///|
pub impl[T] @JavaLang.IsObject for PlatformDataKey[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformDataKey with @JavaLang.IsObject::{as_object}

///|
let m_platform_data_key__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataKey", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Create a `PlatformDataKey` with the specified key in the reserved namespace.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataKey#PlatformDataKey(java.lang.String)>
pub fn[T] PlatformDataKey::new(key : String) -> PlatformDataKey[T] {
  let args = m_platform_data_key__new.borrow_args(1)
  args.set_string(0, key)
  let made = m_platform_data_key__new.invoke_new(args)
  args.drop_locals()
  m_platform_data_key__new.release_args()
  match made {
    Some(obj) => PlatformDataKey::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_platform_data_key__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformDataKey", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Create a `PlatformDataKey` with the specified key in the given namespace.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformDataKey#PlatformDataKey(java.lang.String,%20java.lang.String)>
pub fn[T] PlatformDataKey::new_string(
  namespace_ : String,
  key : String,
) -> PlatformDataKey[T] {
  let args = m_platform_data_key__new_string.borrow_args(2)
  args.set_string(0, namespace_)
  args.set_string(1, key)
  let made = m_platform_data_key__new_string.invoke_new(args)
  args.drop_locals()
  m_platform_data_key__new_string.release_args()
  match made {
    Some(obj) => PlatformDataKey::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PlatformDataKey::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] PlatformDataKey::cast(
  obj : W,
) -> PlatformDataKey[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the key that references the dynamic data source
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getKey()>
pub fn[T] PlatformDataKey::key(self : PlatformDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.key()
}

///|
/// Gets the namespace of the key for the dynamic data source.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getNamespace()>
pub fn[T] PlatformDataKey::get_namespace(self : PlatformDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.get_namespace()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] PlatformDataKey::equals(
  self : PlatformDataKey[T],
  other : W?,
) -> Bool {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#hashCode()>
pub fn[T] PlatformDataKey::hash_code(self : PlatformDataKey[T]) -> Int32 {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#toString()>
pub fn[T] PlatformDataKey::to_string_(self : PlatformDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.to_string_()
}
