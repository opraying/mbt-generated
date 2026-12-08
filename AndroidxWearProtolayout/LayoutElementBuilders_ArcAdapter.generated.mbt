///|
/// A container that allows a standard `LayoutElement` to be added to an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcAdapter
pub struct LayoutElementBuilders_ArcAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAdapter with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter")
}

///|
pub impl Eq for LayoutElementBuilders_ArcAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcAdapter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcAdapter with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcAdapter with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ArcAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcAdapter {
  fn as_layout_element_builders_arc_adapter(Self) -> LayoutElementBuilders_ArcAdapter
}

///|
pub impl IsLayoutElementBuilders_ArcAdapter for LayoutElementBuilders_ArcAdapter with fn as_layout_element_builders_arc_adapter(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcAdapter with IsLayoutElementBuilders_ArcAdapter::{
  as_layout_element_builders_arc_adapter,
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement for LayoutElementBuilders_ArcAdapter with fn as_layout_element_builders_arc_layout_element(
  self,
) {
  LayoutElementBuilders_ArcLayoutElement::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAdapter with IsLayoutElementBuilders_ArcLayoutElement::{
  as_layout_element_builders_arc_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcAdapter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAdapter with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_arc_adapter__content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"getContent", b"()Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;",
  false,
)

///|
/// Gets the element to adapt to an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#getContent()>
pub fn LayoutElementBuilders_ArcAdapter::content(
  self : LayoutElementBuilders_ArcAdapter,
) -> LayoutElementBuilders_LayoutElement? {
  let value = m_layout_element_builders_arc_adapter__content.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_LayoutElement::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_adapter__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#getFingerprint()>
pub fn LayoutElementBuilders_ArcAdapter::fingerprint(
  self : LayoutElementBuilders_ArcAdapter,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_adapter__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_adapter__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ArcAdapter;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcAdapter;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ArcAdapter,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ArcAdapter,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcAdapter::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcAdapter {
  let args = m_layout_element_builders_arc_adapter__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_arc_adapter().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_adapter__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_adapter__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAdapter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ArcAdapter::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_adapter__rotate_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"getRotateContents",
  b"()Landroidx/wear/protolayout/TypeBuilders$BoolProp;", false,
)

///|
/// Gets whether this adapter's contents should be rotated, according to its position in the arc or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#getRotateContents()>
pub fn LayoutElementBuilders_ArcAdapter::rotate_contents(
  self : LayoutElementBuilders_ArcAdapter,
) -> TypeBuilders_BoolProp? {
  let value = m_layout_element_builders_arc_adapter__rotate_contents.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_BoolProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_adapter__to_arc_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#toArcLayoutElementProto()>
pub fn LayoutElementBuilders_ArcAdapter::to_arc_layout_element_proto(
  self : LayoutElementBuilders_ArcAdapter,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement {
  let value = m_layout_element_builders_arc_adapter__to_arc_layout_element_proto.invoke_obj_0(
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
let m_layout_element_builders_arc_adapter__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAdapter", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAdapter#toString()>
pub fn LayoutElementBuilders_ArcAdapter::to_string_(
  self : LayoutElementBuilders_ArcAdapter,
) -> String {
  let value = m_layout_element_builders_arc_adapter__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcAdapter::cast(
  obj : T,
) -> LayoutElementBuilders_ArcAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
