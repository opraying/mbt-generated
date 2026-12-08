///|
/// An extensible `TextOverflow` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$TextOverflowProp
pub struct LayoutElementBuilders_TextOverflowProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflowProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflowProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_TextOverflowProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_TextOverflowProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp")
}

///|
pub impl Eq for LayoutElementBuilders_TextOverflowProp with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_TextOverflowProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_TextOverflowProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_TextOverflowProp with Hash::{
  hash_combine,
  hash,
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_TextOverflowProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_TextOverflowProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_TextOverflowProp {
  fn as_layout_element_builders_text_overflow_prop(Self) -> LayoutElementBuilders_TextOverflowProp
}

///|
pub impl IsLayoutElementBuilders_TextOverflowProp for LayoutElementBuilders_TextOverflowProp with fn as_layout_element_builders_text_overflow_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with IsLayoutElementBuilders_TextOverflowProp::{
  as_layout_element_builders_text_overflow_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_TextOverflowProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_TextOverflowProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_text_overflow_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp#getFingerprint()>
pub fn LayoutElementBuilders_TextOverflowProp::fingerprint(
  self : LayoutElementBuilders_TextOverflowProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_text_overflow_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_text_overflow_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$TextOverflowProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.TextOverflowProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_TextOverflowProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_TextOverflowProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_TextOverflowProp {
  let args = m_layout_element_builders_text_overflow_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_layout_element_proto_text_overflow_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_text_overflow_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_text_overflow_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_TextOverflowProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_TextOverflowProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_text_overflow_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$TextOverflowProp;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp#toProto()>
pub fn LayoutElementBuilders_TextOverflowProp::to_proto(
  self : LayoutElementBuilders_TextOverflowProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_TextOverflowProp {
  let value = m_layout_element_builders_text_overflow_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_TextOverflowProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_TextOverflowProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_text_overflow_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp#toString()>
pub fn LayoutElementBuilders_TextOverflowProp::to_string_(
  self : LayoutElementBuilders_TextOverflowProp,
) -> String {
  let value = m_layout_element_builders_text_overflow_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_text_overflow_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$TextOverflowProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.TextOverflowProp#getValue()>
pub fn LayoutElementBuilders_TextOverflowProp::value(
  self : LayoutElementBuilders_TextOverflowProp,
) -> Int32 {
  let value = m_layout_element_builders_text_overflow_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_TextOverflowProp::cast(
  obj : T,
) -> LayoutElementBuilders_TextOverflowProp? {
  @JniRuntime.cast(obj.as_jobject())
}
