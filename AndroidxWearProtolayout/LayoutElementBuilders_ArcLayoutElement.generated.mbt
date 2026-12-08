///|
/// Interface defining the root of all elements that can be used in an `Arc`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLayoutElement>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcLayoutElement
pub struct LayoutElementBuilders_ArcLayoutElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcLayoutElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcLayoutElement with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement")
}

///|
pub impl Eq for LayoutElementBuilders_ArcLayoutElement with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcLayoutElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcLayoutElement with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcLayoutElement with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcLayoutElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcLayoutElement {
  fn as_layout_element_builders_arc_layout_element(Self) -> LayoutElementBuilders_ArcLayoutElement
}

///|
pub impl IsLayoutElementBuilders_ArcLayoutElement for LayoutElementBuilders_ArcLayoutElement with fn as_layout_element_builders_arc_layout_element(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with IsLayoutElementBuilders_ArcLayoutElement::{
  as_layout_element_builders_arc_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcLayoutElement with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcLayoutElement with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_layout_element__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLayoutElement#getFingerprint()>
pub fn LayoutElementBuilders_ArcLayoutElement::fingerprint(
  self : LayoutElementBuilders_ArcLayoutElement,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_layout_element__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_layout_element__to_arc_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement", b"toArcLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcLayoutElement#toArcLayoutElementProto()>
pub fn LayoutElementBuilders_ArcLayoutElement::to_arc_layout_element_proto(
  self : LayoutElementBuilders_ArcLayoutElement,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement {
  let value = m_layout_element_builders_arc_layout_element__to_arc_layout_element_proto.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcLayoutElement::cast(
  obj : T,
) -> LayoutElementBuilders_ArcLayoutElement? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$ArcLayoutElement`.
pub fn LayoutElementBuilders_ArcLayoutElement::implement(
  to_arc_layout_element_proto~ : () -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcLayoutElement raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> LayoutElementBuilders_ArcLayoutElement raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$ArcLayoutElement"],
    (__sig, _args) => {
      if __sig ==
        "toArcLayoutElementProto()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcLayoutElement;" {
        Some(to_arc_layout_element_proto().as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  LayoutElementBuilders_ArcLayoutElement::from_jobject(__proxy)
}
