///|
/// Interface defining the root of all layout elements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.LayoutElement>
/// java: androidx.wear.protolayout.LayoutElementBuilders$LayoutElement
pub struct LayoutElementBuilders_LayoutElement(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_LayoutElement with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_LayoutElement with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_LayoutElement(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_LayoutElement with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$LayoutElement")
}

///|
pub impl Eq for LayoutElementBuilders_LayoutElement with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_LayoutElement with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_LayoutElement with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_LayoutElement with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_LayoutElement with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_LayoutElement with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_LayoutElement with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_LayoutElement with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_LayoutElement",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_LayoutElement with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_LayoutElement {
  fn as_layout_element_builders_layout_element(Self) -> LayoutElementBuilders_LayoutElement
}

///|
pub impl IsLayoutElementBuilders_LayoutElement for LayoutElementBuilders_LayoutElement with fn as_layout_element_builders_layout_element(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_LayoutElement with IsLayoutElementBuilders_LayoutElement::{
  as_layout_element_builders_layout_element,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_LayoutElement with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_LayoutElement with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_layout_element__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$LayoutElement", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.LayoutElement#getFingerprint()>
pub fn LayoutElementBuilders_LayoutElement::fingerprint(
  self : LayoutElementBuilders_LayoutElement,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_layout_element__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_layout_element__to_layout_element_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$LayoutElement", b"toLayoutElementProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.LayoutElement#toLayoutElementProto()>
pub fn LayoutElementBuilders_LayoutElement::to_layout_element_proto(
  self : LayoutElementBuilders_LayoutElement,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement {
  let value = m_layout_element_builders_layout_element__to_layout_element_proto.invoke_obj_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_LayoutElement::cast(
  obj : T,
) -> LayoutElementBuilders_LayoutElement? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$LayoutElement`.
pub fn LayoutElementBuilders_LayoutElement::implement(
  to_layout_element_proto~ : () -> @AndroidxWearProtolayoutProto.LayoutElementProto_LayoutElement raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> LayoutElementBuilders_LayoutElement raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$LayoutElement"],
    (__sig, _args) => {
      if __sig ==
        "toLayoutElementProto()Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;" {
        Some(to_layout_element_proto().as_jobject())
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
  LayoutElementBuilders_LayoutElement::from_jobject(__proxy)
}
