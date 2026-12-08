///|
/// java: com.google.android.gms.internal.play_billing.zzfv
/// shell: name only
pub struct Zzfv[TMessageType, TBuilderType] {
  priv obj : @JniRuntime.JObject
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzfv[
  TMessageType,
  TBuilderType,
] with fn as_jobject(self) {
  self.obj
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzfv[
  TMessageType,
  TBuilderType,
] with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzfv[
  TMessageType,
  TBuilderType,
] with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzfv")
}

///|
pub impl[TMessageType, TBuilderType] Eq for Zzfv[TMessageType, TBuilderType] with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl[TMessageType, TBuilderType] Hash for Zzfv[TMessageType, TBuilderType] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl[TMessageType, TBuilderType] Show for Zzfv[TMessageType, TBuilderType] with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzfv with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzfv with Eq::{equal, not_equal}

///|
pub extend Zzfv with Hash::{hash_combine, hash}

///|
pub extend Zzfv with Show::{output, to_string}

///|
pub impl[TMessageType, TBuilderType] @debug.Debug for Zzfv[
  TMessageType,
  TBuilderType,
] with fn to_repr(self) {
  @debug.Repr::opaque_("Zzfv", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzfv with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzfv {
  fn as_zzfv(Self) -> Zzfv[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[TMessageType, TBuilderType] IsZzfv for Zzfv[TMessageType, TBuilderType] with fn as_zzfv(
  self,
) {
  Zzfv::from_jobject(self.obj)
}

///|
pub extend Zzfv with IsZzfv::{as_zzfv}

///|
pub impl[TMessageType, TBuilderType] IsZzim for Zzfv[TMessageType, TBuilderType] with fn as_zzim(
  self,
) {
  Zzim::from_jobject(self.obj)
}

///|
pub extend Zzfv with IsZzim::{as_zzim}

///|
pub impl[TMessageType, TBuilderType] IsZzin for Zzfv[TMessageType, TBuilderType] with fn as_zzin(
  self,
) {
  Zzin::from_jobject(self.obj)
}

///|
pub extend Zzfv with IsZzin::{as_zzin}
