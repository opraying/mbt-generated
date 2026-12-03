/// java: androidx.wear.watchface.style.data.UserStyleSchemaWireFormat
/// shell: name only
pub struct UserStyleSchemaWireFormat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for UserStyleSchemaWireFormat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for UserStyleSchemaWireFormat with from_jobject(obj) {
  UserStyleSchemaWireFormat(obj)
}

pub impl @JniRuntime.JavaObject for UserStyleSchemaWireFormat with static_class_name() {
  Some(b"androidx/wear/watchface/style/data/UserStyleSchemaWireFormat")
}

pub impl Eq for UserStyleSchemaWireFormat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for UserStyleSchemaWireFormat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for UserStyleSchemaWireFormat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend UserStyleSchemaWireFormat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend UserStyleSchemaWireFormat with Eq::{equal, not_equal}

pub extend UserStyleSchemaWireFormat with Hash::{hash_combine, hash}

pub extend UserStyleSchemaWireFormat with Show::{output, to_string}

pub impl @debug.Debug for UserStyleSchemaWireFormat with to_repr(self) {
  @debug.Repr::opaque_("UserStyleSchemaWireFormat", @debug.Repr::literal(self.0.to_string()))
}

pub extend UserStyleSchemaWireFormat with @debug.Debug::{to_repr}

pub(open) trait IsUserStyleSchemaWireFormat {
  as_user_style_schema_wire_format(Self) -> UserStyleSchemaWireFormat
}

pub impl IsUserStyleSchemaWireFormat for UserStyleSchemaWireFormat with as_user_style_schema_wire_format(self) {
  self
}

pub extend UserStyleSchemaWireFormat with IsUserStyleSchemaWireFormat::{as_user_style_schema_wire_format}

