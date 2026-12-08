///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbn>
/// java: com.android.billingclient.api.zzbn
pub struct Zzbn {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbn with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbn with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbn with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbn")
}

///|
pub impl Eq for Zzbn with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbn with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbn with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbn with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbn with Eq::{equal, not_equal}

///|
pub extend Zzbn with Hash::{hash_combine, hash}

///|
pub extend Zzbn with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbn with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbn", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbn with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbn {
  fn as_zzbn(Self) -> Zzbn
}

///|
pub impl IsZzbn for Zzbn with fn as_zzbn(self) {
  self
}

///|
pub extend Zzbn with IsZzbn::{as_zzbn}

///|
pub impl @JavaLang.IsObject for Zzbn with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbn with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtilFunction.IsConsumer for Zzbn with fn as_consumer(self) {
  @JavaUtilFunction.Consumer::from_jobject(self.obj)
}

///|
pub extend Zzbn with @JavaUtilFunction.IsConsumer::{as_consumer}

///|
let m_zzbn_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbn", b"accept", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbn#accept(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzbn::accept(self : Zzbn, arg0 : T) -> Unit {
  let args = m_zzbn_accept.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzbn_accept.invoke_void(self.obj, args)
  m_zzbn_accept.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbn::cast(obj : T) -> Zzbn? {
  @JniRuntime.cast(obj.as_jobject())
}
