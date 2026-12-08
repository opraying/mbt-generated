///|
/// A container of `Span` elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Spannable
pub struct LayoutElementBuilders_Spannable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Spannable(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Spannable with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Spannable")
}

///|
pub impl Eq for LayoutElementBuilders_Spannable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Spannable with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Spannable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Spannable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Spannable with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Spannable with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Spannable with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Spannable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Spannable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Spannable with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Spannable {
  fn as_layout_element_builders_spannable(Self) -> LayoutElementBuilders_Spannable
}

///|
pub impl IsLayoutElementBuilders_Spannable for LayoutElementBuilders_Spannable with fn as_layout_element_builders_spannable(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Spannable with IsLayoutElementBuilders_Spannable::{
  as_layout_element_builders_spannable,
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_Spannable with fn as_layout_element_builders_layout_element(
  self,
) {
  LayoutElementBuilders_LayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spannable with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Spannable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Spannable with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_spannable__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getFingerprint()>
pub fn LayoutElementBuilders_Spannable::fingerprint(
  self : LayoutElementBuilders_Spannable,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_spannable__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Spannable;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$Spannable;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Spannable,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Spannable,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_Spannable::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_Spannable {
  let args = m_layout_element_builders_spannable__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_spannable__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_spannable__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Spannable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Spannable::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable__line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getLineHeight",
  b"()Landroidx/wear/protolayout/DimensionBuilders$SpProp;", false,
)

///|
/// Gets the explicit height between lines of text.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getLineHeight()>
pub fn LayoutElementBuilders_Spannable::line_height(
  self : LayoutElementBuilders_Spannable,
) -> DimensionBuilders_SpProp? {
  let value = m_layout_element_builders_spannable__line_height.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_SpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__marquee_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getMarqueeIterations",
  b"()I", false,
)

///|
/// Gets the number of times to repeat the Marquee animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getMarqueeIterations()>
pub fn LayoutElementBuilders_Spannable::marquee_iterations(
  self : LayoutElementBuilders_Spannable,
) -> Int32 {
  let value = m_layout_element_builders_spannable__marquee_iterations.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_layout_element_builders_spannable__max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getMaxLines", b"()Landroidx/wear/protolayout/TypeBuilders$Int32Prop;",
  false,
)

///|
/// Gets the maximum number of lines that can be represented by the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getMaxLines()>
pub fn LayoutElementBuilders_Spannable::max_lines(
  self : LayoutElementBuilders_Spannable,
) -> TypeBuilders_Int32Prop? {
  let value = m_layout_element_builders_spannable__max_lines.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_Int32Prop::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getModifiers",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$Modifiers;", false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getModifiers()>
pub fn LayoutElementBuilders_Spannable::modifiers(
  self : LayoutElementBuilders_Spannable,
) -> ModifiersBuilders_Modifiers? {
  let value = m_layout_element_builders_spannable__modifiers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Modifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__multiline_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getMultilineAlignment",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;",
  false,
)

///|
/// Gets alignment of the `Spannable` content within its bounds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getMultilineAlignment()>
pub fn LayoutElementBuilders_Spannable::multiline_alignment(
  self : LayoutElementBuilders_Spannable,
) -> LayoutElementBuilders_HorizontalAlignmentProp? {
  let value = m_layout_element_builders_spannable__multiline_alignment.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(LayoutElementBuilders_HorizontalAlignmentProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__overflow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getOverflow", b"()Landroidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp;",
  false,
)

///|
/// Gets how to handle content which overflows the bound of the `Spannable` element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getOverflow()>
pub fn LayoutElementBuilders_Spannable::overflow(
  self : LayoutElementBuilders_Spannable,
) -> LayoutElementBuilders_TextOverflowProp? {
  let value = m_layout_element_builders_spannable__overflow.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_TextOverflowProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_spannable__spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"getSpans", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the `Span` elements that form this `Spannable`.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/LayoutElementBuilders$Span;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#getSpans()>
pub fn LayoutElementBuilders_Spannable::spans(
  self : LayoutElementBuilders_Spannable,
) -> @JavaUtil.List[LayoutElementBuilders_Span] {
  let value = m_layout_element_builders_spannable__spans.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_spannable__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#toLayoutElementProto()>
pub fn LayoutElementBuilders_Spannable::to_layout_element_proto(
  self : LayoutElementBuilders_Spannable,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_spannable__to_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_spannable__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Spannable", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Spannable#toString()>
pub fn LayoutElementBuilders_Spannable::to_string_(
  self : LayoutElementBuilders_Spannable,
) -> String {
  let value = m_layout_element_builders_spannable__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Spannable::cast(
  obj : T,
) -> LayoutElementBuilders_Spannable? {
  @JniRuntime.cast(obj.as_jobject())
}
