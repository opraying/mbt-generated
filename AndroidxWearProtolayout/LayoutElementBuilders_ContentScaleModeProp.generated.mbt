///|
/// An extensible `ContentScaleMode` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ContentScaleModeProp
pub struct LayoutElementBuilders_ContentScaleModeProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ContentScaleModeProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ContentScaleModeProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp")
}

///|
pub impl Eq for LayoutElementBuilders_ContentScaleModeProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ContentScaleModeProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ContentScaleModeProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Eq::{
  equal,
  not_equal,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for LayoutElementBuilders_ContentScaleModeProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ContentScaleModeProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsLayoutElementBuilders_ContentScaleModeProp {
  fn as_layout_element_builders_content_scale_mode_prop(Self) -> LayoutElementBuilders_ContentScaleModeProp
}

///|
pub impl IsLayoutElementBuilders_ContentScaleModeProp for LayoutElementBuilders_ContentScaleModeProp with fn as_layout_element_builders_content_scale_mode_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with IsLayoutElementBuilders_ContentScaleModeProp::{
  as_layout_element_builders_content_scale_mode_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ContentScaleModeProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ContentScaleModeProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_content_scale_mode_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp#getFingerprint()>
pub fn LayoutElementBuilders_ContentScaleModeProp::fingerprint(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_content_scale_mode_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_content_scale_mode_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ContentScaleModeProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ContentScaleModeProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ContentScaleModeProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ContentScaleModeProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ContentScaleModeProp {
  let args = m_layout_element_builders_content_scale_mode_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto
    .as_layout_element_proto_content_scale_mode_prop()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_content_scale_mode_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_content_scale_mode_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ContentScaleModeProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ContentScaleModeProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_content_scale_mode_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ContentScaleModeProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp#toProto()>
pub fn LayoutElementBuilders_ContentScaleModeProp::to_proto(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ContentScaleModeProp {
  let value = m_layout_element_builders_content_scale_mode_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_ContentScaleModeProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_ContentScaleModeProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_content_scale_mode_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp#toString()>
pub fn LayoutElementBuilders_ContentScaleModeProp::to_string_(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> String {
  let value = m_layout_element_builders_content_scale_mode_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_content_scale_mode_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ContentScaleModeProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ContentScaleModeProp#getValue()>
pub fn LayoutElementBuilders_ContentScaleModeProp::value(
  self : LayoutElementBuilders_ContentScaleModeProp,
) -> Int32 {
  let value = m_layout_element_builders_content_scale_mode_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ContentScaleModeProp::cast(
  obj : T,
) -> LayoutElementBuilders_ContentScaleModeProp? {
  @JniRuntime.cast(obj.as_jobject())
}
