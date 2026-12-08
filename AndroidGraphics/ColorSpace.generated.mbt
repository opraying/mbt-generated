///|
/// A `ColorSpace` is used to identify a specific organization of colors.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace>
/// java: android.graphics.ColorSpace
pub struct ColorSpace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace with fn from_jobject(obj) {
  ColorSpace(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace with fn static_class_name() {
  Some(b"android/graphics/ColorSpace")
}

///|
pub impl Eq for ColorSpace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace with Eq::{equal, not_equal}

///|
pub extend ColorSpace with Hash::{hash_combine, hash}

///|
pub extend ColorSpace with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace with fn to_repr(self) {
  @debug.Repr::opaque_("ColorSpace", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ColorSpace with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace {
  fn as_color_space(Self) -> ColorSpace
}

///|
pub impl IsColorSpace for ColorSpace with fn as_color_space(self) {
  self
}

///|
pub extend ColorSpace with IsColorSpace::{as_color_space}

///|
pub impl @JavaLang.IsObject for ColorSpace with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace with @JavaLang.IsObject::{as_object}

///|
let f_color_space__illuminant_a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_A", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_A>
pub fn ColorSpace::get_illuminant_a() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_a.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_B", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_B>
pub fn ColorSpace::get_illuminant_b() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_b.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_C", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_C>
pub fn ColorSpace::get_illuminant_c() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_c.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_d50 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_D50", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_D50>
pub fn ColorSpace::get_illuminant_d50() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_d50.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_d55 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_D55", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_D55>
pub fn ColorSpace::get_illuminant_d55() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_d55.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_d60 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_D60", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_D60>
pub fn ColorSpace::get_illuminant_d60() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_d60.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_d65 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_D65", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_D65>
pub fn ColorSpace::get_illuminant_d65() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_d65.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_d75 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_D75", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_D75>
pub fn ColorSpace::get_illuminant_d75() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_d75.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let f_color_space__illuminant_e : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace", b"ILLUMINANT_E", b"[F", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#ILLUMINANT_E>
pub fn ColorSpace::get_illuminant_e() -> @JniRuntime.JFloatArray? {
  match f_color_space__illuminant_e.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#MAX_ID>
pub const ColorSpace_MAX_ID : Int32 = 63

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#MIN_ID>
pub const ColorSpace_MIN_ID : Int32 = -1

///|
let m_color_space__adapt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"adapt", b"(Landroid/graphics/ColorSpace;[F)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Performs the chromatic adaptation of a color space from its native white point to the specified white point.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#adapt(android.graphics.ColorSpace,%20float[])>
pub fn[T : IsColorSpace] ColorSpace::adapt(
  color_space : T,
  white_point : @JniRuntime.JFloatArray,
) -> ColorSpace {
  let args = m_color_space__adapt.borrow_args(2)
  let held0 = color_space.as_color_space().as_jobject()
  args.set_obj(0, held0)
  let held1 = white_point.as_jobject()
  args.set_obj(1, held1)
  let value = m_color_space__adapt.invoke_static_obj(args)
  m_color_space__adapt.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_space__adapt_adaptation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"adapt", b"(Landroid/graphics/ColorSpace;[FLandroid/graphics/ColorSpace$Adaptation;)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Performs the chromatic adaptation of a color space from its native white point to the specified white point.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#adapt(android.graphics.ColorSpace,%20float[],%20android.graphics.ColorSpace.Adaptation)>
pub fn[T0 : IsColorSpace, T2 : IsColorSpace_Adaptation] ColorSpace::adapt_adaptation(
  color_space : T0,
  white_point : @JniRuntime.JFloatArray,
  adaptation : T2,
) -> ColorSpace {
  let args = m_color_space__adapt_adaptation.borrow_args(3)
  let held0 = color_space.as_color_space().as_jobject()
  args.set_obj(0, held0)
  let held1 = white_point.as_jobject()
  args.set_obj(1, held1)
  let held2 = adaptation.as_color_space_adaptation().as_jobject()
  args.set_obj(2, held2)
  let value = m_color_space__adapt_adaptation.invoke_static_obj(args)
  m_color_space__adapt_adaptation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_space__cct_to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"cctToXyz", b"(I)[F", true,
)

///|
/// Computes the chromaticity coordinates of a specified correlated color temperature (CCT) on the Planckian locus.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#cctToXyz(int)>
pub fn ColorSpace::cct_to_xyz(
  cct : Int32,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_color_space__cct_to_xyz.invoke_static_obj_i32(cct)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn ColorSpace::cct_to_xyz_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_color_space__chromatic_adaptation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"chromaticAdaptation", b"(Landroid/graphics/ColorSpace$Adaptation;[F[F)[F",
  true,
)

///|
/// Computes the chromatic adaptation transform from the specified source white point to the specified destination white point.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#chromaticAdaptation(android.graphics.ColorSpace.Adaptation,%20float[],%20float[])>
pub fn[T : IsColorSpace_Adaptation] ColorSpace::chromatic_adaptation(
  adaptation : T,
  src_white_point : @JniRuntime.JFloatArray,
  dst_white_point : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_color_space__chromatic_adaptation.borrow_args(3)
  let held0 = adaptation.as_color_space_adaptation().as_jobject()
  args.set_obj(0, held0)
  let held1 = src_white_point.as_jobject()
  args.set_obj(1, held1)
  let held2 = dst_white_point.as_jobject()
  args.set_obj(2, held2)
  let value = m_color_space__chromatic_adaptation.invoke_static_obj(args)
  m_color_space__chromatic_adaptation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn ColorSpace::chromatic_adaptation_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_color_space__component_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getComponentCount", b"()I", false,
)

///|
/// Returns the number of components that form a color value according to this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getComponentCount()>
pub fn ColorSpace::component_count(self : ColorSpace) -> Int32 {
  let value = m_color_space__component_count.invoke_i32_0(self.0)
  value
}

///|
let m_color_space__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"connect", b"(Landroid/graphics/ColorSpace;)Landroid/graphics/ColorSpace$Connector;",
  true,
)

///|
/// Connects the specified color spaces to sRGB.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#connect(android.graphics.ColorSpace)>
pub fn[T : IsColorSpace] ColorSpace::connect(
  source : T,
) -> ColorSpace_Connector {
  let value = m_color_space__connect.invoke_static_obj_obj(
    source.as_color_space().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Connector::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Connector::from_jobject(obj)
  }
}

///|
let m_color_space__connect_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"connect", b"(Landroid/graphics/ColorSpace;Landroid/graphics/ColorSpace;)Landroid/graphics/ColorSpace$Connector;",
  true,
)

///|
/// Connects two color spaces to allow conversion from the source color space to the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#connect(android.graphics.ColorSpace,%20android.graphics.ColorSpace)>
pub fn[T0 : IsColorSpace, T1 : IsColorSpace] ColorSpace::connect_color_space(
  source : T0,
  destination : T1,
) -> ColorSpace_Connector {
  let args = m_color_space__connect_color_space.borrow_args(2)
  let held0 = source.as_color_space().as_jobject()
  args.set_obj(0, held0)
  let held1 = destination.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_space__connect_color_space.invoke_static_obj(args)
  m_color_space__connect_color_space.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Connector::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Connector::from_jobject(obj)
  }
}

///|
let m_color_space__connect_color_space_render_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"connect", b"(Landroid/graphics/ColorSpace;Landroid/graphics/ColorSpace;Landroid/graphics/ColorSpace$RenderIntent;)Landroid/graphics/ColorSpace$Connector;",
  true,
)

///|
/// Connects two color spaces to allow conversion from the source color space to the destination color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#connect(android.graphics.ColorSpace,%20android.graphics.ColorSpace,%20android.graphics.ColorSpace.RenderIntent)>
pub fn[T0 : IsColorSpace, T1 : IsColorSpace, T2 : IsColorSpace_RenderIntent] ColorSpace::connect_color_space_render_intent(
  source : T0,
  destination : T1,
  intent : T2,
) -> ColorSpace_Connector {
  let args = m_color_space__connect_color_space_render_intent.borrow_args(3)
  let held0 = source.as_color_space().as_jobject()
  args.set_obj(0, held0)
  let held1 = destination.as_color_space().as_jobject()
  args.set_obj(1, held1)
  let held2 = intent.as_color_space_render_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_color_space__connect_color_space_render_intent.invoke_static_obj(
    args,
  )
  m_color_space__connect_color_space_render_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Connector::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Connector::from_jobject(obj)
  }
}

///|
let m_color_space__connect_render_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"connect", b"(Landroid/graphics/ColorSpace;Landroid/graphics/ColorSpace$RenderIntent;)Landroid/graphics/ColorSpace$Connector;",
  true,
)

///|
/// Connects the specified color spaces to sRGB.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#connect(android.graphics.ColorSpace,%20android.graphics.ColorSpace.RenderIntent)>
pub fn[T0 : IsColorSpace, T1 : IsColorSpace_RenderIntent] ColorSpace::connect_render_intent(
  source : T0,
  intent : T1,
) -> ColorSpace_Connector {
  let args = m_color_space__connect_render_intent.borrow_args(2)
  let held0 = source.as_color_space().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_color_space_render_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_space__connect_render_intent.invoke_static_obj(args)
  m_color_space__connect_render_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Connector::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Connector::from_jobject(obj)
  }
}

