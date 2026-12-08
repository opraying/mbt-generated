///|
/// Builder for `ResourcesRequest`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder>
/// java: androidx.wear.tiles.RequestBuilders$ResourcesRequest$Builder
pub struct RequestBuilders_ResourcesRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest_Builder with fn from_jobject(
  obj,
) {
  RequestBuilders_ResourcesRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RequestBuilders_ResourcesRequest_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder")
}

///|
pub impl Eq for RequestBuilders_ResourcesRequest_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RequestBuilders_ResourcesRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RequestBuilders_ResourcesRequest_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with Eq::{equal, not_equal}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RequestBuilders_ResourcesRequest_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RequestBuilders_ResourcesRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRequestBuilders_ResourcesRequest_Builder {
  fn as_request_builders_resources_request_builder(Self) -> RequestBuilders_ResourcesRequest_Builder
}

///|
pub impl IsRequestBuilders_ResourcesRequest_Builder for RequestBuilders_ResourcesRequest_Builder with fn as_request_builders_resources_request_builder(
  self,
) {
  self
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with IsRequestBuilders_ResourcesRequest_Builder::{
  as_request_builders_resources_request_builder,
}

///|
pub impl @JavaLang.IsObject for RequestBuilders_ResourcesRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RequestBuilders_ResourcesRequest_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_request_builders_resources_request_builder__add_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"addResourceId",
  b"(Ljava/lang/String;)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder;",
  false,
)

///|
/// Adds one item to requested resource IDs.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#addResourceId(java.lang.String)>
pub fn RequestBuilders_ResourcesRequest_Builder::add_resource_id(
  self : RequestBuilders_ResourcesRequest_Builder,
  resource_id : String,
) -> RequestBuilders_ResourcesRequest_Builder {
  let args = m_request_builders_resources_request_builder__add_resource_id.borrow_args(
    1,
  )
  args.set_string(0, resource_id)
  let value = m_request_builders_resources_request_builder__add_resource_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_request_builders_resources_request_builder__add_resource_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"build", b"()Landroidx/wear/tiles/RequestBuilders$ResourcesRequest;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#build()>
pub fn RequestBuilders_ResourcesRequest_Builder::build(
  self : RequestBuilders_ResourcesRequest_Builder,
) -> RequestBuilders_ResourcesRequest {
  let value = m_request_builders_resources_request_builder__build.invoke_obj_0(
    self.0,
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
let m_request_builders_resources_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#Builder()>
pub fn RequestBuilders_ResourcesRequest_Builder::new() -> RequestBuilders_ResourcesRequest_Builder {
  let made = m_request_builders_resources_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_request_builders_resources_request_builder__set_device_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"setDeviceConfiguration",
  b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters` object describing the device requesting the resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#setDeviceConfiguration(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : @AndroidxWearProtolayout.IsDeviceParametersBuilders_DeviceParameters] RequestBuilders_ResourcesRequest_Builder::set_device_configuration(
  self : RequestBuilders_ResourcesRequest_Builder,
  device_configuration : T,
) -> RequestBuilders_ResourcesRequest_Builder {
  let value = m_request_builders_resources_request_builder__set_device_configuration.invoke_obj_obj(
    self.0,
    device_configuration
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request_builder__set_device_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"setDeviceParameters",
  b"(Landroidx/wear/tiles/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters` describing the device requesting the resources.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#setDeviceParameters(androidx.wear.tiles.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] RequestBuilders_ResourcesRequest_Builder::set_device_parameters(
  self : RequestBuilders_ResourcesRequest_Builder,
  device_parameters : T,
) -> RequestBuilders_ResourcesRequest_Builder {
  let value = m_request_builders_resources_request_builder__set_device_parameters.invoke_obj_obj(
    self.0,
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request_builder__set_tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"setTileId",
  b"(I)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder;", false,
)

///|
/// Sets the ID of the tile for which resources are being requested.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#setTileId(int)>
pub fn RequestBuilders_ResourcesRequest_Builder::set_tile_id(
  self : RequestBuilders_ResourcesRequest_Builder,
  tile_id : Int32,
) -> RequestBuilders_ResourcesRequest_Builder {
  let value = m_request_builders_resources_request_builder__set_tile_id.invoke_obj_i32(
    self.0,
    tile_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
  }
}

///|
let m_request_builders_resources_request_builder__set_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder", b"setVersion",
  b"(Ljava/lang/String;)Landroidx/wear/tiles/RequestBuilders$ResourcesRequest$Builder;",
  false,
)

///|
/// Sets the version of the resources being fetched.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/RequestBuilders.ResourcesRequest.Builder#setVersion(java.lang.String)>
pub fn RequestBuilders_ResourcesRequest_Builder::set_version(
  self : RequestBuilders_ResourcesRequest_Builder,
  version : String,
) -> RequestBuilders_ResourcesRequest_Builder {
  let args = m_request_builders_resources_request_builder__set_version.borrow_args(
    1,
  )
  args.set_string(0, version)
  let value = m_request_builders_resources_request_builder__set_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_request_builders_resources_request_builder__set_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RequestBuilders_ResourcesRequest_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RequestBuilders_ResourcesRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RequestBuilders_ResourcesRequest_Builder::cast(
  obj : T,
) -> RequestBuilders_ResourcesRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
