///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzad>
/// java: com.android.billingclient.api.zzad
pub struct Zzad {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzad with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzad with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzad with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzad")
}

///|
pub impl Eq for Zzad with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzad with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzad with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzad with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzad with Eq::{equal, not_equal}

///|
pub extend Zzad with Hash::{hash_combine, hash}

///|
pub extend Zzad with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzad with fn to_repr(self) {
  @debug.Repr::opaque_("Zzad", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzad with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzad {
  fn as_zzad(Self) -> Zzad
}

///|
pub impl IsZzad for Zzad with fn as_zzad(self) {
  self
}

///|
pub extend Zzad with IsZzad::{as_zzad}

///|
pub impl @JavaLang.IsObject for Zzad with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzad with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzad with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzad with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzad_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzad", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzad#call()>
pub fn Zzad::call(self : Zzad) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzad_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzad::cast(obj : T) -> Zzad? {
  @JniRuntime.cast(obj.as_jobject())
}
