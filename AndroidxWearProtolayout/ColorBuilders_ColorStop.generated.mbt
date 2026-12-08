///|
/// A color and an offset, determining a color position in a gradient.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop>
/// java: androidx.wear.protolayout.ColorBuilders$ColorStop
pub struct ColorBuilders_ColorStop(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop with fn from_jobject(
  obj,
) {
  ColorBuilders_ColorStop(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$ColorStop")
}

///|
pub impl Eq for ColorBuilders_ColorStop with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_ColorStop with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_ColorStop with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_ColorStop with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_ColorStop with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_ColorStop with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_ColorStop with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_ColorStop with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_ColorStop",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_ColorStop with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_ColorStop {
  fn as_color_builders_color_stop(Self) -> ColorBuilders_ColorStop
}

///|
pub impl IsColorBuilders_ColorStop for ColorBuilders_ColorStop with fn as_color_builders_color_stop(
  self,
) {
  self
}

///|
pub extend ColorBuilders_ColorStop with IsColorBuilders_ColorStop::{
  as_color_builders_color_stop,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_ColorStop with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_ColorStop with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_color_stop__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"getColor", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the color for this stop.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#getColor()>
pub fn ColorBuilders_ColorStop::color(
  self : ColorBuilders_ColorStop,
) -> ColorBuilders_ColorProp {
  let value = m_color_builders_color_stop__color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorProp::from_jobject(obj)
  }
}

///|
let m_color_builders_color_stop__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#getFingerprint()>
pub fn ColorBuilders_ColorStop::fingerprint(
  self : ColorBuilders_ColorStop,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_color_builders_color_stop__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_color_builders_color_stop__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"fromProto", b"(Landroidx/wear/protolayout/proto/ColorProto$ColorStop;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ColorBuilders$ColorStop;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#fromProto(androidx.wear.protolayout.proto.ColorProto.ColorStop,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsColorProto_ColorStop,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ColorBuilders_ColorStop::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ColorBuilders_ColorStop {
  let args = m_color_builders_color_stop__from_proto.borrow_args(2)
  let held0 = proto.as_color_proto_color_stop().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_color_builders_color_stop__from_proto.invoke_static_obj(args)
  m_color_builders_color_stop__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorStop::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorStop::from_jobject(obj)
  }
}

///|
let m_color_builders_color_stop__offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"getOffset", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the relative offset for this color, between 0 and 1.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#getOffset()>
pub fn ColorBuilders_ColorStop::offset(
  self : ColorBuilders_ColorStop,
) -> TypeBuilders_FloatProp? {
  let value = m_color_builders_color_stop__offset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_FloatProp::from_jobject(obj))
  }
}

///|
let m_color_builders_color_stop__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"toProto", b"()Landroidx/wear/protolayout/proto/ColorProto$ColorStop;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#toProto()>
pub fn ColorBuilders_ColorStop::to_proto(
  self : ColorBuilders_ColorStop,
) -> @AndroidxWearProtolayoutProto.ColorProto_ColorStop {
  let value = m_color_builders_color_stop__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ColorProto_ColorStop::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ColorProto_ColorStop::from_jobject(obj)
  }
}

///|
let m_color_builders_color_stop__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop#toString()>
pub fn ColorBuilders_ColorStop::to_string_(
  self : ColorBuilders_ColorStop,
) -> String {
  let value = m_color_builders_color_stop__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_ColorStop::cast(
  obj : T,
) -> ColorBuilders_ColorStop? {
  @JniRuntime.cast(obj.as_jobject())
}
