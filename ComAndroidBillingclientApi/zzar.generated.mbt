///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzar>
/// java: com.android.billingclient.api.zzar
pub struct Zzar {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzar with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzar with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzar with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzar")
}

///|
pub impl Eq for Zzar with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzar with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzar with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzar with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzar with Eq::{equal, not_equal}

///|
pub extend Zzar with Hash::{hash_combine, hash}

///|
pub extend Zzar with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzar with fn to_repr(self) {
  @debug.Repr::opaque_("Zzar", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzar with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzar {
  fn as_zzar(Self) -> Zzar
}

///|
pub impl IsZzar for Zzar with fn as_zzar(self) {
  self
}

///|
pub extend Zzar with IsZzar::{as_zzar}

///|
pub impl @JavaLang.IsObject for Zzar with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzar with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzar with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzar with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzar_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzar", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzar#call()>
pub fn Zzar::call(self : Zzar) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzar_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzar::cast(obj : T) -> Zzar? {
  @JniRuntime.cast(obj.as_jobject())
}
