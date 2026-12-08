///|
/// java: androidx.wear.watchface.style.data.UserStyleWireFormat
/// shell: name only
pub struct UserStyleWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleWireFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleWireFormat with fn from_jobject(
  obj,
) {
  UserStyleWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/data/UserStyleWireFormat")
}

///|
pub impl Eq for UserStyleWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleWireFormat with Eq::{equal, not_equal}

///|
pub extend UserStyleWireFormat with Hash::{hash_combine, hash}

///|
pub extend UserStyleWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleWireFormat {
  fn as_user_style_wire_format(Self) -> UserStyleWireFormat
}

///|
pub impl IsUserStyleWireFormat for UserStyleWireFormat with fn as_user_style_wire_format(
  self,
) {
  self
}

///|
pub extend UserStyleWireFormat with IsUserStyleWireFormat::{
  as_user_style_wire_format,
}
