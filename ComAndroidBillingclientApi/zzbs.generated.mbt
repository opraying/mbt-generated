///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbs>
/// java: com.android.billingclient.api.zzbs
pub struct Zzbs {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzbs with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzbs with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzbs with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzbs")
}

///|
pub impl Eq for Zzbs with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzbs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzbs with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzbs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzbs with Eq::{equal, not_equal}

///|
pub extend Zzbs with Hash::{hash_combine, hash}

///|
pub extend Zzbs with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzbs with fn to_repr(self) {
  @debug.Repr::opaque_("Zzbs", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzbs with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzbs {
  fn as_zzbs(Self) -> Zzbs
}

///|
pub impl IsZzbs for Zzbs with fn as_zzbs(self) {
  self
}

///|
pub extend Zzbs with IsZzbs::{as_zzbs}

///|
pub impl @JavaLang.IsObject for Zzbs with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzbs with @JavaLang.IsObject::{as_object}

///|
let m_zzbs_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzbs", b"zza", b"(Lcom/google/android/gms/internal/play_billing/zzr;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzbs#zza(com.google.android.gms.internal.play_billing.zzr)>
pub fn[T : @ComGoogleAndroidGmsInternalPlay_billing.IsZzr] Zzbs::zza(
  self : Zzbs,
  arg0 : T,
) -> @JavaLang.Object? {
  let args = m_zzbs_zza.borrow_args(1)
  let held0 = arg0.as_zzr().as_jobject()
  args.set_obj(0, held0)
  let value = m_zzbs_zza.invoke_obj(self.obj, args)
  m_zzbs_zza.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzbs::cast(obj : T) -> Zzbs? {
  @JniRuntime.cast(obj.as_jobject())
}
