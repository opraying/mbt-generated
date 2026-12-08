///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzb>
/// java: com.android.billingclient.api.zzb
pub struct Zzb {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzb with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzb with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzb with fn static_class_name() {
  Some(b"com/android/billingclient/api/zzb")
}

///|
pub impl Eq for Zzb with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzb with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzb with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzb with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzb with Eq::{equal, not_equal}

///|
pub extend Zzb with Hash::{hash_combine, hash}

///|
pub extend Zzb with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzb with fn to_repr(self) {
  @debug.Repr::opaque_("Zzb", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzb with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzb {
  fn as_zzb(Self) -> Zzb
}

///|
pub impl IsZzb for Zzb with fn as_zzb(self) {
  self
}

///|
pub extend Zzb with IsZzb::{as_zzb}

///|
pub impl @JavaLang.IsObject for Zzb with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

///|
pub extend Zzb with @JavaLang.IsObject::{as_object}

///|
let m_zzb_zza : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/android/billingclient/api/zzb", b"zza", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/zzb#zza()>
pub fn Zzb::zza(self : Zzb) -> Unit {
  let args = @JniRuntime.Args::make(0)
  m_zzb_zza.invoke_void(self.obj, args)
}

///|
pub fn[T : @JniRuntime.JavaObject] Zzb::cast(obj : T) -> Zzb? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
pub fn Zzb::implement(zza : () -> Unit) -> Zzb raise @JniRuntime.JniError {
  let proxy = @JniRuntime.implement([b"com/android/billingclient/api/zzb"], fn(
    name,
    _args,
  ) {
    if name == "zza" {
      zza()
    }
    None
  })
  Zzb::from_jobject(proxy)
}
