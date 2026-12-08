///|
/// java: androidx.wear.tiles.proto.RequestProto$ResourcesRequest$Builder
/// shell: name only
pub struct RequestProto_ResourcesRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest_Builder with fn from_jobject(
  obj,
) {
  RequestProto_ResourcesRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/RequestProto$ResourcesRequest$Builder")
}

///|
pub impl Eq for RequestProto_ResourcesRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestProto_ResourcesRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestProto_ResourcesRequest_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestProto_ResourcesRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestProto_ResourcesRequest_Builder with Eq::{equal, not_equal}

///|
pub extend RequestProto_ResourcesRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend RequestProto_ResourcesRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestProto_ResourcesRequest_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RequestProto_ResourcesRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestProto_ResourcesRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestProto_ResourcesRequest_Builder {
  fn as_request_proto_resources_request_builder(Self) -> RequestProto_ResourcesRequest_Builder
}

///|
pub impl IsRequestProto_ResourcesRequest_Builder for RequestProto_ResourcesRequest_Builder with fn as_request_proto_resources_request_builder(
  self,
) {
  self
}

///|
pub extend RequestProto_ResourcesRequest_Builder with IsRequestProto_ResourcesRequest_Builder::{
  as_request_proto_resources_request_builder,
}

///|
pub impl IsRequestProto_ResourcesRequestOrBuilder for RequestProto_ResourcesRequest_Builder with fn as_request_proto_resources_request_or_builder(
  self,
) {
  RequestProto_ResourcesRequestOrBuilder::from_jobject(self.0)
}

///|
pub extend RequestProto_ResourcesRequest_Builder with IsRequestProto_ResourcesRequestOrBuilder::{
  as_request_proto_resources_request_or_builder,
}
