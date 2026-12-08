///|
/// A sweep gradient with the given colors dispersed around its center with offsets defined in each color stop.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient>
/// java: androidx.wear.protolayout.ColorBuilders$SweepGradient
pub struct ColorBuilders_SweepGradient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient with fn from_jobject(
  obj,
) {
  ColorBuilders_SweepGradient(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_SweepGradient with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$SweepGradient")
}

///|
pub impl Eq for ColorBuilders_SweepGradient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_SweepGradient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_SweepGradient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_SweepGradient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_SweepGradient with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_SweepGradient with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_SweepGradient with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_SweepGradient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_SweepGradient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_SweepGradient with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_SweepGradient {
  fn as_color_builders_sweep_gradient(Self) -> ColorBuilders_SweepGradient
}

///|
pub impl IsColorBuilders_SweepGradient for ColorBuilders_SweepGradient with fn as_color_builders_sweep_gradient(
  self,
) {
  self
}

///|
pub extend ColorBuilders_SweepGradient with IsColorBuilders_SweepGradient::{
  as_color_builders_sweep_gradient,
}

///|
pub impl IsColorBuilders_Brush for ColorBuilders_SweepGradient with fn as_color_builders_brush(
  self,
) {
  ColorBuilders_Brush::from_jobject(self.0)
}

///|
pub extend ColorBuilders_SweepGradient with IsColorBuilders_Brush::{
  as_color_builders_brush,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_SweepGradient with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_SweepGradient with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_sweep_gradient__color_stops : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"getColorStops", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the color stops defining how the colors are distributed around the gradient center.
/// signature: ()Ljava/util/List<Landroidx/wear/protolayout/ColorBuilders$ColorStop;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#getColorStops()>
pub fn ColorBuilders_SweepGradient::color_stops(
  self : ColorBuilders_SweepGradient,
) -> @JavaUtil.List[ColorBuilders_ColorStop] {
  let value = m_color_builders_sweep_gradient__color_stops.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient__end_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"getEndAngle", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the end angle of the gradient, relative to the element's base angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#getEndAngle()>
pub fn ColorBuilders_SweepGradient::end_angle(
  self : ColorBuilders_SweepGradient,
) -> DimensionBuilders_DegreesProp {
  let value = m_color_builders_sweep_gradient__end_angle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#getFingerprint()>
pub fn ColorBuilders_SweepGradient::fingerprint(
  self : ColorBuilders_SweepGradient,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_color_builders_sweep_gradient__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_color_builders_sweep_gradient__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"fromProto", b"(Landroidx/wear/protolayout/proto/ColorProto$SweepGradient;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ColorBuilders$SweepGradient;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#fromProto(androidx.wear.protolayout.proto.ColorProto.SweepGradient,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsColorProto_SweepGradient,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ColorBuilders_SweepGradient::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ColorBuilders_SweepGradient {
  let args = m_color_builders_sweep_gradient__from_proto.borrow_args(2)
  let held0 = proto.as_color_proto_sweep_gradient().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_color_builders_sweep_gradient__from_proto.invoke_static_obj(
    args,
  )
  m_color_builders_sweep_gradient__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_SweepGradient::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_SweepGradient::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient__start_angle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"getStartAngle", b"()Landroidx/wear/protolayout/DimensionBuilders$DegreesProp;",
  false,
)

///|
/// Gets the start angle of the gradient relative to the element's base angle.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#getStartAngle()>
pub fn ColorBuilders_SweepGradient::start_angle(
  self : ColorBuilders_SweepGradient,
) -> DimensionBuilders_DegreesProp {
  let value = m_color_builders_sweep_gradient__start_angle.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DimensionBuilders_DegreesProp::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DimensionBuilders_DegreesProp::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient__to_brush_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"toBrushProto", b"()Landroidx/wear/protolayout/proto/ColorProto$Brush;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#toBrushProto()>
pub fn ColorBuilders_SweepGradient::to_brush_proto(
  self : ColorBuilders_SweepGradient,
) -> @AndroidxWearProtolayoutProto.ColorProto_Brush {
  let value = m_color_builders_sweep_gradient__to_brush_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ColorProto_Brush::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ColorProto_Brush::from_jobject(obj)
  }
}

///|
let m_color_builders_sweep_gradient__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$SweepGradient", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.SweepGradient#toString()>
pub fn ColorBuilders_SweepGradient::to_string_(
  self : ColorBuilders_SweepGradient,
) -> String {
  let value = m_color_builders_sweep_gradient__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_SweepGradient::cast(
  obj : T,
) -> ColorBuilders_SweepGradient? {
  @JniRuntime.cast(obj.as_jobject())
}
