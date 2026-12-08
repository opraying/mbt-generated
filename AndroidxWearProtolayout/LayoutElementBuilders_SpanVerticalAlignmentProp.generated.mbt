///|
/// An extensible `SpanVerticalAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$SpanVerticalAlignmentProp
pub struct LayoutElementBuilders_SpanVerticalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_SpanVerticalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp",
  )
}

///|
pub impl Eq for LayoutElementBuilders_SpanVerticalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_SpanVerticalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_SpanVerticalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_SpanVerticalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_SpanVerticalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_SpanVerticalAlignmentProp {
  fn as_layout_element_builders_span_vertical_alignment_prop(Self) -> LayoutElementBuilders_SpanVerticalAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_SpanVerticalAlignmentProp for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_layout_element_builders_span_vertical_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with IsLayoutElementBuilders_SpanVerticalAlignmentProp::{
  as_layout_element_builders_span_vertical_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_SpanVerticalAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_SpanVerticalAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::fingerprint(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_span_vertical_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$SpanVerticalAlignmentProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.SpanVerticalAlignmentProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_SpanVerticalAlignmentProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_SpanVerticalAlignmentProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_SpanVerticalAlignmentProp {
  let args = m_layout_element_builders_span_vertical_alignment_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto
    .as_layout_element_proto_span_vertical_alignment_prop()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_span_vertical_alignment_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_span_vertical_alignment_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_SpanVerticalAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_SpanVerticalAlignmentProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$SpanVerticalAlignmentProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp#toProto()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::to_proto(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_SpanVerticalAlignmentProp {
  let value = m_layout_element_builders_span_vertical_alignment_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_SpanVerticalAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_SpanVerticalAlignmentProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_span_vertical_alignment_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp#toString()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::to_string_(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> String {
  let value = m_layout_element_builders_span_vertical_alignment_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_span_vertical_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$SpanVerticalAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.SpanVerticalAlignmentProp#getValue()>
pub fn LayoutElementBuilders_SpanVerticalAlignmentProp::value(
  self : LayoutElementBuilders_SpanVerticalAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_span_vertical_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_SpanVerticalAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_SpanVerticalAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