///|
let m_color_space__data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getDataSpace", b"()I", false,
)

///|
/// Retrieve the `android.hardware.DataSpace DataSpace` value from a `ColorSpace` object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getDataSpace()>
pub fn ColorSpace::data_space(
  self : ColorSpace,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_color_space__data_space.invoke_i32_0(self.0)
  value
}

///|
pub fn ColorSpace::data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_color_space__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace::equals(
  self : ColorSpace,
  o : T,
) -> Bool {
  let value = m_color_space__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_color_space__from_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"fromXyz", b"([F)[F", false,
)

///|
/// Converts tristimulus values from the CIE XYZ space to this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#fromXyz(float[])>
pub fn ColorSpace::from_xyz(
  self : ColorSpace,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space__from_xyz.invoke_obj_obj(self.0, v.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space__from_xyz_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"fromXyz", b"(FFF)[F", false,
)

///|
/// Converts tristimulus values from the CIE XYZ space to this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#fromXyz(float,%20float,%20float)>
pub fn ColorSpace::from_xyz_float_float_float(
  self : ColorSpace,
  x : Float,
  y : Float,
  z : Float,
) -> @JniRuntime.JFloatArray {
  let args = m_color_space__from_xyz_float_float_float.borrow_args(3)
  args.set_f32(0, x)
  args.set_f32(1, y)
  args.set_f32(2, z)
  let value = m_color_space__from_xyz_float_float_float.invoke_obj(self.0, args)
  m_color_space__from_xyz_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"get", b"(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Returns an instance of `ColorSpace` identified by the specified name.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#get(android.graphics.ColorSpace.Named)>
pub fn[T : IsColorSpace_Named] ColorSpace::get(name : T) -> ColorSpace {
  let value = m_color_space__get.invoke_static_obj_obj(
    name.as_color_space_named().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace::from_jobject(obj)
  }
}

///|
let m_color_space__get_from_data_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getFromDataSpace", b"(I)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Create a `ColorSpace` object using a `android.hardware.DataSpace DataSpace` value.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getFromDataSpace(int)>
pub fn ColorSpace::get_from_data_space(
  data_space : Int32,
) -> ColorSpace? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_color_space__get_from_data_space.invoke_static_obj_i32(
    data_space,
  )
  match value {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
pub fn ColorSpace::get_from_data_space_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_color_space__get_max_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getMaxValue", b"(I)F", false,
)

///|
/// Returns the maximum valid value for the specified component of this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getMaxValue(int)>
pub fn ColorSpace::get_max_value(self : ColorSpace, component : Int32) -> Float {
  let value = m_color_space__get_max_value.invoke_f32_i32(self.0, component)
  value
}

///|
let m_color_space__get_min_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getMinValue", b"(I)F", false,
)

///|
/// Returns the minimum valid value for the specified component of this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getMinValue(int)>
pub fn ColorSpace::get_min_value(self : ColorSpace, component : Int32) -> Float {
  let value = m_color_space__get_min_value.invoke_f32_i32(self.0, component)
  value
}

///|
let m_color_space__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#hashCode()>
pub fn ColorSpace::hash_code(self : ColorSpace) -> Int32 {
  let value = m_color_space__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_color_space__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getId", b"()I", false,
)

///|
/// Returns the ID of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getId()>
pub fn ColorSpace::id(self : ColorSpace) -> Int32 {
  let value = m_color_space__id.invoke_i32_0(self.0)
  value
}

///|
let m_color_space__is_srgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"isSrgb", b"()Z", false,
)

