///|
/// An extensible `HorizontalAlignment` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$HorizontalAlignmentProp
pub struct LayoutElementBuilders_HorizontalAlignmentProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_HorizontalAlignmentProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_HorizontalAlignmentProp with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp",
  )
}

///|
pub impl Eq for LayoutElementBuilders_HorizontalAlignmentProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_HorizontalAlignmentProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_HorizontalAlignmentProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_HorizontalAlignmentProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_HorizontalAlignmentProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_HorizontalAlignmentProp {
  fn as_layout_element_builders_horizontal_alignment_prop(Self) -> LayoutElementBuilders_HorizontalAlignmentProp
}

///|
pub impl IsLayoutElementBuilders_HorizontalAlignmentProp for LayoutElementBuilders_HorizontalAlignmentProp with fn as_layout_element_builders_horizontal_alignment_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with IsLayoutElementBuilders_HorizontalAlignmentProp::{
  as_layout_element_builders_horizontal_alignment_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_HorizontalAlignmentProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_HorizontalAlignmentProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_horizontal_alignment_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp#getFingerprint()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::fingerprint(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_horizontal_alignment_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_horizontal_alignment_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/AlignmentProto$HorizontalAlignmentProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp#fromProto(androidx.wear.protolayout.proto.AlignmentProto.HorizontalAlignmentProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsAlignmentProto_HorizontalAlignmentProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_HorizontalAlignmentProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_HorizontalAlignmentProp {
  let args = m_layout_element_builders_horizontal_alignment_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_alignment_proto_horizontal_alignment_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_horizontal_alignment_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_horizontal_alignment_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_HorizontalAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      LayoutElementBuilders_HorizontalAlignmentProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_horizontal_alignment_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/AlignmentProto$HorizontalAlignmentProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp#toProto()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::to_proto(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> @AndroidxWearProtolayoutProto.AlignmentProto_HorizontalAlignmentProp {
  let value = m_layout_element_builders_horizontal_alignment_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.AlignmentProto_HorizontalAlignmentProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.AlignmentProto_HorizontalAlignmentProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_horizontal_alignment_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp#toString()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::to_string_(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> String {
  let value = m_layout_element_builders_horizontal_alignment_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_horizontal_alignment_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$HorizontalAlignmentProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.HorizontalAlignmentProp#getValue()>
pub fn LayoutElementBuilders_HorizontalAlignmentProp::value(
  self : LayoutElementBuilders_HorizontalAlignmentProp,
) -> Int32 {
  let value = m_layout_element_builders_horizontal_alignment_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_HorizontalAlignmentProp::cast(
  obj : T,
) -> LayoutElementBuilders_HorizontalAlignmentProp? {
  @JniRuntime.cast(obj.as_jobject())
}
