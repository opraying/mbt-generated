///|
/// java: androidx.wear.tiles.proto.RequestProto$TileRequest
/// shell: name only
pub struct RequestProto_TileRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequest with fn from_jobject(
  obj,
) {
  RequestProto_TileRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequest with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/RequestProto$TileRequest")
}

///|
pub impl Eq for RequestProto_TileRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestProto_TileRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestProto_TileRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestProto_TileRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestProto_TileRequest with Eq::{equal, not_equal}

///|
pub extend RequestProto_TileRequest with Hash::{hash_combine, hash}

///|
pub extend RequestProto_TileRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestProto_TileRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RequestProto_TileRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestProto_TileRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestProto_TileRequest {
  fn as_request_proto_tile_request(Self) -> RequestProto_TileRequest
}

///|
pub impl IsRequestProto_TileRequest for RequestProto_TileRequest with fn as_request_proto_tile_request(
  self,
) {
  self
}

///|
pub extend RequestProto_TileRequest with IsRequestProto_TileRequest::{
  as_request_proto_tile_request,
}

///|
pub impl IsRequestProto_TileRequestOrBuilder for RequestProto_TileRequest with fn as_request_proto_tile_request_or_builder(
  self,
) {
  RequestProto_TileRequestOrBuilder::from_jobject(self.0)
}

///|
pub extend RequestProto_TileRequest with IsRequestProto_TileRequestOrBuilder::{
  as_request_proto_tile_request_or_builder,
}