///|
/// Indicates whether this color space is the sRGB color space or equivalent to the sRGB color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#isSrgb()>
pub fn ColorSpace::is_srgb(self : ColorSpace) -> Bool {
  let value = m_color_space__is_srgb.invoke_bool_0(self.0)
  value
}

///|
let m_color_space__is_wide_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"isWideGamut", b"()Z", false,
)

///|
/// Returns whether this color space is a wide-gamut color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#isWideGamut()>
pub fn ColorSpace::is_wide_gamut(self : ColorSpace) -> Bool {
  let value = m_color_space__is_wide_gamut.invoke_bool_0(self.0)
  value
}

///|
let m_color_space__match_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"match", b"([FLandroid/graphics/ColorSpace$Rgb$TransferParameters;)Landroid/graphics/ColorSpace;",
  true,
)

///|
/// Returns a `Named` instance of `ColorSpace` that matches the specified RGB to CIE XYZ transform and transfer functions.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#match(float[],%20android.graphics.ColorSpace.Rgb.TransferParameters)>
pub fn[T : IsColorSpace_Rgb_TransferParameters] ColorSpace::match_(
  to_xyzd50 : @JniRuntime.JFloatArray,
  function : T,
) -> ColorSpace? {
  let args = m_color_space__match_.borrow_args(2)
  let held0 = to_xyzd50.as_jobject()
  args.set_obj(0, held0)
  let held1 = function.as_color_space_rgb_transfer_parameters().as_jobject()
  args.set_obj(1, held1)
  let value = m_color_space__match_.invoke_static_obj(args)
  m_color_space__match_.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ColorSpace::from_jobject(obj))
  }
}

