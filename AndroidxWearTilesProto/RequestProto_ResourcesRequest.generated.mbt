///|
/// java: androidx.wear.tiles.proto.RequestProto$ResourcesRequest
/// shell: name only
pub struct RequestProto_ResourcesRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest with fn from_jobject(
  obj,
) {
  RequestProto_ResourcesRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestProto_ResourcesRequest with fn static_class_name() {
  Some(b"androidx/wear/tiles/proto/RequestProto$ResourcesRequest")
}

///|
pub impl Eq for RequestProto_ResourcesRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestProto_ResourcesRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestProto_ResourcesRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestProto_ResourcesRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestProto_ResourcesRequest with Eq::{equal, not_equal}

///|
pub extend RequestProto_ResourcesRequest with Hash::{hash_combine, hash}

///|
pub extend RequestProto_ResourcesRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestProto_ResourcesRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RequestProto_ResourcesRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestProto_ResourcesRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestProto_ResourcesRequest {
  fn as_request_proto_resources_request(Self) -> RequestProto_ResourcesRequest
}

///|
pub impl IsRequestProto_ResourcesRequest for RequestProto_ResourcesRequest with fn as_request_proto_resources_request(
  self,
) {
  self
}

///|
pub extend RequestProto_ResourcesRequest with IsRequestProto_ResourcesRequest::{
  as_request_proto_resources_request,
}

///|
pub impl IsRequestProto_ResourcesRequestOrBuilder for RequestProto_ResourcesRequest with fn as_request_proto_resources_request_or_builder(
  self,
) {
  RequestProto_ResourcesRequestOrBuilder::from_jobject(self.0)
}

///|
pub extend RequestProto_ResourcesRequest with IsRequestProto_ResourcesRequestOrBuilder::{
  as_request_proto_resources_request_or_builder,
}
