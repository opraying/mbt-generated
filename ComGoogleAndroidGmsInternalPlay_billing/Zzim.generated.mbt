/// java: com.google.android.gms.internal.play_billing.zzim
/// shell: name only
pub struct Zzim {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzim with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzim with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzim with static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzim")
}

pub impl Eq for Zzim with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzim with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzim with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzim with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzim with Eq::{equal, not_equal}

pub extend Zzim with Hash::{hash_combine, hash}

pub extend Zzim with Show::{output, to_string}

pub impl @debug.Debug for Zzim with to_repr(self) {
  @debug.Repr::opaque_("Zzim", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzim with @debug.Debug::{to_repr}

pub(open) trait IsZzim {
  as_zzim(Self) -> Zzim
}

pub impl IsZzim for Zzim with as_zzim(self) {
  self
}

pub extend Zzim with IsZzim::{as_zzim}

pub impl IsZzin for Zzim with as_zzin(self) {
  Zzin::from_jobject(self.obj)
}

pub extend Zzim with IsZzin::{as_zzin}

