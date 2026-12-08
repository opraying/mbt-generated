///|
/// Parameters passed to a `androidx.wear.tiles.TileBuilders.Tile` Service when the renderer is requesting a new version of the tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest>
/// java: androidx.wear.tiles.RequestBuilders$TileRequest
pub struct RequestBuilders_TileRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest with fn from_jobject(
  obj,
) {
  RequestBuilders_TileRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest with fn static_class_name() {
  Some(b"androidx/wear/tiles/RequestBuilders$TileRequest")
}

///|
pub impl Eq for RequestBuilders_TileRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestBuilders_TileRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestBuilders_TileRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestBuilders_TileRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestBuilders_TileRequest with Eq::{equal, not_equal}

///|
pub extend RequestBuilders_TileRequest with Hash::{hash_combine, hash}

///|
pub extend RequestBuilders_TileRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestBuilders_TileRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RequestBuilders_TileRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestBuilders_TileRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestBuilders_TileRequest {
  fn as_request_builders_tile_request(Self) -> RequestBuilders_TileRequest
}

///|
pub impl IsRequestBuilders_TileRequest for RequestBuilders_TileRequest with fn as_request_builders_tile_request(
  self,
) {
  self
}

///|
pub extend RequestBuilders_TileRequest with IsRequestBuilders_TileRequest::{
  as_request_builders_tile_request,
}

///|
pub impl @JavaLang.IsObject for RequestBuilders_TileRequest with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RequestBuilders_TileRequest with @JavaLang.IsObject::{as_object}

///|
let m_request_builders_tile_request__current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"getCurrentState", b"()Landroidx/wear/protolayout/StateBuilders$State;",
  false,
)

///|
/// Gets the `androidx.wear.protolayout.StateBuilders.State` that should be used when building the tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#getCurrentState()>
pub fn RequestBuilders_TileRequest::current_state(
  self : RequestBuilders_TileRequest,
) -> @AndroidxWearProtolayout.StateBuilders_State {
  let value = m_request_builders_tile_request__current_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayout.StateBuilders_State::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearProtolayout.StateBuilders_State::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request__device_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"getDeviceConfiguration",
  b"()Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;", false,
)

///|
/// Gets the `androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the tile update.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#getDeviceConfiguration()>
pub fn RequestBuilders_TileRequest::device_configuration(
  self : RequestBuilders_TileRequest,
) -> @AndroidxWearProtolayout.DeviceParametersBuilders_DeviceParameters {
  let value = m_request_builders_tile_request__device_configuration.invoke_obj_0(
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
let m_request_builders_tile_request__device_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"getDeviceParameters", b"()Landroidx/wear/tiles/DeviceParametersBuilders$DeviceParameters;",
  false,
)

///|
/// Gets the `androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the tile update.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#getDeviceParameters()>
pub fn RequestBuilders_TileRequest::device_parameters(
  self : RequestBuilders_TileRequest,
) -> DeviceParametersBuilders_DeviceParameters? {
  let value = m_request_builders_tile_request__device_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(DeviceParametersBuilders_DeviceParameters::from_jobject(obj))
  }
}

///|
let m_request_builders_tile_request__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"fromProto", b"(Landroidx/wear/tiles/proto/RequestProto$TileRequest;)Landroidx/wear/tiles/RequestBuilders$TileRequest;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#fromProto(androidx.wear.tiles.proto.RequestProto.TileRequest)>
pub fn[T : @AndroidxWearTilesProto.IsRequestProto_TileRequest] RequestBuilders_TileRequest::from_proto(
  proto : T,
) -> RequestBuilders_TileRequest {
  let value = m_request_builders_tile_request__from_proto.invoke_static_obj_obj(
    proto.as_request_proto_tile_request().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RequestBuilders_TileRequest::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"getState", b"()Landroidx/wear/tiles/StateBuilders$State;",
  false,
)

///|
/// Gets the `androidx.wear.tiles.StateBuilders.State` that should be used when building the tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#getState()>
pub fn RequestBuilders_TileRequest::state(
  self : RequestBuilders_TileRequest,
) -> StateBuilders_State? {
  let value = m_request_builders_tile_request__state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StateBuilders_State::from_jobject(obj))
  }
}

///|
let m_request_builders_tile_request__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"getTileId", b"()I", false,
)

///|
/// Gets the instance ID of the tile being requested, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#getTileId()>
pub fn RequestBuilders_TileRequest::tile_id(
  self : RequestBuilders_TileRequest,
) -> Int32 {
  let value = m_request_builders_tile_request__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_request_builders_tile_request__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"toProto", b"()Landroidx/wear/tiles/proto/RequestProto$TileRequest;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#toProto()>
pub fn RequestBuilders_TileRequest::to_proto(
  self : RequestBuilders_TileRequest,
) -> @AndroidxWearTilesProto.RequestProto_TileRequest {
  let value = m_request_builders_tile_request__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.RequestProto_TileRequest::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.RequestProto_TileRequest::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest#toString()>
pub fn RequestBuilders_TileRequest::to_string_(
  self : RequestBuilders_TileRequest,
) -> String {
  let value = m_request_builders_tile_request__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] RequestBuilders_TileRequest::cast(
  obj : T,
) -> RequestBuilders_TileRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
