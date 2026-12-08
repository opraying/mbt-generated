///|
/// An RGB color space is an additive color space using the `Model#RGB RGB` color model (a color is therefore represented by a tuple of 3 numbers).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb>
/// java: android.graphics.ColorSpace$Rgb
pub struct ColorSpace_Rgb(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb with fn from_jobject(obj) {
  ColorSpace_Rgb(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Rgb")
}

///|
pub impl Eq for ColorSpace_Rgb with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Rgb with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Rgb with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Rgb with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Rgb with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Rgb with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Rgb with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Rgb with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ColorSpace_Rgb",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Rgb with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Rgb {
  fn as_color_space_rgb(Self) -> ColorSpace_Rgb
}

///|
pub impl IsColorSpace_Rgb for ColorSpace_Rgb with fn as_color_space_rgb(self) {
  self
}

///|
pub extend ColorSpace_Rgb with IsColorSpace_Rgb::{as_color_space_rgb}

///|
pub impl IsColorSpace for ColorSpace_Rgb with fn as_color_space(self) {
  ColorSpace::from_jobject(self.0)
}

///|
pub extend ColorSpace_Rgb with IsColorSpace::{as_color_space}

///|
pub impl @JavaLang.IsObject for ColorSpace_Rgb with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Rgb with @JavaLang.IsObject::{as_object}

///|
let m_color_space_rgb__eotf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getEotf", b"()Ljava/util/function/DoubleUnaryOperator;",
  false,
)

