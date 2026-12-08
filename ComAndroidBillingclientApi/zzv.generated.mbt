///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzv>
/// java: com.android.billingclient.api.zzv
pub struct Zzv {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzv with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzv with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzv with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzv")
}

///|
pub impl Eq for Zzv with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzv with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzv with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzv with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzv with Eq::{equal, not_equal}

///|
pub extend Zzv with Hash::{hash_combine, hash}

///|
pub extend Zzv with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzv with fn to_repr(self) {
  @debug.Repr::opaque_("Zzv", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzv with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzv {
  fn as_zzv(Self) -> Zzv
}

///|
pub impl IsZzv for Zzv with fn as_zzv(self) {
  self
}

///|
pub extend Zzv with IsZzv::{as_zzv}

///|
pub impl @JavaLang.IsObject for Zzv with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzv with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzv with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzv with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzv_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzv", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzv#call()>
pub fn Zzv::call(self : Zzv) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzv_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzv::cast(obj : T) -> Zzv? {
  @JniRuntime.cast(obj.as_jobject())
}
