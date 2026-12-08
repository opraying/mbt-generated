///|
/// The styling of a font (e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontStyle
pub struct LayoutElementBuilders_FontStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontStyle with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle")
}

///|
pub impl Eq for LayoutElementBuilders_FontStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontStyle with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontStyle with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontStyle with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontStyle {
  fn as_layout_element_builders_font_style(Self) -> LayoutElementBuilders_FontStyle
}

///|
pub impl IsLayoutElementBuilders_FontStyle for LayoutElementBuilders_FontStyle with fn as_layout_element_builders_font_style(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontStyle with IsLayoutElementBuilders_FontStyle::{
  as_layout_element_builders_font_style,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontStyle with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontStyle with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#ROBOTO_FLEX_FONT>
pub const LayoutElementBuilders_FontStyle_ROBOTO_FLEX_FONT : String = "roboto-flex"

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#ROBOTO_FONT>
pub const LayoutElementBuilders_FontStyle_ROBOTO_FONT : String = "roboto"

///|
let m_layout_element_builders_font_style__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getColor", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the text color.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getColor()>
pub fn LayoutElementBuilders_FontStyle::color(
  self : LayoutElementBuilders_FontStyle,
) -> ColorBuilders_ColorProp? {
  let value = m_layout_element_builders_font_style__color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getFingerprint()>
pub fn LayoutElementBuilders_FontStyle::fingerprint(
  self : LayoutElementBuilders_FontStyle,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_font_style__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$FontStyle;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.FontStyle,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_FontStyle,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_FontStyle::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_FontStyle {
  let args = m_layout_element_builders_font_style__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_font_style().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_font_style__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_font_style__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontStyle::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_style__italic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getItalic", b"()Landroidx/wear/protolayout/TypeBuilders$BoolProp;",
  false,
)

///|
/// Gets whether the text should be rendered in a italic typeface.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getItalic()>
pub fn LayoutElementBuilders_FontStyle::italic(
  self : LayoutElementBuilders_FontStyle,
) -> TypeBuilders_BoolProp? {
  let value = m_layout_element_builders_font_style__italic.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_BoolProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__letter_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getLetterSpacing",
  b"()Landroidx/wear/protolayout/DimensionBuilders$EmProp;", false,
)

///|
/// Gets the text letter-spacing.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getLetterSpacing()>
pub fn LayoutElementBuilders_FontStyle::letter_spacing(
  self : LayoutElementBuilders_FontStyle,
) -> DimensionBuilders_EmProp? {
  let value = m_layout_element_builders_font_style__letter_spacing.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_EmProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__preferred_font_families : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getPreferredFontFamilies",
  b"()Ljava/util/List;", false,
)

///|
/// Gets the prioritized collection of font family names describing which font should be used for this `FontStyle` and its fallback values if not available.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getPreferredFontFamilies()>
pub fn LayoutElementBuilders_FontStyle::preferred_font_families(
  self : LayoutElementBuilders_FontStyle,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_layout_element_builders_font_style__preferred_font_families.invoke_obj_0(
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
let m_layout_element_builders_font_style__settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getSettings", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the collection of font settings to be applied.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getSettings()>
pub fn LayoutElementBuilders_FontStyle::settings(
  self : LayoutElementBuilders_FontStyle,
) -> @JavaUtil.List[LayoutElementBuilders_FontSetting] {
  let value = m_layout_element_builders_font_style__settings.invoke_obj_0(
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
let m_layout_element_builders_font_style__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getSize", b"()Landroidx/wear/protolayout/DimensionBuilders$SpProp;",
  false,
)

///|
/// Gets the size of the font, in scaled pixels (sp).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getSize()>
pub fn LayoutElementBuilders_FontStyle::size(
  self : LayoutElementBuilders_FontStyle,
) -> DimensionBuilders_SpProp? {
  let value = m_layout_element_builders_font_style__size.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_SpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getSizes", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the available sizes of the font, in scaled pixels (sp).
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/DimensionBuilders$SpProp;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getSizes()>
pub fn LayoutElementBuilders_FontStyle::sizes(
  self : LayoutElementBuilders_FontStyle,
) -> @JavaUtil.List[DimensionBuilders_SpProp] {
  let value = m_layout_element_builders_font_style__sizes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_style__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"toProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$FontStyle;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#toProto()>
pub fn LayoutElementBuilders_FontStyle::to_proto(
  self : LayoutElementBuilders_FontStyle,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_FontStyle {
  let value = m_layout_element_builders_font_style__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontStyle::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontStyle::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_font_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#toString()>
pub fn LayoutElementBuilders_FontStyle::to_string_(
  self : LayoutElementBuilders_FontStyle,
) -> String {
  let value = m_layout_element_builders_font_style__to_string_.invoke_string_0(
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
let m_layout_element_builders_font_style__underline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getUnderline",
  b"()Landroidx/wear/protolayout/TypeBuilders$BoolProp;", false,
)

///|
/// Gets whether the text should be rendered with an underline.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getUnderline()>
pub fn LayoutElementBuilders_FontStyle::underline(
  self : LayoutElementBuilders_FontStyle,
) -> TypeBuilders_BoolProp? {
  let value = m_layout_element_builders_font_style__underline.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_BoolProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__variant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getVariant", b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontVariantProp;",
  false,
)

///|
/// Gets the variant of a font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getVariant()>
pub fn LayoutElementBuilders_FontStyle::variant(
  self : LayoutElementBuilders_FontStyle,
) -> LayoutElementBuilders_FontVariantProp? {
  let value = m_layout_element_builders_font_style__variant.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_FontVariantProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_style__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontStyle", b"getWeight", b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontWeightProp;",
  false,
)

///|
/// Gets the weight of the font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontStyle#getWeight()>
pub fn LayoutElementBuilders_FontStyle::weight(
  self : LayoutElementBuilders_FontStyle,
) -> LayoutElementBuilders_FontWeightProp? {
  let value = m_layout_element_builders_font_style__weight.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_FontWeightProp::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontStyle::cast(
  obj : T,
) -> LayoutElementBuilders_FontStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
