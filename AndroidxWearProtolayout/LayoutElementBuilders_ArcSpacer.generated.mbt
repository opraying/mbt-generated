///|
/// A simple spacer used to provide padding between adjacent elements in an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcSpacer
pub struct LayoutElementBuilders_ArcSpacer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcSpacer(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcSpacer with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer")
}

///|
pub impl Eq for LayoutElementBuilders_ArcSpacer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcSpacer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcSpacer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcSpacer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcSpacer with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcSpacer with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcSpacer with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcSpacer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcSpacer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcSpacer with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcSpacer {
  fn as_layout_element_builders_arc_spacer(Self) -> LayoutElementBuilders_ArcSpacer
}

///|
pub impl IsLayoutElementBuilders_ArcSpacer for LayoutElementBuilders_ArcSpacer with fn as_layout_element_builders_arc_spacer(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcSpacer with IsLayoutElementBuilders_ArcSpacer::{
  as_layout_element_builders_arc_spacer,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement for LayoutElementBuilders_ArcSpacer with fn as_layout_element_builders_arc_layout_element(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcSpacer with IsLayoutElementBuilders_ArcLayoutElement::{
  as_layout_element_builders_arc_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcSpacer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcSpacer with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_arc_spacer__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#getFingerprint()>
pub fn LayoutElementBuilders_ArcSpacer::fingerprint(
  self : LayoutElementBuilders_ArcSpacer,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_spacer__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_spacer__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ArcSpacer;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcSpacer;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ArcSpacer,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ArcSpacer,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcSpacer::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcSpacer {
  let args = m_layout_element_builders_arc_spacer__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_arc_spacer().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_spacer__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_spacer__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcSpacer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcSpacer::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_spacer__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"getLength", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the length of this spacer, in degrees.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#getLength()>
pub fn LayoutElementBuilders_ArcSpacer::length(
  self : LayoutElementBuilders_ArcSpacer,
) -> DimensionBuilders_DegreesProp? {
  let value = m_layout_element_builders_arc_spacer__length.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DegreesProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_spacer__modifiers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"getModifiers",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;", false,
)

///|
/// Gets `androidx.wear.protolayout.ModifiersBuilders.Modifiers` for this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#getModifiers()>
pub fn LayoutElementBuilders_ArcSpacer::modifiers(
  self : LayoutElementBuilders_ArcSpacer,
) -> ModifiersBuilders_ArcModifiers? {
  let value = m_layout_element_builders_arc_spacer__modifiers.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_ArcModifiers::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_spacer__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"getThickness",
  b"()Landroidx/wear/protolayout/DimensionBuilders$DpProp;", false,
)

///|
/// Gets the thickness of this spacer, in DP.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#getThickness()>
pub fn LayoutElementBuilders_ArcSpacer::thickness(
  self : LayoutElementBuilders_ArcSpacer,
) -> DimensionBuilders_DpProp? {
  let value = m_layout_element_builders_arc_spacer__thickness.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DimensionBuilders_DpProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_spacer__to_arc_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#toArcLayoutElementProto()>
pub fn LayoutElementBuilders_ArcSpacer::to_arc_layout_element_proto(
  self : LayoutElementBuilders_ArcSpacer,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement {
  let value = m_layout_element_builders_arc_spacer__to_arc_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_arc_spacer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcSpacer", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcSpacer#toString()>
pub fn LayoutElementBuilders_ArcSpacer::to_string_(
  self : LayoutElementBuilders_ArcSpacer,
) -> String {
  let value = m_layout_element_builders_arc_spacer__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcSpacer::cast(
  obj : T,
) -> LayoutElementBuilders_ArcSpacer? {
  @JniRuntime.cast(obj.as_jobject())
}
