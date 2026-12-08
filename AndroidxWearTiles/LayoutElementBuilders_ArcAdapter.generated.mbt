///|
/// A container that allows a standard `LayoutElement` to be added to an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcAdapter>
/// java: androidx.wear.tiles.LayoutElementBuilders$ArcAdapter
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
  Some(b"androidx/wear/tiles/LayoutElementBuilders$ArcAdapter")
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcAdapter", b"getContent", b"()Landroidx/wear/tiles/LayoutElementBuilders$LayoutElement;",
  false,
)

///|
/// Gets the element to adapt to an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcAdapter#getContent()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcAdapter", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcAdapter#getFingerprint()>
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
let m_layout_element_builders_arc_adapter__rotate_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders$ArcAdapter", b"getRotateContents",
  b"()Landroidx/wear/tiles/TypeBuilders$BoolProp;", false,
)

///|
/// Gets whether this adapter's contents should be rotated, according to its position in the arc or not.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcAdapter#getRotateContents()>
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
  b"androidx/wear/tiles/LayoutElementBuilders$ArcAdapter", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders.ArcAdapter#toArcLayoutElementProto()>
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcAdapter::cast(
  obj : T,
) -> LayoutElementBuilders_ArcAdapter? {
  @JniRuntime.cast(obj.as_jobject())
}
