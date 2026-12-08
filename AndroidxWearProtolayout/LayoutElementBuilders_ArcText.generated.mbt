///|
/// A text element that can be used in an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcText
pub struct LayoutElementBuilders_ArcText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcText(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcText with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcText")
}

///|
pub impl Eq for LayoutElementBuilders_ArcText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcText with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcText with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcText with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcText with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcText {
  fn as_layout_element_builders_arc_text(Self) -> LayoutElementBuilders_ArcText
}

///|
pub impl IsLayoutElementBuilders_ArcText for LayoutElementBuilders_ArcText with fn as_layout_element_builders_arc_text(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcText with IsLayoutElementBuilders_ArcText::{
  as_layout_element_builders_arc_text,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement for LayoutElementBuilders_ArcText with fn as_layout_element_builders_arc_layout_element(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcText with IsLayoutElementBuilders_ArcLayoutElement::{
  as_layout_element_builders_arc_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcText with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_arc_text__arc_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"getArcDirection",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;", false,
)

///|
/// Gets defines the direction in which text is drawn.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#getArcDirection()>
pub fn LayoutElementBuilders_ArcText::arc_direction(
  self : LayoutElementBuilders_ArcText,
) -> LayoutElementBuilders_ArcDirectionProp? {
  let value = m_layout_element_builders_arc_text__arc_direction.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_ArcDirectionProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_text__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#getFingerprint()>
pub fn LayoutElementBuilders_ArcText::fingerprint(
  self : LayoutElementBuilders_ArcText,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_text__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_text__font_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"getFontStyle", b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontStyle;",
  false,
)

///|
/// Gets the style of font to use (size, bold etc).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#getFontStyle()>
pub fn LayoutElementBuilders_ArcText::font_style(
  self : LayoutElementBuilders_ArcText,
) -> LayoutElementBuilders_FontStyle? {
  let value = m_layout_element_builders_arc_text__font_style.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_FontStyle::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_text__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ArcText;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcText;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ArcText,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ArcText,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcText::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcText {
  let args = m_layout_element_builders_arc_text__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_arc_text().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_text__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_text__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcText::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_text__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"getModifiers", b"()Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#getModifiers()>
pub fn LayoutElementBuilders_ArcText::modifiers(
  self : LayoutElementBuilders_ArcText,
) -> ModifiersBuilders_ArcModifiers? {
  let value = m_layout_element_builders_arc_text__modifiers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_ArcModifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_text__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"getText", b"()Landroidx/wear/protolayout/TypeBuilders$StringProp;",
  false,
)

///|
/// Gets the text to render.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#getText()>
pub fn LayoutElementBuilders_ArcText::text(
  self : LayoutElementBuilders_ArcText,
) -> TypeBuilders_StringProp? {
  let value = m_layout_element_builders_arc_text__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_StringProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_text__to_arc_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#toArcLayoutElementProto()>
pub fn LayoutElementBuilders_ArcText::to_arc_layout_element_proto(
  self : LayoutElementBuilders_ArcText,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement {
  let value = m_layout_element_builders_arc_text__to_arc_layout_element_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_arc_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcText", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcText#toString()>
pub fn LayoutElementBuilders_ArcText::to_string_(
  self : LayoutElementBuilders_ArcText,
) -> String {
  let value = m_layout_element_builders_arc_text__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcText::cast(
  obj : T,
) -> LayoutElementBuilders_ArcText? {
  @JniRuntime.cast(obj.as_jobject())
}
