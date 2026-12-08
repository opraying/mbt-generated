///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzao>
/// java: com.android.billingclient.api.zzao
pub struct Zzao {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzao with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzao with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzao with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzao")
}

///|
pub impl Eq for Zzao with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzao with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzao with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzao with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzao with Eq::{equal, not_equal}

///|
pub extend Zzao with Hash::{hash_combine, hash}

///|
pub extend Zzao with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzao with fn to_repr(self) {
  @debug.Repr::opaque_("Zzao", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzao with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzao {
  fn as_zzao(Self) -> Zzao
}

///|
pub impl IsZzao for Zzao with fn as_zzao(self) {
  self
}

///|
pub extend Zzao with IsZzao::{as_zzao}

///|
pub impl @JavaLang.IsObject for Zzao with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzao with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilConcurrent.IsCallable for Zzao with fn as_callable(self) {
  @JavaUtilConcurrent.Callable::from_jobject(self.obj)
}

///|
pub extend Zzao with @JavaUtilConcurrent.IsCallable::{as_callable}

///|
let m_zzao_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzao", b"call", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzao#call()>
pub fn Zzao::call(self : Zzao) -> @JavaLang.Object? {
  let args = @JniRuntime.Args::make(0)
  let value = m_zzao_call.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzao::cast(obj : T) -> Zzao? {
  @JniRuntime.cast(obj.as_jobject())
}
