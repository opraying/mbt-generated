///|
/// Builder for `SpanImage`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$SpanImage$Builder
pub struct LayoutElementBuilders_SpanImage_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanImage_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanImage_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_SpanImage_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanImage_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanImage_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanImage_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanImage_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_SpanImage_Builder {
  fn as_layout_element_builders_span_image_builder(Self) -> LayoutElementBuilders_SpanImage_Builder
}

///|
pub impl IsLayoutElementBuilders_SpanImage_Builder for LayoutElementBuilders_SpanImage_Builder with fn as_layout_element_builders_span_image_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with IsLayoutElementBuilders_SpanImage_Builder::{
  as_layout_element_builders_span_image_builder,
}

///|
pub impl IsLayoutElementBuilders_Span_Builder for LayoutElementBuilders_SpanImage_Builder with fn as_layout_element_builders_span_builder(
  self,
) {
  LayoutElementBuilders_Span_Builder::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with IsLayoutElementBuilders_Span_Builder::{
  as_layout_element_builders_span_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanImage_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanImage_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_span_image_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#build()>
pub fn LayoutElementBuilders_SpanImage_Builder::build(
  self : LayoutElementBuilders_SpanImage_Builder,
) -> LayoutElementBuilders_SpanImage {
  let value = m_layout_element_builders_span_image_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_SpanImage::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#Builder()>
pub fn LayoutElementBuilders_SpanImage_Builder::new() -> LayoutElementBuilders_SpanImage_Builder {
  let made = m_layout_element_builders_span_image_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_span_image_builder__set_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setAlignment",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets alignment of this image within the line height of the surrounding Spannable}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setAlignment(androidx.wear.protolayout.LayoutElementBuilders.SpanVerticalAlignmentProp)>
pub fn[T : IsLayoutElementBuilders_SpanVerticalAlignmentProp] LayoutElementBuilders_SpanImage_Builder::set_alignment(
  self : LayoutElementBuilders_SpanImage_Builder,
  alignment : T,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_alignment.invoke_obj_obj(
    self.0,
    alignment
    .as_layout_element_builders_span_vertical_alignment_prop()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_alignment_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setAlignment",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;", false,
)

///|
/// Sets alignment of this image within the line height of the surrounding Spannable}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setAlignment(int)>
pub fn LayoutElementBuilders_SpanImage_Builder::set_alignment_int(
  self : LayoutElementBuilders_SpanImage_Builder,
  alignment : Int32,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_alignment_int.invoke_obj_i32(
    self.0,
    alignment,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets the height of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setHeight(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] LayoutElementBuilders_SpanImage_Builder::set_height(
  self : LayoutElementBuilders_SpanImage_Builder,
  height : T,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_height.invoke_obj_obj(
    self.0,
    height.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setModifiers",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$SpanModifiers;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setModifiers(androidx.wear.protolayout.ModifiersBuilders.SpanModifiers)>
pub fn[T : IsModifiersBuilders_SpanModifiers] LayoutElementBuilders_SpanImage_Builder::set_modifiers(
  self : LayoutElementBuilders_SpanImage_Builder,
  modifiers : T,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_modifiers.invoke_obj_obj(
    self.0,
    modifiers.as_modifiers_builders_span_modifiers().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_resource_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setResourceId",
  b"(Landroidx/wear/protolayout/TypeBuilders$StringProp;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setResourceId(androidx.wear.protolayout.TypeBuilders.StringProp)>
pub fn[T : IsTypeBuilders_StringProp] LayoutElementBuilders_SpanImage_Builder::set_resource_id(
  self : LayoutElementBuilders_SpanImage_Builder,
  resource_id : T,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_resource_id.invoke_obj_obj(
    self.0,
    resource_id.as_type_builders_string_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_resource_id_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setResourceId",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets the resource_id of the image to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setResourceId(java.lang.String)>
pub fn LayoutElementBuilders_SpanImage_Builder::set_resource_id_string(
  self : LayoutElementBuilders_SpanImage_Builder,
  resource_id : String,
) -> LayoutElementBuilders_SpanImage_Builder {
  let args = m_layout_element_builders_span_image_builder__set_resource_id_string.borrow_args(
    1,
  )
  args.set_string(0, resource_id)
  let value = m_layout_element_builders_span_image_builder__set_resource_id_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_span_image_builder__set_resource_id_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_image_builder__set_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder", b"setWidth",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanImage$Builder;",
  false,
)

///|
/// Sets the width of this image.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanImage.Builder#setWidth(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] LayoutElementBuilders_SpanImage_Builder::set_width(
  self : LayoutElementBuilders_SpanImage_Builder,
  width : T,
) -> LayoutElementBuilders_SpanImage_Builder {
  let value = m_layout_element_builders_span_image_builder__set_width.invoke_obj_obj(
    self.0,
    width.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanImage_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_SpanImage_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanImage_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_SpanImage_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
