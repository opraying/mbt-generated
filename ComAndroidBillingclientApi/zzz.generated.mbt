///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzz>
/// java: com.android.billingclient.api.zzz
pub struct Zzz {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzz with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzz with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzz with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzz")
}

///|
pub impl Eq for Zzz with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzz with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzz with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzz with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzz with Eq::{equal, not_equal}

///|
pub extend Zzz with Hash::{hash_combine, hash}

///|
pub extend Zzz with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzz with fn to_repr(self) {
  @debug.Repr::opaque_("Zzz", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzz with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzz {
  fn as_zzz(Self) -> Zzz
}

///|
pub impl IsZzz for Zzz with fn as_zzz(self) {
  self
}

///|
pub extend Zzz with IsZzz::{as_zzz}

///|
pub impl @JavaLang.IsObject for Zzz with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzz with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzz with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzz with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzz_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzz", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzz#call()>
pub fn Zzz::call(self : Zzz) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzz_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzz::cast(obj : T) -> Zzz? {
  @JniRuntime.cast(obj.as_jobject())
}
