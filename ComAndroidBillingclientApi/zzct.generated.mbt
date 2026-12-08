///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzct>
/// java: com.android.billingclient.api.zzct
pub struct Zzct {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzct with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzct with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzct with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzct")
}

///|
pub impl Eq for Zzct with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzct with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzct with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzct with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzct with Eq::{equal, not_equal}

///|
pub extend Zzct with Hash::{hash_combine, hash}

///|
pub extend Zzct with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzct with fn to_repr(self) {
  @debug.Repr::opaque_("Zzct", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzct with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzct {
  fn as_zzct(Self) -> Zzct
}

///|
pub impl IsZzct for Zzct with fn as_zzct(self) {
  self
}

///|
pub extend Zzct with IsZzct::{as_zzct}

///|
pub impl @JavaLang.IsObject for Zzct with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzct with @JavaLang.IsObject::{as_object}

///|
let m_zzct_on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzct", b"onActivityResult", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzct#onActivityResult(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzct::on_activity_result(
  self : Zzct,
  arg0 : T,
) -> Unit {
  let args = m_zzct_on_activity_result.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzct_on_activity_result.invoke_void(self.obj, args)
  m_zzct_on_activity_result.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzct::cast(obj : T) -> Zzct? {
  @JniRuntime.cast(obj.as_jobject())
}
