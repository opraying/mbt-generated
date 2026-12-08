///|
/// Builder for `DeviceParameters`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder>
/// java: androidx.wear.protolayout.DeviceParametersBuilders$DeviceParameters$Builder
pub struct DeviceParametersBuilders_DeviceParameters_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters_Builder with fn from_jobject(
  obj,
) {
  DeviceParametersBuilders_DeviceParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeviceParametersBuilders_DeviceParameters_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  )
}

///|
pub impl Eq for DeviceParametersBuilders_DeviceParameters_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DeviceParametersBuilders_DeviceParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeviceParametersBuilders_DeviceParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DeviceParametersBuilders_DeviceParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DeviceParametersBuilders_DeviceParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDeviceParametersBuilders_DeviceParameters_Builder {
  fn as_device_parameters_builders_device_parameters_builder(Self) -> DeviceParametersBuilders_DeviceParameters_Builder
}

///|
pub impl IsDeviceParametersBuilders_DeviceParameters_Builder for DeviceParametersBuilders_DeviceParameters_Builder with fn as_device_parameters_builders_device_parameters_builder(
  self,
) {
  self
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with IsDeviceParametersBuilders_DeviceParameters_Builder::{
  as_device_parameters_builders_device_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for DeviceParametersBuilders_DeviceParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeviceParametersBuilders_DeviceParameters_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_device_parameters_builders_device_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"build", b"()Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#build()>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::build(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
) -> DeviceParametersBuilders_DeviceParameters {
  let value = m_device_parameters_builders_device_parameters_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DeviceParametersBuilders_DeviceParameters::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#Builder()>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::new() -> DeviceParametersBuilders_DeviceParameters_Builder {
  let made = m_device_parameters_builders_device_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setCapabilities", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$Capabilities;)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets renderer supported `Capabilities`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setCapabilities(androidx.wear.protolayout.DeviceParametersBuilders.Capabilities)>
pub fn[T : IsDeviceParametersBuilders_Capabilities] DeviceParametersBuilders_DeviceParameters_Builder::set_capabilities(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  capabilities : T,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_capabilities.invoke_obj_obj(
    self.0,
    capabilities.as_device_parameters_builders_capabilities().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_device_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setDevicePlatform", b"(I)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets the platform of the device.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setDevicePlatform(int)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_device_platform(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  device_platform : Int32,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_device_platform.invoke_obj_i32(
    self.0,
    device_platform,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_font_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setFontScale", b"(F)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets current user preference for the scaling factor for fonts displayed on the display.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setFontScale(float)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_font_scale(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  font_scale : Float,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let args = m_device_parameters_builders_device_parameters_builder__set_font_scale.borrow_args(
    1,
  )
  args.set_f32(0, font_scale)
  let value = m_device_parameters_builders_device_parameters_builder__set_font_scale.invoke_obj(
    self.0,
    args,
  )
  m_device_parameters_builders_device_parameters_builder__set_font_scale.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_renderer_schema_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setRendererSchemaVersion", b"(Landroidx/wear/protolayout/expression/VersionBuilders$VersionInfo;)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets the maximum schema version supported by the current renderer.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setRendererSchemaVersion(androidx.wear.protolayout.expression.VersionBuilders.VersionInfo)>
pub fn[T : @AndroidxWearProtolayoutExpression.IsVersionBuilders_VersionInfo] DeviceParametersBuilders_DeviceParameters_Builder::set_renderer_schema_version(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  renderer_schema_version : T,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_renderer_schema_version.invoke_obj_obj(
    self.0,
    renderer_schema_version.as_version_builders_version_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_screen_density : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setScreenDensity", b"(F)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets density of the display.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setScreenDensity(float)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_screen_density(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  screen_density : Float,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let args = m_device_parameters_builders_device_parameters_builder__set_screen_density.borrow_args(
    1,
  )
  args.set_f32(0, screen_density)
  let value = m_device_parameters_builders_device_parameters_builder__set_screen_density.invoke_obj(
    self.0,
    args,
  )
  m_device_parameters_builders_device_parameters_builder__set_screen_density.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_screen_height_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setScreenHeightDp", b"(I)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets height of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setScreenHeightDp(int)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_screen_height_dp(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  screen_height_dp : Int32,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_screen_height_dp.invoke_obj_i32(
    self.0,
    screen_height_dp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_screen_shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setScreenShape", b"(I)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets the shape of the device's screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setScreenShape(int)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_screen_shape(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  screen_shape : Int32,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_screen_shape.invoke_obj_i32(
    self.0,
    screen_shape,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
let m_device_parameters_builders_device_parameters_builder__set_screen_width_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder",
  b"setScreenWidthDp", b"(I)Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters$Builder;",
  false,
)

///|
/// Sets width of the device's screen in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/DeviceParametersBuilders.DeviceParameters.Builder#setScreenWidthDp(int)>
pub fn DeviceParametersBuilders_DeviceParameters_Builder::set_screen_width_dp(
  self : DeviceParametersBuilders_DeviceParameters_Builder,
  screen_width_dp : Int32,
) -> DeviceParametersBuilders_DeviceParameters_Builder {
  let value = m_device_parameters_builders_device_parameters_builder__set_screen_width_dp.invoke_obj_i32(
    self.0,
    screen_width_dp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DeviceParametersBuilders_DeviceParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeviceParametersBuilders_DeviceParameters_Builder::cast(
  obj : T,
) -> DeviceParametersBuilders_DeviceParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
