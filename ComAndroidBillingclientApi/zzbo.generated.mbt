///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbo>
/// java: com.android.billingclient.api.zzbo
pub struct Zzbo {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbo with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbo with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbo with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbo")
}

///|
pub impl Eq for Zzbo with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbo with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbo with Eq::{equal, not_equal}

///|
pub extend Zzbo with Hash::{hash_combine, hash}

///|
pub extend Zzbo with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbo with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbo", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbo with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbo {
  fn as_zzbo(Self) -> Zzbo
}

///|
pub impl IsZzbo for Zzbo with fn as_zzbo(self) {
  self
}

///|
pub extend Zzbo with IsZzbo::{as_zzbo}

///|
pub impl @JavaLang.IsObject for Zzbo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbo with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzbo with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzbo with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzbo_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbo", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbo#call()>
pub fn Zzbo::call(self : Zzbo) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzbo_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbo::cast(obj : T) -> Zzbo? {
  @JniRuntime.cast(obj.as_jobject())
}
