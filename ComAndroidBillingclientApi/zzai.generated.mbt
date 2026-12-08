///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzai>
/// java: com.android.billingclient.api.zzai
pub struct Zzai {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzai with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzai with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzai with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzai")
}

///|
pub impl Eq for Zzai with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzai with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzai with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzai with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzai with Eq::{equal, not_equal}

///|
pub extend Zzai with Hash::{hash_combine, hash}

///|
pub extend Zzai with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzai with fn to_repr(self) {
  @debug.Repr::opaque_("Zzai", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzai with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzai {
  fn as_zzai(Self) -> Zzai
}

///|
pub impl IsZzai for Zzai with fn as_zzai(self) {
  self
}

///|
pub extend Zzai with IsZzai::{as_zzai}

///|
pub impl @JavaLang.IsObject for Zzai with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzai with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzai with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzai with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzai_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzai", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzai#call()>
pub fn Zzai::call(self : Zzai) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzai_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzai::cast(obj : T) -> Zzai? {
  @JniRuntime.cast(obj.as_jobject())
}
