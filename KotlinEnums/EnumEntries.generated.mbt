///|
/// java: kotlin.enums.EnumEntries
/// shell: name only
pub struct EnumEntries[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for EnumEntries[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for EnumEntries[E] with fn from_jobject(obj) {
  EnumEntries(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for EnumEntries[E] with fn static_class_name() {
  Some(b"kotlin/enums/EnumEntries")
}

///|
pub impl[E] Eq for EnumEntries[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for EnumEntries[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for EnumEntries[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EnumEntries with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EnumEntries with Eq::{equal, not_equal}

///|
pub extend EnumEntries with Hash::{hash_combine, hash}

///|
pub extend EnumEntries with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for EnumEntries[E] with fn to_repr(self) {
  @debug.Repr::opaque_("EnumEntries", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EnumEntries with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnumEntries {
  fn as_enum_entries(Self) -> EnumEntries[@JniRuntime.JObject]
}

///|
pub impl[E] IsEnumEntries for EnumEntries[E] with fn as_enum_entries(self) {
  EnumEntries::from_jobject(self.0)
}

///|
pub extend EnumEntries with IsEnumEntries::{as_enum_entries}
