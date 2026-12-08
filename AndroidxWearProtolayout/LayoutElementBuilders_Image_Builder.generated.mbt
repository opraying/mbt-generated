///|
/// Builder for `Image`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Image$Builder
pub struct LayoutElementBuilders_Image_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Image_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Image_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_Image_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Image_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Image_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Image_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Image_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Image_Builder with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Image_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Image_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Image_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Image_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Image_Builder {
  fn as_layout_element_builders_image_builder(Self) -> LayoutElementBuilders_Image_Builder
}

///|
pub impl IsLayoutElementBuilders_Image_Builder for LayoutElementBuilders_Image_Builder with fn as_layout_element_builders_image_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Image_Builder with IsLayoutElementBuilders_Image_Builder::{
  as_layout_element_builders_image_builder,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement_Builder for LayoutElementBuilders_Image_Builder with fn as_layout_element_builders_layout_element_builder(
  self,
) {
  LayoutElementBuilders_LayoutElement_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Image_Builder with IsLayoutElementBuilders_LayoutElement_Builder::{
  as_layout_element_builders_layout_element_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Image_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Image_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_image_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"build", b"()Landroidx/wear/protolayout/LayoutElementBuilders$Image;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#build()>
pub fn LayoutElementBuilders_Image_Builder::build(
  self : LayoutElementBuilders_Image_Builder,
) -> LayoutElementBuilders_Image {
  let value = m_layout_element_builders_image_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Image::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#Builder()>
pub fn LayoutElementBuilders_Image_Builder::new() -> LayoutElementBuilders_Image_Builder {
  let made = m_layout_element_builders_image_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_image_builder__set_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setColorFilter",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$ColorFilter;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets filtering parameters for this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setColorFilter(androidx.wear.protolayout.LayoutElementBuilders.ColorFilter)>
pub fn[T : IsLayoutElementBuilders_ColorFilter] LayoutElementBuilders_Image_Builder::set_color_filter(
  self : LayoutElementBuilders_Image_Builder,
  color_filter : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_color_filter.invoke_obj_obj(
    self.0,
    color_filter.as_layout_element_builders_color_filter().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_content_scale_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setContentScaleMode",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets how to scale the image resource inside the bounds specified by width/height if its size does not match those bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setContentScaleMode(androidx.wear.protolayout.LayoutElementBuilders.ContentScaleModeProp)>
pub fn[T : IsLayoutElementBuilders_ContentScaleModeProp] LayoutElementBuilders_Image_Builder::set_content_scale_mode(
  self : LayoutElementBuilders_Image_Builder,
  content_scale_mode : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_content_scale_mode.invoke_obj_obj(
    self.0,
    content_scale_mode
    .as_layout_element_builders_content_scale_mode_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_content_scale_mode_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setContentScaleMode",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;", false,
)

///|
/// Sets how to scale the image resource inside the bounds specified by width/height if its size does not match those bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setContentScaleMode(int)>
pub fn LayoutElementBuilders_Image_Builder::set_content_scale_mode_int(
  self : LayoutElementBuilders_Image_Builder,
  content_scale_mode : Int32,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_content_scale_mode_int.invoke_obj_i32(
    self.0,
    content_scale_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$ImageDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets the height of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setHeight(androidx.wear.protolayout.DimensionBuilders.ImageDimension)>
pub fn[T : IsDimensionBuilders_ImageDimension] LayoutElementBuilders_Image_Builder::set_height(
  self : LayoutElementBuilders_Image_Builder,
  height : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_image_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.Modifiers)>
pub fn[T : IsModifiersBuilders_Modifiers] LayoutElementBuilders_Image_Builder::set_modifiers(
  self : LayoutElementBuilders_Image_Builder,
  modifiers : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setResourceId",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setResourceId(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] LayoutElementBuilders_Image_Builder::set_resource_id(
  self : LayoutElementBuilders_Image_Builder,
  resource_id : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_resource_id.invoke_obj_obj(
    self.0,
    resource_id.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_resource_id_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setResourceId",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setResourceId(java.lang.String)>
pub fn LayoutElementBuilders_Image_Builder::set_resource_id_string(
  self : LayoutElementBuilders_Image_Builder,
  resource_id : String,
) -> LayoutElementBuilders_Image_Builder {
  let args = m_layout_element_builders_image_builder__set_resource_id_string.borrow_args(
    1,
  )
  args.set_string(0, resource_id)
  let value = m_layout_element_builders_image_builder__set_resource_id_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_image_builder__set_resource_id_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_image_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Image$Builder", b"setWidth",
  b"(Landroidx/wear/protolayout/DimensionBuilders$ImageDimension;)Landroidx/wear/protolayout/LayoutElementBuilders$Image$Builder;",
  false,
)

///|
/// Sets the width of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Image.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.ImageDimension)>
pub fn[T : IsDimensionBuilders_ImageDimension] LayoutElementBuilders_Image_Builder::set_width(
  self : LayoutElementBuilders_Image_Builder,
  width : T,
) -> LayoutElementBuilders_Image_Builder {
  let value = m_layout_element_builders_image_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_image_dimension().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Image_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_Image_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Image_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_Image_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
