///|
/// Builder for `TileRequest`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder>
/// java: androidx.wear.tiles.RequestBuilders$TileRequest$Builder
pub struct RequestBuilders_TileRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest_Builder with fn from_jobject(
  obj,
) {
  RequestBuilders_TileRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_TileRequest_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder")
}

///|
pub impl Eq for RequestBuilders_TileRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RequestBuilders_TileRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestBuilders_TileRequest_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestBuilders_TileRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestBuilders_TileRequest_Builder with Eq::{equal, not_equal}

///|
pub extend RequestBuilders_TileRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend RequestBuilders_TileRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RequestBuilders_TileRequest_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RequestBuilders_TileRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestBuilders_TileRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestBuilders_TileRequest_Builder {
  fn as_request_builders_tile_request_builder(Self) -> RequestBuilders_TileRequest_Builder
}

///|
pub impl IsRequestBuilders_TileRequest_Builder for RequestBuilders_TileRequest_Builder with fn as_request_builders_tile_request_builder(
  self,
) {
  self
}

///|
pub extend RequestBuilders_TileRequest_Builder with IsRequestBuilders_TileRequest_Builder::{
  as_request_builders_tile_request_builder,
}

///|
pub impl @JavaLang.IsObject for RequestBuilders_TileRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RequestBuilders_TileRequest_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_request_builders_tile_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"build", b"()Landroidx/wear/tiles/RequestBuilders$TileRequest;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#build()>
pub fn RequestBuilders_TileRequest_Builder::build(
  self : RequestBuilders_TileRequest_Builder,
) -> RequestBuilders_TileRequest {
  let value = m_request_builders_tile_request_builder__build.invoke_obj_0(
    self.0,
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
let m_request_builders_tile_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#Builder()>
pub fn RequestBuilders_TileRequest_Builder::new() -> RequestBuilders_TileRequest_Builder {
  let made = m_request_builders_tile_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_request_builders_tile_request_builder__set_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"setCurrentState",
  b"(Landroidx/wear/protolayout/StateBuilders$State;)Landroidx/wear/tiles/RequestBuilders$TileRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.protolayout.StateBuilders.State` that should be used when building the tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#setCurrentState(androidx.wear.protolayout.StateBuilders.State)>
pub fn[T : @AndroidxWearProtolayout.IsStateBuilders_State] RequestBuilders_TileRequest_Builder::set_current_state(
  self : RequestBuilders_TileRequest_Builder,
  current_state : T,
) -> RequestBuilders_TileRequest_Builder {
  let value = m_request_builders_tile_request_builder__set_current_state.invoke_obj_obj(
    self.0,
    current_state.as_state_builders_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request_builder__set_device_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"setDeviceConfiguration",
  b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/tiles/RequestBuilders$TileRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the tile update.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#setDeviceConfiguration(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : @AndroidxWearProtolayout.IsDeviceParametersBuilders_DeviceParameters] RequestBuilders_TileRequest_Builder::set_device_configuration(
  self : RequestBuilders_TileRequest_Builder,
  device_configuration : T,
) -> RequestBuilders_TileRequest_Builder {
  let value = m_request_builders_tile_request_builder__set_device_configuration.invoke_obj_obj(
    self.0,
    device_configuration
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request_builder__set_device_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"setDeviceParameters",
  b"(Landroidx/wear/tiles/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/tiles/RequestBuilders$TileRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters` describing the device requesting the tile update.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#setDeviceParameters(androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] RequestBuilders_TileRequest_Builder::set_device_parameters(
  self : RequestBuilders_TileRequest_Builder,
  device_parameters : T,
) -> RequestBuilders_TileRequest_Builder {
  let value = m_request_builders_tile_request_builder__set_device_parameters.invoke_obj_obj(
    self.0,
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request_builder__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"setState", b"(Landroidx/wear/tiles/StateBuilders$State;)Landroidx/wear/tiles/RequestBuilders$TileRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.tiles.StateBuilders.State` that should be used when building the tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#setState(androidx.wear.tiles.StateBuilders.State)>
pub fn[T : IsStateBuilders_State] RequestBuilders_TileRequest_Builder::set_state(
  self : RequestBuilders_TileRequest_Builder,
  state : T,
) -> RequestBuilders_TileRequest_Builder {
  let value = m_request_builders_tile_request_builder__set_state.invoke_obj_obj(
    self.0,
    state.as_state_builders_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_tile_request_builder__set_tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$TileRequest$Builder", b"setTileId", b"(I)Landroidx/wear/tiles/RequestBuilders$TileRequest$Builder;",
  false,
)

///|
/// Sets the ID of the tile being requested.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.TileRequest.Builder#setTileId(int)>
pub fn RequestBuilders_TileRequest_Builder::set_tile_id(
  self : RequestBuilders_TileRequest_Builder,
  tile_id : Int32,
) -> RequestBuilders_TileRequest_Builder {
  let value = m_request_builders_tile_request_builder__set_tile_id.invoke_obj_i32(
    self.0,
    tile_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_TileRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_TileRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RequestBuilders_TileRequest_Builder::cast(
  obj : T,
) -> RequestBuilders_TileRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
