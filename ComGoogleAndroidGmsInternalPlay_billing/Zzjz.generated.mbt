///|
/// java: com.google.android.gms.internal.play_billing.zzjz
/// shell: name only
pub struct Zzjz {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzjz with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzjz with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzjz with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzjz")
}

///|
pub impl Eq for Zzjz with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzjz with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzjz with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzjz with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzjz with Eq::{equal, not_equal}

///|
pub extend Zzjz with Hash::{hash_combine, hash}

///|
pub extend Zzjz with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzjz with fn to_repr(self) {
  @debug.Repr::opaque_("Zzjz", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzjz with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzjz {
  fn as_zzjz(Self) -> Zzjz
}

///|
pub impl IsZzjz for Zzjz with fn as_zzjz(self) {
  self
}

///|
pub extend Zzjz with IsZzjz::{as_zzjz}

///|
pub impl IsZzfv for Zzjz with fn as_zzfv(self) {
  Zzfv::from_jobject(self.obj)
}

///|
pub extend Zzjz with IsZzfv::{as_zzfv}

///|
pub impl IsZzhk for Zzjz with fn as_zzhk(self) {
  Zzhk::from_jobject(self.obj)
}

///|
pub extend Zzjz with IsZzhk::{as_zzhk}

///|
pub impl IsZzim for Zzjz with fn as_zzim(self) {
  Zzim::from_jobject(self.obj)
}

///|
pub extend Zzjz with IsZzim::{as_zzim}

///|
pub impl IsZzin for Zzjz with fn as_zzin(self) {
  Zzin::from_jobject(self.obj)
}

///|
pub extend Zzjz with IsZzin::{as_zzin}
