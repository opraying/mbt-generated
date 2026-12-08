///|
/// An extensible `FontVariant` property.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontVariantProp
pub struct LayoutElementBuilders_FontVariantProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontVariantProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontVariantProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp")
}

///|
pub impl Eq for LayoutElementBuilders_FontVariantProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontVariantProp with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontVariantProp with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontVariantProp with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontVariantProp with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontVariantProp with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontVariantProp with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontVariantProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontVariantProp {
  fn as_layout_element_builders_font_variant_prop(Self) -> LayoutElementBuilders_FontVariantProp
}

///|
pub impl IsLayoutElementBuilders_FontVariantProp for LayoutElementBuilders_FontVariantProp with fn as_layout_element_builders_font_variant_prop(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontVariantProp with IsLayoutElementBuilders_FontVariantProp::{
  as_layout_element_builders_font_variant_prop,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontVariantProp with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontVariantProp with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_variant_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp#getFingerprint()>
pub fn LayoutElementBuilders_FontVariantProp::fingerprint(
  self : LayoutElementBuilders_FontVariantProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_font_variant_prop__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_variant_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/LayoutElementProto$FontVariantProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$FontVariantProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.FontVariantProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_FontVariantProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_FontVariantProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_FontVariantProp {
  let args = m_layout_element_builders_font_variant_prop__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_layout_element_proto_font_variant_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_font_variant_prop__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_font_variant_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontVariantProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_FontVariantProp::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_variant_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp", b"toProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$FontVariantProp;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp#toProto()>
pub fn LayoutElementBuilders_FontVariantProp::to_proto(
  self : LayoutElementBuilders_FontVariantProp,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_FontVariantProp {
  let value = m_layout_element_builders_font_variant_prop__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontVariantProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontVariantProp::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_font_variant_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp#toString()>
pub fn LayoutElementBuilders_FontVariantProp::to_string_(
  self : LayoutElementBuilders_FontVariantProp,
) -> String {
  let value = m_layout_element_builders_font_variant_prop__to_string_.invoke_string_0(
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
let m_layout_element_builders_font_variant_prop__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontVariantProp", b"getValue",
  b"()I", false,
)

///|
/// Gets the value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontVariantProp#getValue()>
pub fn LayoutElementBuilders_FontVariantProp::value(
  self : LayoutElementBuilders_FontVariantProp,
) -> Int32 {
  let value = m_layout_element_builders_font_variant_prop__value.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontVariantProp::cast(
  obj : T,
) -> LayoutElementBuilders_FontVariantProp? {
  @JniRuntime.cast(obj.as_jobject())
}
