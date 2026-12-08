///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaa>
/// java: com.android.billingclient.api.zzaa
pub struct Zzaa {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzaa with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzaa with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzaa with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzaa")
}

///|
pub impl Eq for Zzaa with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzaa with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzaa with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzaa with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzaa with Eq::{equal, not_equal}

///|
pub extend Zzaa with Hash::{hash_combine, hash}

///|
pub extend Zzaa with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzaa with fn to_repr(self) {
  @debug.Repr::opaque_("Zzaa", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzaa with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzaa {
  fn as_zzaa(Self) -> Zzaa
}

///|
pub impl IsZzaa for Zzaa with fn as_zzaa(self) {
  self
}

///|
pub extend Zzaa with IsZzaa::{as_zzaa}

///|
pub impl @JavaLang.IsObject for Zzaa with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzaa with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzaa with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzaa with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzaa_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzaa", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzaa#call()>
pub fn Zzaa::call(self : Zzaa) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzaa_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzaa::cast(obj : T) -> Zzaa? {
  @JniRuntime.cast(obj.as_jobject())
}
