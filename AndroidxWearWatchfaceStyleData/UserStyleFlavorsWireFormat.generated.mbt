///|
/// java: androidx.wear.watchface.style.data.UserStyleFlavorsWireFormat
/// shell: name only
pub struct UserStyleFlavorsWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorsWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorsWireFormat with fn from_jobject(
  obj,
) {
  UserStyleFlavorsWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorsWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/UserStyleFlavorsWireFormat")
}

///|
pub impl Eq for UserStyleFlavorsWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleFlavorsWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleFlavorsWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleFlavorsWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleFlavorsWireFormat with Eq::{equal, not_equal}

///|
pub extend UserStyleFlavorsWireFormat with Hash::{hash_combine, hash}

///|
pub extend UserStyleFlavorsWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleFlavorsWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleFlavorsWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleFlavorsWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleFlavorsWireFormat {
  fn as_user_style_flavors_wire_format(Self) -> UserStyleFlavorsWireFormat
}

///|
pub impl IsUserStyleFlavorsWireFormat for UserStyleFlavorsWireFormat with fn as_user_style_flavors_wire_format(
  self,
) {
  self
}

///|
pub extend UserStyleFlavorsWireFormat with IsUserStyleFlavorsWireFormat::{
  as_user_style_flavors_wire_format,
}
