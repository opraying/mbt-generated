///|
/// Builder for `FontStyle`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontStyle$Builder
pub struct LayoutElementBuilders_FontStyle_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_Builder with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontStyle_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder")
}

///|
pub impl Eq for LayoutElementBuilders_FontStyle_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontStyle_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontStyle_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontStyle_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontStyle_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontStyle_Builder {
  fn as_layout_element_builders_font_style_builder(Self) -> LayoutElementBuilders_FontStyle_Builder
}

///|
pub impl IsLayoutElementBuilders_FontStyle_Builder for LayoutElementBuilders_FontStyle_Builder with fn as_layout_element_builders_font_style_builder(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with IsLayoutElementBuilders_FontStyle_Builder::{
  as_layout_element_builders_font_style_builder,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontStyle_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontStyle_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_style_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"build",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#build()>
pub fn LayoutElementBuilders_FontStyle_Builder::build(
  self : LayoutElementBuilders_FontStyle_Builder,
) -> LayoutElementBuilders_FontStyle {
  let value = m_layout_element_builders_font_style_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontStyle::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_style_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#Builder()>
pub fn LayoutElementBuilders_FontStyle_Builder::new() -> LayoutElementBuilders_FontStyle_Builder {
  let made = m_layout_element_builders_font_style_builder__new.invoke_new_0()
  match made {
    Some(obj) => LayoutElementBuilders_FontStyle_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_layout_element_builders_font_style_builder__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setColor",
  b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the text color.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setColor(androidx.wear.protolayout.ColorBuilders.ColorProp)>
pub fn[T : IsColorBuilders_ColorProp] LayoutElementBuilders_FontStyle_Builder::set_color(
  self : LayoutElementBuilders_FontStyle_Builder,
  color : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_color.invoke_obj_obj(
    self.0,
    color.as_color_builders_color_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_italic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setItalic",
  b"(Landroidx/wear/protolayout/TypeBuilders$BoolProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets whether the text should be rendered in a italic typeface.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setItalic(androidx.wear.protolayout.TypeBuilders.BoolProp)>
pub fn[T : IsTypeBuilders_BoolProp] LayoutElementBuilders_FontStyle_Builder::set_italic(
  self : LayoutElementBuilders_FontStyle_Builder,
  italic : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_italic.invoke_obj_obj(
    self.0,
    italic.as_type_builders_bool_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_italic_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setItalic",
  b"(Z)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;", false,
)

///|
/// Sets whether the text should be rendered in a italic typeface.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setItalic(boolean)>
pub fn LayoutElementBuilders_FontStyle_Builder::set_italic_bool(
  self : LayoutElementBuilders_FontStyle_Builder,
  italic : Bool,
) -> LayoutElementBuilders_FontStyle_Builder {
  let args = m_layout_element_builders_font_style_builder__set_italic_bool.borrow_args(
    1,
  )
  args.set_bool(0, italic)
  let value = m_layout_element_builders_font_style_builder__set_italic_bool.invoke_obj(
    self.0,
    args,
  )
  m_layout_element_builders_font_style_builder__set_italic_bool.release_args()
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
let m_layout_element_builders_font_style_builder__set_letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setLetterSpacing",
  b"(Landroidx/wear/protolayout/DimensionBuilders$EmProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the text letter-spacing.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setLetterSpacing(androidx.wear.protolayout.DimensionBuilders.EmProp)>
pub fn[T : IsDimensionBuilders_EmProp] LayoutElementBuilders_FontStyle_Builder::set_letter_spacing(
  self : LayoutElementBuilders_FontStyle_Builder,
  letter_spacing : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_letter_spacing.invoke_obj_obj(
    self.0,
    letter_spacing.as_dimension_builders_em_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_preferred_font_families : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setPreferredFontFamilies",
  b"(Ljava/lang/String;[Ljava/lang/String;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the preferred font families for this `FontStyle`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setPreferredFontFamilies(java.lang.String,%20java.lang.String[])>
pub fn LayoutElementBuilders_FontStyle_Builder::set_preferred_font_families(
  self : LayoutElementBuilders_FontStyle_Builder,
  font_family : String,
  fallbacks : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> LayoutElementBuilders_FontStyle_Builder {
  let args = m_layout_element_builders_font_style_builder__set_preferred_font_families.borrow_args(
    2,
  )
  args.set_string(0, font_family)
  let held1 = fallbacks.as_jobject()
  args.set_obj(1, held1)
  let value = m_layout_element_builders_font_style_builder__set_preferred_font_families.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_layout_element_builders_font_style_builder__set_preferred_font_families.release_args()
  @JniRuntime.keepalive(held1)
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
let m_layout_element_builders_font_style_builder__set_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setSettings",
  b"([Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the collection of font settings to be applied.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setSettings(androidx.wear.protolayout.LayoutElementBuilders.FontSetting[])>
pub fn LayoutElementBuilders_FontStyle_Builder::set_settings(
  self : LayoutElementBuilders_FontStyle_Builder,
  settings : @JniRuntime.JObjectArray[LayoutElementBuilders_FontSetting],
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_settings.invoke_obj_obj(
    self.0,
    settings.as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setSize",
  b"(Landroidx/wear/protolayout/DimensionBuilders$SpProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the size of the font, in scaled pixels (sp).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setSize(androidx.wear.protolayout.DimensionBuilders.SpProp)>
pub fn[T : IsDimensionBuilders_SpProp] LayoutElementBuilders_FontStyle_Builder::set_size(
  self : LayoutElementBuilders_FontStyle_Builder,
  size : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_size.invoke_obj_obj(
    self.0,
    size.as_dimension_builders_sp_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setSizes",
  b"([I)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;", false,
)

///|
/// Sets the available sizes of the font, in scaled pixels (sp).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setSizes(int[])>
pub fn LayoutElementBuilders_FontStyle_Builder::set_sizes(
  self : LayoutElementBuilders_FontStyle_Builder,
  sizes : @JniRuntime.JIntArray,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_sizes.invoke_obj_obj(
    self.0,
    sizes.as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_underline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setUnderline",
  b"(Landroidx/wear/protolayout/TypeBuilders$BoolProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets whether the text should be rendered with an underline.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setUnderline(androidx.wear.protolayout.TypeBuilders.BoolProp)>
pub fn[T : IsTypeBuilders_BoolProp] LayoutElementBuilders_FontStyle_Builder::set_underline(
  self : LayoutElementBuilders_FontStyle_Builder,
  underline : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_underline.invoke_obj_obj(
    self.0,
    underline.as_type_builders_bool_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_underline_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setUnderline",
  b"(Z)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;", false,
)

///|
/// Sets whether the text should be rendered with an underline.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setUnderline(boolean)>
pub fn LayoutElementBuilders_FontStyle_Builder::set_underline_bool(
  self : LayoutElementBuilders_FontStyle_Builder,
  underline : Bool,
) -> LayoutElementBuilders_FontStyle_Builder {
  let args = m_layout_element_builders_font_style_builder__set_underline_bool.borrow_args(
    1,
  )
  args.set_bool(0, underline)
  let value = m_layout_element_builders_font_style_builder__set_underline_bool.invoke_obj(
    self.0,
    args,
  )
  m_layout_element_builders_font_style_builder__set_underline_bool.release_args()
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
let m_layout_element_builders_font_style_builder__set_variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setVariant",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$FontVariantProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the variant of a font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setVariant(androidx.wear.protolayout.LayoutElementBuilders.FontVariantProp)>
pub fn[T : IsLayoutElementBuilders_FontVariantProp] LayoutElementBuilders_FontStyle_Builder::set_variant(
  self : LayoutElementBuilders_FontStyle_Builder,
  variant : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_variant.invoke_obj_obj(
    self.0,
    variant.as_layout_element_builders_font_variant_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_variant_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setVariant",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;", false,
)

///|
/// Sets the variant of a font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setVariant(int)>
pub fn LayoutElementBuilders_FontStyle_Builder::set_variant_int(
  self : LayoutElementBuilders_FontStyle_Builder,
  variant : Int32,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_variant_int.invoke_obj_i32(
    self.0,
    variant,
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
let m_layout_element_builders_font_style_builder__set_weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setWeight",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$FontWeightProp;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;",
  false,
)

///|
/// Sets the weight of the font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setWeight(androidx.wear.protolayout.LayoutElementBuilders.FontWeightProp)>
pub fn[T : IsLayoutElementBuilders_FontWeightProp] LayoutElementBuilders_FontStyle_Builder::set_weight(
  self : LayoutElementBuilders_FontStyle_Builder,
  weight : T,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_weight.invoke_obj_obj(
    self.0,
    weight.as_layout_element_builders_font_weight_prop().as_jobject(),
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
let m_layout_element_builders_font_style_builder__set_weight_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder", b"setWeight",
  b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle$Builder;", false,
)

///|
/// Sets the weight of the font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle.Builder#setWeight(int)>
pub fn LayoutElementBuilders_FontStyle_Builder::set_weight_int(
  self : LayoutElementBuilders_FontStyle_Builder,
  weight : Int32,
) -> LayoutElementBuilders_FontStyle_Builder {
  let value = m_layout_element_builders_font_style_builder__set_weight_int.invoke_obj_i32(
    self.0,
    weight,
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontStyle_Builder::cast(
  obj : T,
) -> LayoutElementBuilders_FontStyle_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
