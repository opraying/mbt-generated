///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcu>
/// java: com.android.billingclient.api.zzcu
pub struct Zzcu {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcu with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcu with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcu with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzcu")
}

///|
pub impl Eq for Zzcu with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcu with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcu with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcu with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcu with Eq::{equal, not_equal}

///|
pub extend Zzcu with Hash::{hash_combine, hash}

///|
pub extend Zzcu with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcu with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcu", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcu with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcu {
  fn as_zzcu(Self) -> Zzcu
}

///|
pub impl IsZzcu for Zzcu with fn as_zzcu(self) {
  self
}

///|
pub extend Zzcu with IsZzcu::{as_zzcu}

///|
pub impl @JavaLang.IsObject for Zzcu with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzcu with @JavaLang.IsObject::{as_object}

///|
let m_zzcu_on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzcu", b"onActivityResult", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzcu#onActivityResult(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Zzcu::on_activity_result(
  self : Zzcu,
  arg0 : T,
) -> Unit {
  let args = m_zzcu_on_activity_result.borrow_args(1)
  let held0 = arg0.as_object().as_jobject()
  args.set_obj(0, held0)
  m_zzcu_on_activity_result.invoke_void(self.obj, args)
  m_zzcu_on_activity_result.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzcu::cast(obj : T) -> Zzcu? {
  @JniRuntime.cast(obj.as_jobject())
}
