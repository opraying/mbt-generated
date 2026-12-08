///|
/// An extensible `TextAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$TextAlignmentProp
pub struct LayoutElementBuilders_TextAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_TextAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextAlignmentProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp")
}

///|
pub impl Eq for LayoutElementBuilders_TextAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_TextAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_TextAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_TextAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_TextAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_TextAlignmentProp {
  fn as_layout_element_builders_text_alignment_prop(Self) -> LayoutElementBuilders_TextAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_TextAlignmentProp for LayoutElementBuilders_TextAlignmentProp with fn as_layout_element_builders_text_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with IsLayoutElementBuilders_TextAlignmentProp::{
  as_layout_element_builders_text_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_TextAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_text_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_TextAlignmentProp::fingerprint(
  self : LayoutElementBuilders_TextAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_text_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text_alignment_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/AlignmentProto$TextAlignmentProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp#fromProto(androidx.wear.protolayout.proto.AlignmentProto.TextAlignmentProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsAlignmentProto_TextAlignmentProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_TextAlignmentProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_TextAlignmentProp {
  let args = m_layout_element_builders_text_alignment_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_alignment_proto_text_alignment_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_text_alignment_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_text_alignment_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_TextAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_TextAlignmentProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_alignment_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/AlignmentProto$TextAlignmentProp;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp#toProto()>
pub fn LayoutElementBuilders_TextAlignmentProp::to_proto(
  self : LayoutElementBuilders_TextAlignmentProp,
) -> @AndroidxWearProtolayoutProto.AlignmentProto_TextAlignmentProp {
  let value = m_layout_element_builders_text_alignment_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.AlignmentProto_TextAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.AlignmentProto_TextAlignmentProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_text_alignment_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp#toString()>
pub fn LayoutElementBuilders_TextAlignmentProp::to_string_(
  self : LayoutElementBuilders_TextAlignmentProp,
) -> String {
  let value = m_layout_element_builders_text_alignment_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_text_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextAlignmentProp#getValue()>
pub fn LayoutElementBuilders_TextAlignmentProp::value(
  self : LayoutElementBuilders_TextAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_text_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_TextAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_TextAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
