///|
/// A property defining a color.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp>
/// java: androidx.wear.protolayout.ColorBuilders$ColorProp
pub struct ColorBuilders_ColorProp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn from_jobject(
  obj,
) {
  ColorBuilders_ColorProp(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorProp with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$ColorProp")
}

///|
pub impl Eq for ColorBuilders_ColorProp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_ColorProp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_ColorProp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_ColorProp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_ColorProp with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_ColorProp with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_ColorProp with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_ColorProp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_ColorProp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_ColorProp with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_ColorProp {
  fn as_color_builders_color_prop(Self) -> ColorBuilders_ColorProp
}

///|
pub impl IsColorBuilders_ColorProp for ColorBuilders_ColorProp with fn as_color_builders_color_prop(
  self,
) {
  self
}

///|
pub extend ColorBuilders_ColorProp with IsColorBuilders_ColorProp::{
  as_color_builders_color_prop,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_ColorProp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_ColorProp with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_color_prop__argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"getArgb", b"()I", false,
)

///|
/// Gets the static color value, in ARGB format.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#getArgb()>
pub fn ColorBuilders_ColorProp::argb(self : ColorBuilders_ColorProp) -> Int32 {
  let value = m_color_builders_color_prop__argb.invoke_i32_0(self.0)
  value
}

///|
let m_color_builders_color_prop__dynamic_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"getDynamicValue", b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  false,
)

///|
/// Gets the dynamic value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#getDynamicValue()>
pub fn ColorBuilders_ColorProp::dynamic_value(
  self : ColorBuilders_ColorProp,
) -> @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicColor? {
  let value = m_color_builders_color_prop__dynamic_value.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.DynamicBuilders_DynamicColor::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_color_builders_color_prop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#getFingerprint()>
pub fn ColorBuilders_ColorProp::fingerprint(
  self : ColorBuilders_ColorProp,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_color_builders_color_prop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_color_builders_color_prop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"fromProto", b"(Landroidx/wear/protolayout/proto/ColorProto$ColorProp;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#fromProto(androidx.wear.protolayout.proto.ColorProto.ColorProp,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsColorProto_ColorProp,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ColorBuilders_ColorProp::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ColorBuilders_ColorProp {
  let args = m_color_builders_color_prop__from_proto.borrow_args(2)
  let held0 = proto.as_color_proto_color_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_color_builders_color_prop__from_proto.invoke_static_obj(args)
  m_color_builders_color_prop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp::from_jobject(obj)
  }
}

///|
let m_color_builders_color_prop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"toProto", b"()Landroidx/wear/protolayout/proto/ColorProto$ColorProp;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#toProto()>
pub fn ColorBuilders_ColorProp::to_proto(
  self : ColorBuilders_ColorProp,
) -> @AndroidxWearProtolayoutProto.ColorProto_ColorProp {
  let value = m_color_builders_color_prop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ColorProto_ColorProp::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ColorProto_ColorProp::from_jobject(obj)
  }
}

///|
let m_color_builders_color_prop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorProp", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorProp#toString()>
pub fn ColorBuilders_ColorProp::to_string_(
  self : ColorBuilders_ColorProp,
) -> String {
  let value = m_color_builders_color_prop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_ColorProp::cast(
  obj : T,
) -> ColorBuilders_ColorProp? {
  @JniRuntime.cast(obj.as_jobject())
}
