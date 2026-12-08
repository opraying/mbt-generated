///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzce>
/// java: com.android.billingclient.api.zzce
pub struct Zzce {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzce with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzce with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzce with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzce")
}

///|
pub impl Eq for Zzce with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzce with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzce with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzce with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzce with Eq::{equal, not_equal}

///|
pub extend Zzce with Hash::{hash_combine, hash}

///|
pub extend Zzce with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzce with fn to_repr(self) {
  @debug.Repr::opaque_("Zzce", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzce with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzce {
  fn as_zzce(Self) -> Zzce
}

///|
pub impl IsZzce for Zzce with fn as_zzce(self) {
  self
}

///|
pub extend Zzce with IsZzce::{as_zzce}

///|
pub impl @JavaLang.IsObject for Zzce with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzce with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsConsumer for Zzce with fn as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

///|
pub extend Zzce with @JavaUtilFunction.IsConsumer::{as_consumer}

///|
let m_zzce_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzce", b"accept", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzce#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzce::accept(self : Zzce, arg0 : T) -> Unit {
  let args = m_zzce_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzce_accept.invoke_void(self.obj, args)
  m_zzce_accept.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzce::cast(obj : T) -> Zzce? {
  @JniRuntime.cast(obj.as_jobject())
}
