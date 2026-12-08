///|
/// java: com.google.android.gms.internal.play_billing.zzcj
/// shell: name only
pub struct Zzcj {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for Zzcj with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for Zzcj with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for Zzcj with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzcj")
}

///|
pub impl Eq for Zzcj with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for Zzcj with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for Zzcj with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzcj with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzcj with Eq::{equal, not_equal}

///|
pub extend Zzcj with Hash::{hash_combine, hash}

///|
pub extend Zzcj with Show::{output, to_string}

///|
pub impl @debug.Debug for Zzcj with fn to_repr(self) {
  @debug.Repr::opaque_("Zzcj", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzcj with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzcj {
  fn as_zzcj(Self) -> Zzcj
}

///|
pub impl IsZzcj for Zzcj with fn as_zzcj(self) {
  self
}

///|
pub extend Zzcj with IsZzcj::{as_zzcj}
