///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzay>
/// java: com.android.billingclient.api.zzay
pub struct Zzay {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzay with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzay with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzay with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzay")
}

///|
pub impl Eq for Zzay with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzay with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzay with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzay with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzay with Eq::{equal, not_equal}

///|
pub extend Zzay with Hash::{hash_combine, hash}

///|
pub extend Zzay with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzay with fn to_repr(self) {
  @debug.Repr::opaque_("Zzay", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzay with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzay {
  fn as_zzay(Self) -> Zzay
}

///|
pub impl IsZzay for Zzay with fn as_zzay(self) {
  self
}

///|
pub extend Zzay with IsZzay::{as_zzay}

///|
pub impl @JavaLang.IsObject for Zzay with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzay with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzay with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzay with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzay_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzay", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzay#call()>
pub fn Zzay::call(self : Zzay) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzay_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzay::cast(obj : T) -> Zzay? {
  @JniRuntime.cast(obj.as_jobject())
}