///|
let m_color_space__model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getModel", b"()Landroid/graphics/ColorSpace$Model;",
  false,
)

///|
/// Return the color model of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getModel()>
pub fn ColorSpace::model(self : ColorSpace) -> ColorSpace_Model {
  let value = m_color_space__model.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Model::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ColorSpace_Model::from_jobject(obj)
  }
}

///|
let m_color_space__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getName()>
pub fn ColorSpace::name(self : ColorSpace) -> String {
  let value = m_color_space__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_color_space__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the object.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#toString()>
pub fn ColorSpace::to_string_(self : ColorSpace) -> String {
  let value = m_color_space__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_color_space__to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"toXyz", b"([F)[F", false,
)

///|
/// Converts a color value from this color space's model to tristimulus CIE XYZ values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#toXyz(float[])>
pub fn ColorSpace::to_xyz(
  self : ColorSpace,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space__to_xyz.invoke_obj_obj(self.0, v.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space__to_xyz_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace", b"toXyz", b"(FFF)[F", false,
)

///|
/// Converts a color value from this color space's model to tristimulus CIE XYZ values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#toXyz(float,%20float,%20float)>
pub fn ColorSpace::to_xyz_float_float_float(
  self : ColorSpace,
  r : Float,
  g : Float,
  b : Float,
) -> @JniRuntime.JFloatArray {
  let args = m_color_space__to_xyz_float_float_float.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  let value = m_color_space__to_xyz_float_float_float.invoke_obj(self.0, args)
  m_color_space__to_xyz_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace::cast(obj : T) -> ColorSpace? {
  @JniRuntime.cast(obj.as_jobject())
}
