///|
/// Represent a `DynamicDataKey` that references app/tile pushed state data.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>Landroidx/wear/protolayout/expression/DynamicDataKey<TT;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AppDataKey>
/// java: androidx.wear.protolayout.expression.AppDataKey
pub struct AppDataKey[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for AppDataKey[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for AppDataKey[T] with fn from_jobject(obj) {
  AppDataKey(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for AppDataKey[T] with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/AppDataKey")
}

///|
pub impl[T] Eq for AppDataKey[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for AppDataKey[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for AppDataKey[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppDataKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppDataKey with Eq::{equal, not_equal}

///|
pub extend AppDataKey with Hash::{hash_combine, hash}

///|
pub extend AppDataKey with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for AppDataKey[T] with fn to_repr(self) {
  @debug.Repr::opaque_("AppDataKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AppDataKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppDataKey {
  fn as_app_data_key(Self) -> AppDataKey[@JniRuntime.JObject]
}

///|
pub impl[T] IsAppDataKey for AppDataKey[T] with fn as_app_data_key(self) {
  AppDataKey::from_jobject(self.0)
}

///|
pub extend AppDataKey with IsAppDataKey::{as_app_data_key}

///|
pub impl[T] IsDynamicDataKey for AppDataKey[T] with fn as_dynamic_data_key(self) {
  DynamicDataKey::from_jobject(self.0)
}

///|
pub extend AppDataKey with IsDynamicDataKey::{as_dynamic_data_key}

///|
pub impl[T] @JavaLang.IsObject for AppDataKey[T] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppDataKey with @JavaLang.IsObject::{as_object}

///|
let m_app_data_key__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AppDataKey", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Create a `AppDataKey` with the specified key.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AppDataKey#AppDataKey(java.lang.String)>
pub fn[T] AppDataKey::new(key : String) -> AppDataKey[T] {
  let args = m_app_data_key__new.borrow_args(1)
  args.set_string(0, key)
  let made = m_app_data_key__new.invoke_new(args)
  args.drop_locals()
  m_app_data_key__new.release_args()
  match made {
    Some(obj) => AppDataKey::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppDataKey::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] AppDataKey::cast(
  obj : W,
) -> AppDataKey[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the key that references the dynamic data source
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getKey()>
pub fn[T] AppDataKey::key(self : AppDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.key()
}

///|
/// Gets the namespace of the key for the dynamic data source.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#getNamespace()>
pub fn[T] AppDataKey::get_namespace(self : AppDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.get_namespace()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] AppDataKey::equals(
  self : AppDataKey[T],
  other : W?,
) -> Bool {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#hashCode()>
pub fn[T] AppDataKey::hash_code(self : AppDataKey[T]) -> Int32 {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataKey#toString()>
pub fn[T] AppDataKey::to_string_(self : AppDataKey[T]) -> String {
  let super_ : DynamicDataKey[T] = DynamicDataKey::from_jobject(self.0)
  super_.to_string_()
}
