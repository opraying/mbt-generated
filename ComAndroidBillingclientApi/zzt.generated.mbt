///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzt>
/// java: com.android.billingclient.api.zzt
pub struct Zzt {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzt with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzt with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzt with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzt")
}

///|
pub impl Eq for Zzt with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzt with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzt with Eq::{equal, not_equal}

///|
pub extend Zzt with Hash::{hash_combine, hash}

///|
pub extend Zzt with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzt with fn to_repr(self) {
  @debug.Repr::opaque_("Zzt", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzt with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzt {
  fn as_zzt(Self) -> Zzt
}

///|
pub impl IsZzt for Zzt with fn as_zzt(self) {
  self
}

///|
pub extend Zzt with IsZzt::{as_zzt}

///|
pub impl @JavaLang.IsObject for Zzt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzt with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzt with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzt with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzt_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzt", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzt#call()>
pub fn Zzt::call(self : Zzt) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzt_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzt::cast(obj : T) -> Zzt? {
  @JniRuntime.cast(obj.as_jobject())
}
