///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbx>
/// java: com.android.billingclient.api.zzbx
pub struct Zzbx {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbx with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbx with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbx with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbx")
}

///|
pub impl Eq for Zzbx with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbx with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbx with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbx with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbx with Eq::{equal, not_equal}

///|
pub extend Zzbx with Hash::{hash_combine, hash}

///|
pub extend Zzbx with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbx with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbx", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbx with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbx {
  fn as_zzbx(Self) -> Zzbx
}

///|
pub impl IsZzbx for Zzbx with fn as_zzbx(self) {
  self
}

///|
pub extend Zzbx with IsZzbx::{as_zzbx}

///|
pub impl @JavaLang.IsObject for Zzbx with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbx with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsConsumer for Zzbx with fn as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

///|
pub extend Zzbx with @JavaUtilFunction.IsConsumer::{as_consumer}

///|
let m_zzbx_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbx", b"accept", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbx#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzbx::accept(self : Zzbx, arg0 : T) -> Unit {
  let args = m_zzbx_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzbx_accept.invoke_void(self.obj, args)
  m_zzbx_accept.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbx::cast(obj : T) -> Zzbx? {
  @JniRuntime.cast(obj.as_jobject())
}