///|
/// Returns the electro-optical transfer function (EOTF) of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getEotf()>
pub fn ColorSpace_Rgb::eotf(
  self : ColorSpace_Rgb,
) -> @JavaUtilFunction.DoubleUnaryOperator {
  let value = m_color_space_rgb__eotf.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilFunction.DoubleUnaryOperator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @JavaUtilFunction.DoubleUnaryOperator::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_Rgb::equals(
  self : ColorSpace_Rgb,
  o : T,
) -> Bool {
  let value = m_color_space_rgb__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_color_space_rgb__from_linear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"fromLinear", b"([F)[F", false,
)

///|
/// Encodes an RGB value from linear space to this color space's "gamma space".
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#fromLinear(float[])>
pub fn ColorSpace_Rgb::from_linear(
  self : ColorSpace_Rgb,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__from_linear.invoke_obj_obj(
    self.0,
    v.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__from_linear_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"fromLinear", b"(FFF)[F", false,
)

///|
/// Encodes an RGB value from linear space to this color space's "gamma space".
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#fromLinear(float,%20float,%20float)>
pub fn ColorSpace_Rgb::from_linear_float_float_float(
  self : ColorSpace_Rgb,
  r : Float,
  g : Float,
  b : Float,
) -> @JniRuntime.JFloatArray {
  let args = m_color_space_rgb__from_linear_float_float_float.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  let value = m_color_space_rgb__from_linear_float_float_float.invoke_obj(
    self.0,
    args,
  )
  m_color_space_rgb__from_linear_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__from_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"fromXyz", b"([F)[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#fromXyz(float[])>
pub fn ColorSpace_Rgb::from_xyz(
  self : ColorSpace_Rgb,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__from_xyz.invoke_obj_obj(self.0, v.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__get_inverse_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getInverseTransform", b"([F)[F", false,
)

///|
/// Copies the inverse transform of this color space in specified array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getInverseTransform(float[])>
pub fn ColorSpace_Rgb::get_inverse_transform(
  self : ColorSpace_Rgb,
  inverse_transform : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__get_inverse_transform.invoke_obj_obj(
    self.0,
    inverse_transform.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__get_max_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getMaxValue", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getMaxValue(int)>
pub fn ColorSpace_Rgb::get_max_value(
  self : ColorSpace_Rgb,
  component : Int32,
) -> Float {
  let value = m_color_space_rgb__get_max_value.invoke_f32_i32(self.0, component)
  value
}

///|
let m_color_space_rgb__get_min_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getMinValue", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getMinValue(int)>
pub fn ColorSpace_Rgb::get_min_value(
  self : ColorSpace_Rgb,
  component : Int32,
) -> Float {
  let value = m_color_space_rgb__get_min_value.invoke_f32_i32(self.0, component)
  value
}

///|
let m_color_space_rgb__get_primaries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getPrimaries", b"([F)[F", false,
)

///|
/// Copies the primaries of this color space in specified array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getPrimaries(float[])>
pub fn ColorSpace_Rgb::get_primaries(
  self : ColorSpace_Rgb,
  primaries : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__get_primaries.invoke_obj_obj(
    self.0,
    primaries.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__get_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getTransform", b"([F)[F", false,
)

///|
/// Copies the transform of this color space in specified array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getTransform(float[])>
pub fn ColorSpace_Rgb::get_transform(
  self : ColorSpace_Rgb,
  transform : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__get_transform.invoke_obj_obj(
    self.0,
    transform.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__get_white_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getWhitePoint", b"([F)[F", false,
)

///|
/// Copies the non-adapted CIE xyY white point of this color space in specified array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getWhitePoint(float[])>
pub fn ColorSpace_Rgb::get_white_point(
  self : ColorSpace_Rgb,
  white_point : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__get_white_point.invoke_obj_obj(
    self.0,
    white_point.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#hashCode()>
pub fn ColorSpace_Rgb::hash_code(self : ColorSpace_Rgb) -> Int32 {
  let value = m_color_space_rgb__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_color_space_rgb__inverse_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getInverseTransform", b"()[F", false,
)

///|
/// Returns the inverse transform of this color space as a new array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getInverseTransform()>
pub fn ColorSpace_Rgb::inverse_transform(
  self : ColorSpace_Rgb,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__inverse_transform.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__is_srgb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"isSrgb", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#isSrgb()>
pub fn ColorSpace_Rgb::is_srgb(self : ColorSpace_Rgb) -> Bool {
  let value = m_color_space_rgb__is_srgb.invoke_bool_0(self.0)
  value
}

///|
let m_color_space_rgb__is_wide_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"isWideGamut", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#isWideGamut()>
pub fn ColorSpace_Rgb::is_wide_gamut(self : ColorSpace_Rgb) -> Bool {
  let value = m_color_space_rgb__is_wide_gamut.invoke_bool_0(self.0)
  value
}

///|
let m_color_space_rgb__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[FLandroid/graphics/ColorSpace$Rgb$TransferParameters;)V",
  false,
)

///|
/// Creates a new RGB color space using a 3x3 column-major transform matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20android.graphics.ColorSpace.Rgb.TransferParameters)>
pub fn[T : IsColorSpace_Rgb_TransferParameters] ColorSpace_Rgb::new(
  name : String,
  to_xyz : @JniRuntime.JFloatArray,
  function : T,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new.borrow_args(3)
  args.set_string(0, name)
  let held1 = to_xyz.as_jobject()
  args.set_obj(1, held1)
  let held2 = function.as_color_space_rgb_transfer_parameters().as_jobject()
  args.set_obj(2, held2)
  let made = m_color_space_rgb__new.invoke_new(args)
  args.drop_locals()
  m_color_space_rgb__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__new_array_float_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[F[FD)V", false,
)

///|
/// Creates a new RGB color space using a specified set of primaries and a specified white point.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20float[],%20double)>
pub fn ColorSpace_Rgb::new_array_float_double(
  name : String,
  primaries : @JniRuntime.JFloatArray,
  white_point : @JniRuntime.JFloatArray,
  gamma : Double,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new_array_float_double.borrow_args(4)
  args.set_string(0, name)
  let held1 = primaries.as_jobject()
  args.set_obj(1, held1)
  let held2 = white_point.as_jobject()
  args.set_obj(2, held2)
  args.set_f64(3, gamma)
  let made = m_color_space_rgb__new_array_float_double.invoke_new(args)
  args.drop_locals()
  m_color_space_rgb__new_array_float_double.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__new_array_float_double_unary_operator_double_unary_operator_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[F[FLjava/util/function/DoubleUnaryOperator;Ljava/util/function/DoubleUnaryOperator;FF)V",
  false,
)

///|
/// Creates a new RGB color space using a specified set of primaries and a specified white point.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20float[],%20java.util.function.DoubleUnaryOperator,%20java.util.function.DoubleUnaryOperator,%20float,%20float)>
pub fn[
  T3 : @JavaUtilFunction.IsDoubleUnaryOperator,
  T4 : @JavaUtilFunction.IsDoubleUnaryOperator,
] ColorSpace_Rgb::new_array_float_double_unary_operator_double_unary_operator_float_float(
  name : String,
  primaries : @JniRuntime.JFloatArray,
  white_point : @JniRuntime.JFloatArray,
  oetf : T3,
  eotf : T4,
  min : Float,
  max : Float,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new_array_float_double_unary_operator_double_unary_operator_float_float.borrow_args(
    7,
  )
  args.set_string(0, name)
  let held1 = primaries.as_jobject()
  args.set_obj(1, held1)
  let held2 = white_point.as_jobject()
  args.set_obj(2, held2)
  let held3 = oetf.as_double_unary_operator().as_jobject()
  args.set_obj(3, held3)
  let held4 = eotf.as_double_unary_operator().as_jobject()
  args.set_obj(4, held4)
  args.set_f32(5, min)
  args.set_f32(6, max)
  let made = m_color_space_rgb__new_array_float_double_unary_operator_double_unary_operator_float_float.invoke_new(
    args,
  )
  args.drop_locals()
  m_color_space_rgb__new_array_float_double_unary_operator_double_unary_operator_float_float.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__new_array_float_transfer_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[F[FLandroid/graphics/ColorSpace$Rgb$TransferParameters;)V",
  false,
)

///|
/// Creates a new RGB color space using a specified set of primaries and a specified white point.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20float[],%20android.graphics.ColorSpace.Rgb.TransferParameters)>
pub fn[T : IsColorSpace_Rgb_TransferParameters] ColorSpace_Rgb::new_array_float_transfer_parameters(
  name : String,
  primaries : @JniRuntime.JFloatArray,
  white_point : @JniRuntime.JFloatArray,
  function : T,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new_array_float_transfer_parameters.borrow_args(
    4,
  )
  args.set_string(0, name)
  let held1 = primaries.as_jobject()
  args.set_obj(1, held1)
  let held2 = white_point.as_jobject()
  args.set_obj(2, held2)
  let held3 = function.as_color_space_rgb_transfer_parameters().as_jobject()
  args.set_obj(3, held3)
  let made = m_color_space_rgb__new_array_float_transfer_parameters.invoke_new(
    args,
  )
  args.drop_locals()
  m_color_space_rgb__new_array_float_transfer_parameters.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[FD)V", false,
)

///|
/// Creates a new RGB color space using a 3x3 column-major transform matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20double)>
pub fn ColorSpace_Rgb::new_double(
  name : String,
  to_xyz : @JniRuntime.JFloatArray,
  gamma : Double,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new_double.borrow_args(3)
  args.set_string(0, name)
  let held1 = to_xyz.as_jobject()
  args.set_obj(1, held1)
  args.set_f64(2, gamma)
  let made = m_color_space_rgb__new_double.invoke_new(args)
  args.drop_locals()
  m_color_space_rgb__new_double.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__new_double_unary_operator_double_unary_operator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"<init>", b"(Ljava/lang/String;[FLjava/util/function/DoubleUnaryOperator;Ljava/util/function/DoubleUnaryOperator;)V",
  false,
)

///|
/// Creates a new RGB color space using a 3x3 column-major transform matrix.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#Rgb(java.lang.String,%20float[],%20java.util.function.DoubleUnaryOperator,%20java.util.function.DoubleUnaryOperator)>
pub fn[
  T2 : @JavaUtilFunction.IsDoubleUnaryOperator,
  T3 : @JavaUtilFunction.IsDoubleUnaryOperator,
] ColorSpace_Rgb::new_double_unary_operator_double_unary_operator(
  name : String,
  to_xyz : @JniRuntime.JFloatArray,
  oetf : T2,
  eotf : T3,
) -> ColorSpace_Rgb {
  let args = m_color_space_rgb__new_double_unary_operator_double_unary_operator.borrow_args(
    4,
  )
  args.set_string(0, name)
  let held1 = to_xyz.as_jobject()
  args.set_obj(1, held1)
  let held2 = oetf.as_double_unary_operator().as_jobject()
  args.set_obj(2, held2)
  let held3 = eotf.as_double_unary_operator().as_jobject()
  args.set_obj(3, held3)
  let made = m_color_space_rgb__new_double_unary_operator_double_unary_operator.invoke_new(
    args,
  )
  args.drop_locals()
  m_color_space_rgb__new_double_unary_operator_double_unary_operator.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ColorSpace_Rgb::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb__oetf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getOetf", b"()Ljava/util/function/DoubleUnaryOperator;",
  false,
)

///|
/// Returns the opto-electronic transfer function (OETF) of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getOetf()>
pub fn ColorSpace_Rgb::oetf(
  self : ColorSpace_Rgb,
) -> @JavaUtilFunction.DoubleUnaryOperator {
  let value = m_color_space_rgb__oetf.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtilFunction.DoubleUnaryOperator::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @JavaUtilFunction.DoubleUnaryOperator::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__primaries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getPrimaries", b"()[F", false,
)

///|
/// Returns the primaries of this color space as a new array of 6 floats.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getPrimaries()>
pub fn ColorSpace_Rgb::primaries(
  self : ColorSpace_Rgb,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__primaries.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__to_linear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"toLinear", b"([F)[F", false,
)

///|
/// Decodes an RGB value to linear space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#toLinear(float[])>
pub fn ColorSpace_Rgb::to_linear(
  self : ColorSpace_Rgb,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__to_linear.invoke_obj_obj(
    self.0,
    v.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__to_linear_float_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"toLinear", b"(FFF)[F", false,
)

///|
/// Decodes an RGB value to linear space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#toLinear(float,%20float,%20float)>
pub fn ColorSpace_Rgb::to_linear_float_float_float(
  self : ColorSpace_Rgb,
  r : Float,
  g : Float,
  b : Float,
) -> @JniRuntime.JFloatArray {
  let args = m_color_space_rgb__to_linear_float_float_float.borrow_args(3)
  args.set_f32(0, r)
  args.set_f32(1, g)
  args.set_f32(2, b)
  let value = m_color_space_rgb__to_linear_float_float_float.invoke_obj(
    self.0,
    args,
  )
  m_color_space_rgb__to_linear_float_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__to_xyz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"toXyz", b"([F)[F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#toXyz(float[])>
pub fn ColorSpace_Rgb::to_xyz(
  self : ColorSpace_Rgb,
  v : @JniRuntime.JFloatArray,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__to_xyz.invoke_obj_obj(self.0, v.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__transfer_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getTransferParameters", b"()Landroid/graphics/ColorSpace$Rgb$TransferParameters;",
  false,
)

///|
/// Returns the parameters used by the `#getEotf() electro-optical` and `#getOetf() opto-electronic` transfer functions.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getTransferParameters()>
pub fn ColorSpace_Rgb::transfer_parameters(
  self : ColorSpace_Rgb,
) -> ColorSpace_Rgb_TransferParameters? {
  let value = m_color_space_rgb__transfer_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorSpace_Rgb_TransferParameters::from_jobject(obj))
  }
}

///|
let m_color_space_rgb__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getTransform", b"()[F", false,
)

///|
/// Returns the transform of this color space as a new array.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getTransform()>
pub fn ColorSpace_Rgb::transform(
  self : ColorSpace_Rgb,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__transform.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
let m_color_space_rgb__white_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb", b"getWhitePoint", b"()[F", false,
)

///|
/// Returns the non-adapted CIE xyY white point of this color space as a new array of 2 floats.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb#getWhitePoint()>
pub fn ColorSpace_Rgb::white_point(
  self : ColorSpace_Rgb,
) -> @JniRuntime.JFloatArray {
  let value = m_color_space_rgb__white_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JFloatArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JFloatArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Rgb::cast(
  obj : T,
) -> ColorSpace_Rgb? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getName()>
pub fn ColorSpace_Rgb::name(self : ColorSpace_Rgb) -> String {
  self.as_color_space().name()
}

///|
/// Returns the ID of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getId()>
pub fn ColorSpace_Rgb::id(self : ColorSpace_Rgb) -> Int32 {
  self.as_color_space().id()
}

///|
/// Return the color model of this color space.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getModel()>
pub fn ColorSpace_Rgb::model(self : ColorSpace_Rgb) -> ColorSpace_Model {
  self.as_color_space().model()
}

///|
/// Returns the number of components that form a color value according to this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getComponentCount()>
pub fn ColorSpace_Rgb::component_count(self : ColorSpace_Rgb) -> Int32 {
  self.as_color_space().component_count()
}

///|
/// Converts a color value from this color space's model to tristimulus CIE XYZ values.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#toXyz(float,%20float,%20float)>
pub fn ColorSpace_Rgb::to_xyz_float_float_float(
  self : ColorSpace_Rgb,
  r : Float,
  g : Float,
  b : Float,
) -> @JniRuntime.JFloatArray {
  self.as_color_space().to_xyz_float_float_float(r, g, b)
}

///|
/// Converts tristimulus values from the CIE XYZ space to this color space's color model.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#fromXyz(float,%20float,%20float)>
pub fn ColorSpace_Rgb::from_xyz_float_float_float(
  self : ColorSpace_Rgb,
  x : Float,
  y : Float,
  z : Float,
) -> @JniRuntime.JFloatArray {
  self.as_color_space().from_xyz_float_float_float(x, y, z)
}

///|
/// Returns a string representation of the object.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#toString()>
pub fn ColorSpace_Rgb::to_string_(self : ColorSpace_Rgb) -> String {
  self.as_color_space().to_string_()
}

///|
/// Retrieve the `android.hardware.DataSpace DataSpace` value from a `ColorSpace` object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace#getDataSpace()>
pub fn ColorSpace_Rgb::data_space(
  self : ColorSpace_Rgb,
) -> Int32 raise @JniRuntime.JniError {
  self.as_color_space().data_space()
}
