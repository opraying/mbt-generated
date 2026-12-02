/// java: com.google.android.gms.internal.play_billing.zzr
/// shell: name only
pub struct Zzr {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for Zzr with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for Zzr with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for Zzr with static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzr")
}

pub impl Eq for Zzr with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for Zzr with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for Zzr with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend Zzr with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend Zzr with Eq::{equal, not_equal}

pub extend Zzr with Hash::{hash_combine, hash}

pub extend Zzr with Show::{output, to_string}

pub impl @debug.Debug for Zzr with to_repr(self) {
  @debug.Repr::opaque_("Zzr", @debug.Repr::literal(self.obj.to_string()))
}

pub extend Zzr with @debug.Debug::{to_repr}

pub(open) trait IsZzr {
  as_zzr(Self) -> Zzr
}

pub impl IsZzr for Zzr with as_zzr(self) {
  self
}

pub extend Zzr with IsZzr::{as_zzr}

