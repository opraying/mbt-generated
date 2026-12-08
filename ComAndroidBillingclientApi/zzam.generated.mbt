///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzam>
/// java: com.android.billingclient.api.zzam
pub struct Zzam {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzam with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzam with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzam with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzam")
}

///|
pub impl Eq for Zzam with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzam with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzam with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzam with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzam with Eq::{equal, not_equal}

///|
pub extend Zzam with Hash::{hash_combine, hash}

///|
pub extend Zzam with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzam with fn to_repr(self) {
  @debug.Repr::opaque_("Zzam", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzam with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzam {
  fn as_zzam(Self) -> Zzam
}

///|
pub impl IsZzam for Zzam with fn as_zzam(self) {
  self
}

///|
pub extend Zzam with IsZzam::{as_zzam}

///|
pub impl @JavaLang.IsObject for Zzam with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzam with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzam with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzam with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzam_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzam", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzam#call()>
pub fn Zzam::call(self : Zzam) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzam_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzam::cast(obj : T) -> Zzam? {
  @JniRuntime.cast(obj.as_jobject())
}
