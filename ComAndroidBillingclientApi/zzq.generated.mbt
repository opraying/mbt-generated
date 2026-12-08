///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzq>
/// java: com.android.billingclient.api.zzq
pub struct Zzq {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzq with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzq with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzq with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzq")
}

///|
pub impl Eq for Zzq with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzq with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzq with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzq with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzq with Eq::{equal, not_equal}

///|
pub extend Zzq with Hash::{hash_combine, hash}

///|
pub extend Zzq with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzq with fn to_repr(self) {
  @debug.Repr::opaque_("Zzq", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzq with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzq {
  fn as_zzq(Self) -> Zzq
}

///|
pub impl IsZzq for Zzq with fn as_zzq(self) {
  self
}

///|
pub extend Zzq with IsZzq::{as_zzq}

///|
pub impl @JavaLang.IsObject for Zzq with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzq with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzq with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzq with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzq_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzq", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzq#call()>
pub fn Zzq::call(self : Zzq) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzq_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzq::cast(obj : T) -> Zzq? {
  @JniRuntime.cast(obj.as_jobject())
}
