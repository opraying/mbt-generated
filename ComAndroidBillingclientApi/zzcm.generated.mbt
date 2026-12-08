///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcm>
/// java: com.android.billingclient.api.zzcm
pub struct Zzcm {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcm with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcm with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcm with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcm")
}

///|
pub impl Eq for Zzcm with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcm with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcm with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcm with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcm with Eq::{equal, not_equal}

///|
pub extend Zzcm with Hash::{hash_combine, hash}

///|
pub extend Zzcm with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcm with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcm", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcm with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcm {
  fn as_zzcm(Self) -> Zzcm
}

///|
pub impl IsZzcm for Zzcm with fn as_zzcm(self) {
  self
}

///|
pub extend Zzcm with IsZzcm::{as_zzcm}

///|
pub impl @JavaLang.IsObject for Zzcm with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcm with @JavaLang.IsObject::{as_object}

///|
let m_zzcm_apply : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcm", b"apply", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcm#apply(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzcm::apply(
  self : Zzcm,
  arg0 : T,
) -> @JavaLang.Object? {
  let args = m_zzcm_apply.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  let value = m_zzcm_apply.invoke_obj(self.obj, args)
  m_zzcm_apply.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcm::cast(obj : T) -> Zzcm? {
  @JniRuntime.cast(obj.as_jobject())
}
