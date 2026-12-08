///|
/// An extensible `StrokeCap` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$StrokeCapProp
pub struct LayoutElementBuilders_StrokeCapProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_StrokeCapProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_StrokeCapProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_StrokeCapProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_StrokeCapProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp")
}

///|
pub impl Eq for LayoutElementBuilders_StrokeCapProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_StrokeCapProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_StrokeCapProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_StrokeCapProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_StrokeCapProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_StrokeCapProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_StrokeCapProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_StrokeCapProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_StrokeCapProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_StrokeCapProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_StrokeCapProp {
  fn as_layout_element_builders_stroke_cap_prop(Self) -> LayoutElementBuilders_StrokeCapProp
}

///|
pub impl IsLayoutElementBuilders_StrokeCapProp for LayoutElementBuilders_StrokeCapProp with fn as_layout_element_builders_stroke_cap_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_StrokeCapProp with IsLayoutElementBuilders_StrokeCapProp::{
  as_layout_element_builders_stroke_cap_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_StrokeCapProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_StrokeCapProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_stroke_cap_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#getFingerprint()>
pub fn LayoutElementBuilders_StrokeCapProp::fingerprint(
  self : LayoutElementBuilders_StrokeCapProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_stroke_cap_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_stroke_cap_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$StrokeCapProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.StrokeCapProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_StrokeCapProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_StrokeCapProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_StrokeCapProp {
  let args = m_layout_element_builders_stroke_cap_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_layout_element_proto_stroke_cap_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_stroke_cap_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_stroke_cap_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_StrokeCapProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_StrokeCapProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_stroke_cap_prop__shadow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"getShadow",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$Shadow;", false,
)

///|
/// Gets the stroke cap's shadow.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#getShadow()>
pub fn LayoutElementBuilders_StrokeCapProp::shadow(
  self : LayoutElementBuilders_StrokeCapProp,
) -> ModifiersBuilders_Shadow? {
  let value = m_layout_element_builders_stroke_cap_prop__shadow.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Shadow::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_stroke_cap_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"toProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$StrokeCapProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#toProto()>
pub fn LayoutElementBuilders_StrokeCapProp::to_proto(
  self : LayoutElementBuilders_StrokeCapProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_StrokeCapProp {
  let value = m_layout_element_builders_stroke_cap_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_StrokeCapProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_StrokeCapProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_stroke_cap_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#toString()>
pub fn LayoutElementBuilders_StrokeCapProp::to_string_(
  self : LayoutElementBuilders_StrokeCapProp,
) -> String {
  let value = m_layout_element_builders_stroke_cap_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_stroke_cap_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$StrokeCapProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.StrokeCapProp#getValue()>
pub fn LayoutElementBuilders_StrokeCapProp::value(
  self : LayoutElementBuilders_StrokeCapProp,
) -> Int32 {
  let value = m_layout_element_builders_stroke_cap_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_StrokeCapProp::cast(
  obj : T,
) -> LayoutElementBuilders_StrokeCapProp? {
  @JniRuntime.cast(obj.as_jobject())
}
