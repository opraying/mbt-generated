///|
/// An extensible `ArcDirection` property that can be set to any curved element to control the drawing direction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ArcDirectionProp
pub struct LayoutElementBuilders_ArcDirectionProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ArcDirectionProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ArcDirectionProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp")
}

///|
pub impl Eq for LayoutElementBuilders_ArcDirectionProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ArcDirectionProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ArcDirectionProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ArcDirectionProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ArcDirectionProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ArcDirectionProp {
  fn as_layout_element_builders_arc_direction_prop(Self) -> LayoutElementBuilders_ArcDirectionProp
}

///|
pub impl IsLayoutElementBuilders_ArcDirectionProp for LayoutElementBuilders_ArcDirectionProp with fn as_layout_element_builders_arc_direction_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with IsLayoutElementBuilders_ArcDirectionProp::{
  as_layout_element_builders_arc_direction_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ArcDirectionProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ArcDirectionProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_arc_direction_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp#getFingerprint()>
pub fn LayoutElementBuilders_ArcDirectionProp::fingerprint(
  self : LayoutElementBuilders_ArcDirectionProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_arc_direction_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_arc_direction_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ArcDirectionProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ArcDirectionProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ArcDirectionProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ArcDirectionProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ArcDirectionProp {
  let args = m_layout_element_builders_arc_direction_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_layout_element_proto_arc_direction_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_arc_direction_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_arc_direction_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ArcDirectionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_ArcDirectionProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_arc_direction_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ArcDirectionProp;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp#toProto()>
pub fn LayoutElementBuilders_ArcDirectionProp::to_proto(
  self : LayoutElementBuilders_ArcDirectionProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ArcDirectionProp {
  let value = m_layout_element_builders_arc_direction_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcDirectionProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_ArcDirectionProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_arc_direction_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp#toString()>
pub fn LayoutElementBuilders_ArcDirectionProp::to_string_(
  self : LayoutElementBuilders_ArcDirectionProp,
) -> String {
  let value = m_layout_element_builders_arc_direction_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_arc_direction_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ArcDirectionProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ArcDirectionProp#getValue()>
pub fn LayoutElementBuilders_ArcDirectionProp::value(
  self : LayoutElementBuilders_ArcDirectionProp,
) -> Int32 {
  let value = m_layout_element_builders_arc_direction_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ArcDirectionProp::cast(
  obj : T,
) -> LayoutElementBuilders_ArcDirectionProp? {
  @JniRuntime.cast(obj.as_jobject())
}
