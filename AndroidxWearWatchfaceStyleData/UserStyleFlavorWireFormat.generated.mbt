///|
/// java: androidx.wear.watchface.style.data.UserStyleFlavorWireFormat
/// shell: name only
pub struct UserStyleFlavorWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorWireFormat with fn from_jobject(
  obj,
) {
  UserStyleFlavorWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavorWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/UserStyleFlavorWireFormat")
}

///|
pub impl Eq for UserStyleFlavorWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleFlavorWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleFlavorWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleFlavorWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleFlavorWireFormat with Eq::{equal, not_equal}

///|
pub extend UserStyleFlavorWireFormat with Hash::{hash_combine, hash}

///|
pub extend UserStyleFlavorWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleFlavorWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleFlavorWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleFlavorWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleFlavorWireFormat {
  fn as_user_style_flavor_wire_format(Self) -> UserStyleFlavorWireFormat
}

///|
pub impl IsUserStyleFlavorWireFormat for UserStyleFlavorWireFormat with fn as_user_style_flavor_wire_format(
  self,
) {
  self
}

///|
pub extend UserStyleFlavorWireFormat with IsUserStyleFlavorWireFormat::{
  as_user_style_flavor_wire_format,
}
