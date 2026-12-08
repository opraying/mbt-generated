///|
/// An extensible `ArcAnchorType` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcAnchorTypeProp
pub struct LayoutElementBuilders_ArcAnchorTypeProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorTypeProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorTypeProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcAnchorTypeProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcAnchorTypeProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp")
}

///|
pub impl Eq for LayoutElementBuilders_ArcAnchorTypeProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcAnchorTypeProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcAnchorTypeProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcAnchorTypeProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcAnchorTypeProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcAnchorTypeProp {
  fn as_layout_element_builders_arc_anchor_type_prop(Self) -> LayoutElementBuilders_ArcAnchorTypeProp
}

///|
pub impl IsLayoutElementBuilders_ArcAnchorTypeProp for LayoutElementBuilders_ArcAnchorTypeProp with fn as_layout_element_builders_arc_anchor_type_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with IsLayoutElementBuilders_ArcAnchorTypeProp::{
  as_layout_element_builders_arc_anchor_type_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcAnchorTypeProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcAnchorTypeProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_anchor_type_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp#getFingerprint()>
pub fn LayoutElementBuilders_ArcAnchorTypeProp::fingerprint(
  self : LayoutElementBuilders_ArcAnchorTypeProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_anchor_type_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_anchor_type_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/AlignmentProto$ArcAnchorTypeProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp#fromProto(androidx.wear.protolayout.proto.AlignmentProto.ArcAnchorTypeProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsAlignmentProto_ArcAnchorTypeProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcAnchorTypeProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcAnchorTypeProp {
  let args = m_layout_element_builders_arc_anchor_type_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_alignment_proto_arc_anchor_type_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_anchor_type_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_anchor_type_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcAnchorTypeProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcAnchorTypeProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_anchor_type_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/AlignmentProto$ArcAnchorTypeProp;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp#toProto()>
pub fn LayoutElementBuilders_ArcAnchorTypeProp::to_proto(
  self : LayoutElementBuilders_ArcAnchorTypeProp,
) -> @AndroidxWearProtolayoutProto.AlignmentProto_ArcAnchorTypeProp {
  let value = m_layout_element_builders_arc_anchor_type_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.AlignmentProto_ArcAnchorTypeProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.AlignmentProto_ArcAnchorTypeProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_arc_anchor_type_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp#toString()>
pub fn LayoutElementBuilders_ArcAnchorTypeProp::to_string_(
  self : LayoutElementBuilders_ArcAnchorTypeProp,
) -> String {
  let value = m_layout_element_builders_arc_anchor_type_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_arc_anchor_type_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcAnchorTypeProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcAnchorTypeProp#getValue()>
pub fn LayoutElementBuilders_ArcAnchorTypeProp::value(
  self : LayoutElementBuilders_ArcAnchorTypeProp,
) -> Int32 {
  let value = m_layout_element_builders_arc_anchor_type_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcAnchorTypeProp::cast(
  obj : T,
) -> LayoutElementBuilders_ArcAnchorTypeProp? {
  @JniRuntime.cast(obj.as_jobject())
}
