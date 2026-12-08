///|
/// A text string.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Text
pub struct LayoutElementBuilders_Text(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Text(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Text with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Text")
}

///|
pub impl Eq for LayoutElementBuilders_Text with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Text with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Text with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Text with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Text with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Text with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Text with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Text with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Text",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Text with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Text {
  fn as_layout_element_builders_text(Self) -> LayoutElementBuilders_Text
}

///|
pub impl IsLayoutElementBuilders_Text for LayoutElementBuilders_Text with fn as_layout_element_builders_text(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Text with IsLayoutElementBuilders_Text::{
  as_layout_element_builders_text,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Text with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Text with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Text with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Text with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_text__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getFingerprint()>
pub fn LayoutElementBuilders_Text::fingerprint(
  self : LayoutElementBuilders_Text,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_text__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getFontStyle", b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;",
  false,
)

///|
/// Gets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getFontStyle()>
pub fn LayoutElementBuilders_Text::font_style(
  self : LayoutElementBuilders_Text,
) -> LayoutElementBuilders_FontStyle? {
  let value = m_layout_element_builders_text__font_style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_FontStyle::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Text;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Text;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Text,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Text,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Text::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Text {
  let args = m_layout_element_builders_text__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_text().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_text__from_proto.invoke_static_obj(args)
  m_layout_element_builders_text__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Text::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Text::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text__layout_constraints_for_dynamic_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getLayoutConstraintsForDynamicText",
  b"()Landroidx/wear/protolayout/TypeBuilders$StringLayoutConstraint;", false,
)

///|
/// Gets the bounding constraints for the layout affected by the dynamic value from #getText()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getLayoutConstraintsForDynamicText()>
pub fn LayoutElementBuilders_Text::layout_constraints_for_dynamic_text(
  self : LayoutElementBuilders_Text,
) -> TypeBuilders_StringLayoutConstraint? {
  let value = m_layout_element_builders_text__layout_constraints_for_dynamic_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringLayoutConstraint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getLineHeight", b"()Landroidx/wear/protolayout/DimensionBuilders$SpProp;",
  false,
)

///|
/// Gets the explicit height between lines of text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getLineHeight()>
pub fn LayoutElementBuilders_Text::line_height(
  self : LayoutElementBuilders_Text,
) -> DimensionBuilders_SpProp? {
  let value = m_layout_element_builders_text__line_height.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_SpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__marquee_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getMarqueeIterations",
  b"()I", false,
)

///|
/// Gets the number of times to repeat the Marquee animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getMarqueeIterations()>
pub fn LayoutElementBuilders_Text::marquee_iterations(
  self : LayoutElementBuilders_Text,
) -> Int32 {
  let value = m_layout_element_builders_text__marquee_iterations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_layout_element_builders_text__max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getMaxLines", b"()Landroidx/wear/protolayout/TypeBuilders$Int32Prop;",
  false,
)

///|
/// Gets the maximum number of lines that can be represented by the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getMaxLines()>
pub fn LayoutElementBuilders_Text::max_lines(
  self : LayoutElementBuilders_Text,
) -> TypeBuilders_Int32Prop? {
  let value = m_layout_element_builders_text__max_lines.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_Int32Prop::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getModifiers()>
pub fn LayoutElementBuilders_Text::modifiers(
  self : LayoutElementBuilders_Text,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_text__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__multiline_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getMultilineAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp;", false,
)

///|
/// Gets alignment of the text within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getMultilineAlignment()>
pub fn LayoutElementBuilders_Text::multiline_alignment(
  self : LayoutElementBuilders_Text,
) -> LayoutElementBuilders_TextAlignmentProp? {
  let value = m_layout_element_builders_text__multiline_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_TextAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__overflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getOverflow", b"()Landroidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp;",
  false,
)

///|
/// Gets how to handle text which overflows the bound of the `Text` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getOverflow()>
pub fn LayoutElementBuilders_Text::overflow(
  self : LayoutElementBuilders_Text,
) -> LayoutElementBuilders_TextOverflowProp? {
  let value = m_layout_element_builders_text__overflow.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_TextOverflowProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"getText", b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;",
  false,
)

///|
/// Gets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#getText()>
pub fn LayoutElementBuilders_Text::text(
  self : LayoutElementBuilders_Text,
) -> TypeBuilders_StringProp? {
  let value = m_layout_element_builders_text__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#toLayoutElementProto()>
pub fn LayoutElementBuilders_Text::to_layout_element_proto(
  self : LayoutElementBuilders_Text,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_text__to_layout_element_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Text", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Text#toString()>
pub fn LayoutElementBuilders_Text::to_string_(
  self : LayoutElementBuilders_Text,
) -> String {
  let value = m_layout_element_builders_text__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Text::cast(
  obj : T,
) -> LayoutElementBuilders_Text? {
  @JniRuntime.cast(obj.as_jobject())
}
