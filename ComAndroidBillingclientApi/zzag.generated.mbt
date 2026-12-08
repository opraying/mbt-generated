///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzag>
/// java: com.android.billingclient.api.zzag
pub struct Zzag {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzag with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzag with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzag with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzag")
}

///|
pub impl Eq for Zzag with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzag with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzag with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzag with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzag with Eq::{equal, not_equal}

///|
pub extend Zzag with Hash::{hash_combine, hash}

///|
pub extend Zzag with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzag with fn to_repr(self) {
  @debug.Repr::opaque_("Zzag", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzag with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzag {
  fn as_zzag(Self) -> Zzag
}

///|
pub impl IsZzag for Zzag with fn as_zzag(self) {
  self
}

///|
pub extend Zzag with IsZzag::{as_zzag}

///|
pub impl @JavaLang.IsObject for Zzag with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzag with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzag with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzag with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzag_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzag", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzag#call()>
pub fn Zzag::call(self : Zzag) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzag_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzag::cast(obj : T) -> Zzag? {
  @JniRuntime.cast(obj.as_jobject())
}
