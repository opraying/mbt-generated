///|
/// java: androidx.wear.watchface.control.data.IdTypeAndDefaultProviderPolicyWireFormat
/// shell: name only
pub struct IdTypeAndDefaultProviderPolicyWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IdTypeAndDefaultProviderPolicyWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IdTypeAndDefaultProviderPolicyWireFormat with fn from_jobject(
  obj,
) {
  IdTypeAndDefaultProviderPolicyWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for IdTypeAndDefaultProviderPolicyWireFormat with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/control/data/IdTypeAndDefaultProviderPolicyWireFormat",
  )
}

///|
pub impl Eq for IdTypeAndDefaultProviderPolicyWireFormat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for IdTypeAndDefaultProviderPolicyWireFormat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IdTypeAndDefaultProviderPolicyWireFormat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with Eq::{equal, not_equal}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for IdTypeAndDefaultProviderPolicyWireFormat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IdTypeAndDefaultProviderPolicyWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdTypeAndDefaultProviderPolicyWireFormat {
  fn as_id_type_and_default_provider_policy_wire_format(Self) -> IdTypeAndDefaultProviderPolicyWireFormat
}

///|
pub impl IsIdTypeAndDefaultProviderPolicyWireFormat for IdTypeAndDefaultProviderPolicyWireFormat with fn as_id_type_and_default_provider_policy_wire_format(
  self,
) {
  self
}

///|
pub extend IdTypeAndDefaultProviderPolicyWireFormat with IsIdTypeAndDefaultProviderPolicyWireFormat::{
  as_id_type_and_default_provider_policy_wire_format,
}
