///|
/// java: com.google.android.gms.internal.play_billing.zzco
/// shell: name only
pub struct Zzco {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzco with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzco with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzco with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzco")
}

///|
pub impl Eq for Zzco with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzco with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzco with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzco with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzco with Eq::{equal, not_equal}

///|
pub extend Zzco with Hash::{hash_combine, hash}

///|
pub extend Zzco with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzco with fn to_repr(self) {
  @debug.Repr::opaque_("Zzco", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzco with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzco {
  fn as_zzco(Self) -> Zzco
}

///|
pub impl IsZzco for Zzco with fn as_zzco(self) {
  self
}

///|
pub extend Zzco with IsZzco::{as_zzco}

///|
pub impl IsZzcj for Zzco with fn as_zzcj(self) {
  Zzcj::from_jobject(self.obj)
}

///|
pub extend Zzco with IsZzcj::{as_zzcj}
