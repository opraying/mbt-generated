///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzx>
/// java: com.android.billingclient.api.zzx
pub struct Zzx {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzx with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzx with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzx with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzx")
}

///|
pub impl Eq for Zzx with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzx with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzx with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzx with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzx with Eq::{equal, not_equal}

///|
pub extend Zzx with Hash::{hash_combine, hash}

///|
pub extend Zzx with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzx with fn to_repr(self) {
  @debug.Repr::opaque_("Zzx", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzx with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzx {
  fn as_zzx(Self) -> Zzx
}

///|
pub impl IsZzx for Zzx with fn as_zzx(self) {
  self
}

///|
pub extend Zzx with IsZzx::{as_zzx}

///|
pub impl @JavaLang.IsObject for Zzx with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzx with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzx with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzx with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzx_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzx", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzx#call()>
pub fn Zzx::call(self : Zzx) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzx_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzx::cast(obj : T) -> Zzx? {
  @JniRuntime.cast(obj.as_jobject())
}
