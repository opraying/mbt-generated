///|
/// java: com.google.android.gms.internal.play_billing.zzkd
/// shell: name only
pub struct Zzkd {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzkd with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzkd with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzkd with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzkd")
}

///|
pub impl Eq for Zzkd with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzkd with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzkd with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzkd with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzkd with Eq::{equal, not_equal}

///|
pub extend Zzkd with Hash::{hash_combine, hash}

///|
pub extend Zzkd with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzkd with fn to_repr(self) {
  @debug.Repr::opaque_("Zzkd", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzkd with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzkd {
  fn as_zzkd(Self) -> Zzkd
}

///|
pub impl IsZzkd for Zzkd with fn as_zzkd(self) {
  self
}

///|
pub extend Zzkd with IsZzkd::{as_zzkd}

///|
pub impl IsZzfv for Zzkd with fn as_zzfv(self) {
  Zzfv::from_jobject(self.obj)
}

///|
pub extend Zzkd with IsZzfv::{as_zzfv}

///|
pub impl IsZzhk for Zzkd with fn as_zzhk(self) {
  Zzhk::from_jobject(self.obj)
}

///|
pub extend Zzkd with IsZzhk::{as_zzhk}

///|
pub impl IsZzim for Zzkd with fn as_zzim(self) {
  Zzim::from_jobject(self.obj)
}

///|
pub extend Zzkd with IsZzim::{as_zzim}

///|
pub impl IsZzin for Zzkd with fn as_zzin(self) {
  Zzin::from_jobject(self.obj)
}

///|
pub extend Zzkd with IsZzin::{as_zzin}
