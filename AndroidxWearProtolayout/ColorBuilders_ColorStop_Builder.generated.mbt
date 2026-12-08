///|
/// Builder for `ColorStop`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop.Builder>
/// java: androidx.wear.protolayout.ColorBuilders$ColorStop$Builder
pub struct ColorBuilders_ColorStop_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop_Builder with fn from_jobject(
  obj,
) {
  ColorBuilders_ColorStop_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorBuilders_ColorStop_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ColorBuilders$ColorStop$Builder")
}

///|
pub impl Eq for ColorBuilders_ColorStop_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorBuilders_ColorStop_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorBuilders_ColorStop_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorBuilders_ColorStop_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorBuilders_ColorStop_Builder with Eq::{equal, not_equal}

///|
pub extend ColorBuilders_ColorStop_Builder with Hash::{hash_combine, hash}

///|
pub extend ColorBuilders_ColorStop_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorBuilders_ColorStop_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorBuilders_ColorStop_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorBuilders_ColorStop_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorBuilders_ColorStop_Builder {
  fn as_color_builders_color_stop_builder(Self) -> ColorBuilders_ColorStop_Builder
}

///|
pub impl IsColorBuilders_ColorStop_Builder for ColorBuilders_ColorStop_Builder with fn as_color_builders_color_stop_builder(
  self,
) {
  self
}

///|
pub extend ColorBuilders_ColorStop_Builder with IsColorBuilders_ColorStop_Builder::{
  as_color_builders_color_stop_builder,
}

///|
pub impl @JavaLang.IsObject for ColorBuilders_ColorStop_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorBuilders_ColorStop_Builder with @JavaLang.IsObject::{as_object}

///|
let m_color_builders_color_stop_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop$Builder", b"build", b"()Landroidx/wear/protolayout/ColorBuilders$ColorStop;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop.Builder#build()>
pub fn ColorBuilders_ColorStop_Builder::build(
  self : ColorBuilders_ColorStop_Builder,
) -> ColorBuilders_ColorStop {
  let value = m_color_builders_color_stop_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorStop::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorBuilders_ColorStop::from_jobject(obj)
  }
}

///|
let m_color_builders_color_stop_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ColorBuilders$ColorStop$Builder", b"<init>", b"(Landroidx/wear/protolayout/ColorBuilders$ColorProp;Landroidx/wear/protolayout/TypeBuilders$FloatProp;)V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ColorBuilders.ColorStop.Builder#Builder(androidx.wear.protolayout.ColorBuilders.ColorProp,%20androidx.wear.protolayout.TypeBuilders.FloatProp)>
pub fn[T0 : IsColorBuilders_ColorProp, T1 : IsTypeBuilders_FloatProp] ColorBuilders_ColorStop_Builder::new(
  color : T0,
  offset : T1,
) -> ColorBuilders_ColorStop_Builder {
  let args = m_color_builders_color_stop_builder__new.borrow_args(2)
  let held0 = color.as_color_builders_color_prop().as_jobject()
  args.set_obj(0, held0)
  let held1 = offset.as_type_builders_float_prop().as_jobject()
  args.set_obj(1, held1)
  let made = m_color_builders_color_stop_builder__new.invoke_new(args)
  m_color_builders_color_stop_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ColorBuilders_ColorStop_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorBuilders_ColorStop_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorBuilders_ColorStop_Builder::cast(
  obj : T,
) -> ColorBuilders_ColorStop_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
