///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbq>
/// java: com.android.billingclient.api.zzbq
pub struct Zzbq {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbq with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbq with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbq with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbq")
}

///|
pub impl Eq for Zzbq with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbq with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbq with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbq with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbq with Eq::{equal, not_equal}

///|
pub extend Zzbq with Hash::{hash_combine, hash}

///|
pub extend Zzbq with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbq with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbq", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbq with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbq {
  fn as_zzbq(Self) -> Zzbq
}

///|
pub impl IsZzbq for Zzbq with fn as_zzbq(self) {
  self
}

///|
pub extend Zzbq with IsZzbq::{as_zzbq}

///|
pub impl @JavaLang.IsObject for Zzbq with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbq with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsConsumer for Zzbq with fn as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

///|
pub extend Zzbq with @JavaUtilFunction.IsConsumer::{as_consumer}

///|
let m_zzbq_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbq", b"accept", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbq#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzbq::accept(self : Zzbq, arg0 : T) -> Unit {
  let args = m_zzbq_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzbq_accept.invoke_void(self.obj, args)
  m_zzbq_accept.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbq::cast(obj : T) -> Zzbq? {
  @JniRuntime.cast(obj.as_jobject())
}
