///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzap>
/// java: com.android.billingclient.api.zzap
pub struct Zzap {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzap with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzap with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzap with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzap")
}

///|
pub impl Eq for Zzap with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzap with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzap with Eq::{equal, not_equal}

///|
pub extend Zzap with Hash::{hash_combine, hash}

///|
pub extend Zzap with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzap with fn to_repr(self) {
  @debug.Repr::opaque_("Zzap", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzap with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzap {
  fn as_zzap(Self) -> Zzap
}

///|
pub impl IsZzap for Zzap with fn as_zzap(self) {
  self
}

///|
pub extend Zzap with IsZzap::{as_zzap}

///|
pub impl @JavaLang.IsObject for Zzap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzap with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzap with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzap with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzap_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzap", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzap#call()>
pub fn Zzap::call(self : Zzap) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzap_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzap::cast(obj : T) -> Zzap? {
  @JniRuntime.cast(obj.as_jobject())
}
