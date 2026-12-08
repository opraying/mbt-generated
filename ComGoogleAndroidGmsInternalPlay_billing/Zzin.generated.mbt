///|
/// java: com.google.android.gms.internal.play_billing.zzin
/// shell: name only
pub struct Zzin {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzin with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzin with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzin with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzin")
}

///|
pub impl Eq for Zzin with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzin with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzin with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzin with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzin with Eq::{equal, not_equal}

///|
pub extend Zzin with Hash::{hash_combine, hash}

///|
pub extend Zzin with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzin with fn to_repr(self) {
  @debug.Repr::opaque_("Zzin", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzin with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzin {
  fn as_zzin(Self) -> Zzin
}

///|
pub impl IsZzin for Zzin with fn as_zzin(self) {
  self
}

///|
pub extend Zzin with IsZzin::{as_zzin}
