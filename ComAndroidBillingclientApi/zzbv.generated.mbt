/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbv>
/// java: com.android.billingclient.api.zzbv
pub struct Zzbv {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzbv with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzbv with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzbv with static_class_name() {
  Some(b"com/android/billingclient/api/zzbv")
}

pub impl Eq for Zzbv with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzbv with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzbv with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzbv with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzbv with Eq::{equal, not_equal}

pub extend Zzbv with Hash::{hash_combine, hash}

pub extend Zzbv with Show::{output, to_string}

pub impl @debug.Debug for Zzbv with to_repr(self) {
  @debug.Repr::opaque_("Zzbv", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzbv with @debug.Debug::{to_repr}

pub(open) trait IsZzbv {
  as_zzbv(Self) -> Zzbv
}

pub impl IsZzbv for Zzbv with as_zzbv(self) {
  self
}

pub extend Zzbv with IsZzbv::{as_zzbv}

pub impl @JavaLang.IsObject for Zzbv with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend Zzbv with @JavaLang.IsObject::{as_object}

pub impl @JavaUtilFunction.IsConsumer for Zzbv with as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

pub extend Zzbv with @JavaUtilFunction.IsConsumer::{as_consumer}

let m_zzbv_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/zzbv", b"accept", b"(Ljava/lang/Object;)V", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbv#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzbv::accept(self : Zzbv, arg0 : T) -> Unit {
  let args = m_zzbv_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzbv_accept.invoke_void(self.obj, args)
  m_zzbv_accept.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] Zzbv::cast(obj : T) -> Zzbv? {
  @JniRuntime.cast(obj.as_jobject())
}

