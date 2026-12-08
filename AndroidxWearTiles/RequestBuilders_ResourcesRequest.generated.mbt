///|
/// Parameters passed to a `androidx.wear.tiles.TileBuilders.Tile` Service when the renderer is requesting a specific resource version.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest>
/// java: androidx.wear.tiles.RequestBuilders$ResourcesRequest
pub struct RequestBuilders_ResourcesRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest with fn from_jobject(
  obj,
) {
  RequestBuilders_ResourcesRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest with fn static_class_name() {
  Some(b"androidx/wear/tiles/RequestBuilders$ResourcesRequest")
}

///|
pub impl Eq for RequestBuilders_ResourcesRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestBuilders_ResourcesRequest with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestBuilders_ResourcesRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestBuilders_ResourcesRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestBuilders_ResourcesRequest with Eq::{equal, not_equal}

///|
pub extend RequestBuilders_ResourcesRequest with Hash::{hash_combine, hash}

///|
pub extend RequestBuilders_ResourcesRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestBuilders_ResourcesRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RequestBuilders_ResourcesRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestBuilders_ResourcesRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestBuilders_ResourcesRequest {
  fn as_request_builders_resources_request(Self) -> RequestBuilders_ResourcesRequest
}

///|
pub impl IsRequestBuilders_ResourcesRequest for RequestBuilders_ResourcesRequest with fn as_request_builders_resources_request(
  self,
) {
  self
}

///|
pub extend RequestBuilders_ResourcesRequest with IsRequestBuilders_ResourcesRequest::{
  as_request_builders_resources_request,
}

///|
pub impl @JavaLang.IsObject for RequestBuilders_ResourcesRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RequestBuilders_ResourcesRequest with @JavaLang.IsObject::{as_object}

///|
let m_request_builders_resources_request__device_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"getDeviceConfiguration",
  b"()Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;", false,
)

///|
/// Gets the `androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#getDeviceConfiguration()>
pub fn RequestBuilders_ResourcesRequest::device_configuration(
  self : RequestBuilders_ResourcesRequest,
) -> @AndroidxWearProtolayout.DeviceParametersBuilders_DeviceParameters {
  let value = m_request_builders_resources_request__device_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayout.DeviceParametersBuilders_DeviceParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayout.DeviceParametersBuilders_DeviceParameters::from_jobject(
        obj,
      )
  }
}

///|
let m_request_builders_resources_request__device_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"getDeviceParameters",
  b"()Landroidx/wear/tiles/DeviceParametersBuilders$DeviceParameters;", false,
)

///|
/// Gets the `androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#getDeviceParameters()>
pub fn RequestBuilders_ResourcesRequest::device_parameters(
  self : RequestBuilders_ResourcesRequest,
) -> DeviceParametersBuilders_DeviceParameters? {
  let value = m_request_builders_resources_request__device_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(DeviceParametersBuilders_DeviceParameters::from_jobject(obj))
  }
}

///|
let m_request_builders_resources_request__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"fromProto", b"(Landroidx/wear/tiles/proto/RequestProto$ResourcesRequest;)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#fromProto(androidx.wear.tiles.proto.RequestProto.ResourcesRequest)>
pub fn[T : @AndroidxWearTilesProto.IsRequestProto_ResourcesRequest] RequestBuilders_ResourcesRequest::from_proto(
  proto : T,
) -> RequestBuilders_ResourcesRequest {
  let value = m_request_builders_resources_request__from_proto.invoke_static_obj_obj(
    proto.as_request_proto_resources_request().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RequestBuilders_ResourcesRequest::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request__resource_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"getResourceIds", b"()Ljava/util/List;",
  false,
)

///|
/// Gets requested resource IDs.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#getResourceIds()>
pub fn RequestBuilders_ResourcesRequest::resource_ids(
  self : RequestBuilders_ResourcesRequest,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_request_builders_resources_request__resource_ids.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"getTileId", b"()I",
  false,
)

///|
/// Gets the instance ID of the tile for which resources are being requested, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#getTileId()>
pub fn RequestBuilders_ResourcesRequest::tile_id(
  self : RequestBuilders_ResourcesRequest,
) -> Int32 {
  let value = m_request_builders_resources_request__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_request_builders_resources_request__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"toProto", b"()Landroidx/wear/tiles/proto/RequestProto$ResourcesRequest;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#toProto()>
pub fn RequestBuilders_ResourcesRequest::to_proto(
  self : RequestBuilders_ResourcesRequest,
) -> @AndroidxWearTilesProto.RequestProto_ResourcesRequest {
  let value = m_request_builders_resources_request__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.RequestProto_ResourcesRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.RequestProto_ResourcesRequest::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#toString()>
pub fn RequestBuilders_ResourcesRequest::to_string_(
  self : RequestBuilders_ResourcesRequest,
) -> String {
  let value = m_request_builders_resources_request__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_request_builders_resources_request__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest", b"getVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the version of the resources being fetched.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest#getVersion()>
pub fn RequestBuilders_ResourcesRequest::version(
  self : RequestBuilders_ResourcesRequest,
) -> String {
  let value = m_request_builders_resources_request__version.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RequestBuilders_ResourcesRequest::cast(
  obj : T,
) -> RequestBuilders_ResourcesRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
