///|
/// java: android.net.ipsec.ike.IkeTunnelConnectionParams
/// shell: name only
pub struct IkeTunnelConnectionParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IkeTunnelConnectionParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IkeTunnelConnectionParams with fn from_jobject(
  obj,
) {
  IkeTunnelConnectionParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for IkeTunnelConnectionParams with fn static_class_name() {
  Some(b"android/net/ipsec/ike/IkeTunnelConnectionParams")
}

///|
pub impl Eq for IkeTunnelConnectionParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IkeTunnelConnectionParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IkeTunnelConnectionParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IkeTunnelConnectionParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IkeTunnelConnectionParams with Eq::{equal, not_equal}

///|
pub extend IkeTunnelConnectionParams with Hash::{hash_combine, hash}

///|
pub extend IkeTunnelConnectionParams with Show::{output, to_string}

///|
pub impl @debug.Debug for IkeTunnelConnectionParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IkeTunnelConnectionParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IkeTunnelConnectionParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsIkeTunnelConnectionParams {
  fn as_ike_tunnel_connection_params(Self) -> IkeTunnelConnectionParams
}

///|
pub impl IsIkeTunnelConnectionParams for IkeTunnelConnectionParams with fn as_ike_tunnel_connection_params(
  self,
) {
  self
}

///|
pub extend IkeTunnelConnectionParams with IsIkeTunnelConnectionParams::{
  as_ike_tunnel_connection_params,
}
