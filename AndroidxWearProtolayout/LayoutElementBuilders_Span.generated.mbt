///|
/// Interface defining a single `Span`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Span>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Span
pub struct LayoutElementBuilders_Span(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Span(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Span with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Span")
}

///|
pub impl Eq for LayoutElementBuilders_Span with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Span with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Span with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Span with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Span with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Span with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Span with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Span with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Span",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Span with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Span {
  fn as_layout_element_builders_span(Self) -> LayoutElementBuilders_Span
}

///|
pub impl IsLayoutElementBuilders_Span for LayoutElementBuilders_Span with fn as_layout_element_builders_span(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Span with IsLayoutElementBuilders_Span::{
  as_layout_element_builders_span,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Span with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Span with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_span__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Span", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Span#getFingerprint()>
pub fn LayoutElementBuilders_Span::fingerprint(
  self : LayoutElementBuilders_Span,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_span__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span__to_span_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Span", b"toSpanProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$Span;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Span#toSpanProto()>
pub fn LayoutElementBuilders_Span::to_span_proto(
  self : LayoutElementBuilders_Span,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_Span {
  let value = m_layout_element_builders_span__to_span_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_Span::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Span::cast(
  obj : T,
) -> LayoutElementBuilders_Span? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$Span`.
pub fn LayoutElementBuilders_Span::implement(
  to_span_proto~ : () -> @AndroidxWearProtolayoutProto.LayoutElementProto_Span raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> LayoutElementBuilders_Span raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$Span"],
    (__sig, _args) => {
      if __sig ==
        "toSpanProto()Landroidx/wear/protolayout/proto/LayoutElementProto$Span;" {
        Some(to_span_proto().as_jobject())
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
  LayoutElementBuilders_Span::from_jobject(__proxy)
}
