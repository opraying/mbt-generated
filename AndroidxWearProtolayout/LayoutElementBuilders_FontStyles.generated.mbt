///|
/// Font styles, currently set up to match Wear's font styling.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontStyles
pub struct LayoutElementBuilders_FontStyles(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyles with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyles with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontStyles(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyles with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles")
}

///|
pub impl Eq for LayoutElementBuilders_FontStyles with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontStyles with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontStyles with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontStyles with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontStyles with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontStyles with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontStyles with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontStyles with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontStyles",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontStyles with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontStyles {
  fn as_layout_element_builders_font_styles(Self) -> LayoutElementBuilders_FontStyles
}

///|
pub impl IsLayoutElementBuilders_FontStyles for LayoutElementBuilders_FontStyles with fn as_layout_element_builders_font_styles(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontStyles with IsLayoutElementBuilders_FontStyles::{
  as_layout_element_builders_font_styles,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontStyles with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontStyles with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_font_styles__body1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"body1", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for large body text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#body1(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::body1(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__body1.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__body2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"body2", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for medium body text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#body2(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::body2(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__body2.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"button", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for button text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#button(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::button(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__button.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__caption1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"caption1", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for large caption text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#caption1(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::caption1(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__caption1.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__caption2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"caption2", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for medium caption text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#caption2(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::caption2(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__caption2.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__display1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"display1", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for large display text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#display1(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::display1(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__display1.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__display2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"display2", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for medium display text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#display2(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::display2(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__display2.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__display3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"display3", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for small display text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#display3(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::display3(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__display3.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__title1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"title1", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for large title text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#title1(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::title1(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__title1.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__title2 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"title2", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for medium title text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#title2(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::title2(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__title2.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_styles__title3 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyles", b"title3", b"(Landroidx/wear/protolayout/DeviceParametersBuilders$DeviceParameters;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  true,
)

///|
/// Font style for small title text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyles#title3(androidx.wear.protolayout.DeviceParametersBuilders.DeviceParameters)>
pub fn[T : IsDeviceParametersBuilders_DeviceParameters] LayoutElementBuilders_FontStyles::title3(
  device_parameters : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_styles__title3.invoke_static_obj_obj(
    device_parameters
    .as_device_parameters_builders_device_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontStyles::cast(
  obj : T,
) -> LayoutElementBuilders_FontStyles? {
  @JniRuntime.cast(obj.as_jobject())
}
