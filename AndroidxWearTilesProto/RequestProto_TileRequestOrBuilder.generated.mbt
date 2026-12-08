///|
/// java: androidx.wear.tiles.proto.RequestProto$TileRequestOrBuilder
/// shell: name only
pub struct RequestProto_TileRequestOrBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequestOrBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequestOrBuilder with fn from_jobject(
  obj,
) {
  RequestProto_TileRequestOrBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_TileRequestOrBuilder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/RequestProto$TileRequestOrBuilder")
}

///|
pub impl Eq for RequestProto_TileRequestOrBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestProto_TileRequestOrBuilder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestProto_TileRequestOrBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestProto_TileRequestOrBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestProto_TileRequestOrBuilder with Eq::{equal, not_equal}

///|
pub extend RequestProto_TileRequestOrBuilder with Hash::{hash_combine, hash}

///|
pub extend RequestProto_TileRequestOrBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestProto_TileRequestOrBuilder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RequestProto_TileRequestOrBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestProto_TileRequestOrBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestProto_TileRequestOrBuilder {
  fn as_request_proto_tile_request_or_builder(Self) -> RequestProto_TileRequestOrBuilder
}

///|
pub impl IsRequestProto_TileRequestOrBuilder for RequestProto_TileRequestOrBuilder with fn as_request_proto_tile_request_or_builder(
  self,
) {
  self
}

///|
pub extend RequestProto_TileRequestOrBuilder with IsRequestProto_TileRequestOrBuilder::{
  as_request_proto_tile_request_or_builder,
}
