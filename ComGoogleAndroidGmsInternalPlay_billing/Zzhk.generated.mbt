///|
/// java: com.google.android.gms.internal.play_billing.zzhk
/// shell: name only
pub struct Zzhk[TMessageType, TBuilderType] {
  priv obj : @JniRuntime.JObject
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzhk[
  TMessageType,
  TBuilderType,
] with fn as_jobject(self) {
  self.obj
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzhk[
  TMessageType,
  TBuilderType,
] with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl[TMessageType, TBuilderType] @JniRuntime.JavaObject for Zzhk[
  TMessageType,
  TBuilderType,
] with fn static_class_name() {
  Some(b"com/google/android/gms/internal/play_billing/zzhk")
}

///|
pub impl[TMessageType, TBuilderType] Eq for Zzhk[TMessageType, TBuilderType] with fn equal(
  self,
  other,
) {
  self.obj == other.obj
}

///|
pub impl[TMessageType, TBuilderType] Hash for Zzhk[TMessageType, TBuilderType] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl[TMessageType, TBuilderType] Show for Zzhk[TMessageType, TBuilderType] with fn output(
  self,
  logger,
) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend Zzhk with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend Zzhk with Eq::{equal, not_equal}

///|
pub extend Zzhk with Hash::{hash_combine, hash}

///|
pub extend Zzhk with Show::{output, to_string}

///|
pub impl[TMessageType, TBuilderType] @debug.Debug for Zzhk[
  TMessageType,
  TBuilderType,
] with fn to_repr(self) {
  @debug.Repr::opaque_("Zzhk", @debug.Repr::literal(self.obj.to_string()))
}

///|
pub extend Zzhk with @debug.Debug::{to_repr}

///|
pub(open) trait IsZzhk {
  fn as_zzhk(Self) -> Zzhk[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[TMessageType, TBuilderType] IsZzhk for Zzhk[TMessageType, TBuilderType] with fn as_zzhk(
  self,
) {
  Zzhk::from_jobject(self.obj)
}

///|
pub extend Zzhk with IsZzhk::{as_zzhk}

///|
pub impl[TMessageType, TBuilderType] IsZzfv for Zzhk[TMessageType, TBuilderType] with fn as_zzfv(
  self,
) {
  Zzfv::from_jobject(self.obj)
}

///|
pub extend Zzhk with IsZzfv::{as_zzfv}

///|
pub impl[TMessageType, TBuilderType] IsZzim for Zzhk[TMessageType, TBuilderType] with fn as_zzim(
  self,
) {
  Zzim::from_jobject(self.obj)
}

///|
pub extend Zzhk with IsZzim::{as_zzim}

///|
pub impl[TMessageType, TBuilderType] IsZzin for Zzhk[TMessageType, TBuilderType] with fn as_zzin(
  self,
) {
  Zzin::from_jobject(self.obj)
}

///|
pub extend Zzhk with IsZzin::{as_zzin}
