///|
/// Defines the parameters for the ICC parametric curve type 4, as defined in ICC.1:2004-10, section 10.15.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters>
/// java: android.graphics.ColorSpace$Rgb$TransferParameters
pub struct ColorSpace_Rgb_TransferParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb_TransferParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb_TransferParameters with fn from_jobject(
  obj,
) {
  ColorSpace_Rgb_TransferParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for ColorSpace_Rgb_TransferParameters with fn static_class_name() {
  Some(b"android/graphics/ColorSpace$Rgb$TransferParameters")
}

///|
pub impl Eq for ColorSpace_Rgb_TransferParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ColorSpace_Rgb_TransferParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ColorSpace_Rgb_TransferParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ColorSpace_Rgb_TransferParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ColorSpace_Rgb_TransferParameters with Eq::{equal, not_equal}

///|
pub extend ColorSpace_Rgb_TransferParameters with Hash::{hash_combine, hash}

///|
pub extend ColorSpace_Rgb_TransferParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for ColorSpace_Rgb_TransferParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ColorSpace_Rgb_TransferParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ColorSpace_Rgb_TransferParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsColorSpace_Rgb_TransferParameters {
  fn as_color_space_rgb_transfer_parameters(Self) -> ColorSpace_Rgb_TransferParameters
}

///|
pub impl IsColorSpace_Rgb_TransferParameters for ColorSpace_Rgb_TransferParameters with fn as_color_space_rgb_transfer_parameters(
  self,
) {
  self
}

///|
pub extend ColorSpace_Rgb_TransferParameters with IsColorSpace_Rgb_TransferParameters::{
  as_color_space_rgb_transfer_parameters,
}

///|
pub impl @JavaLang.IsObject for ColorSpace_Rgb_TransferParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ColorSpace_Rgb_TransferParameters with @JavaLang.IsObject::{
  as_object,
}

///|
let f_color_space_rgb_transfer_parameters__a : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"a", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#a>
pub fn ColorSpace_Rgb_TransferParameters::get_a(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__a.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__b : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"b", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#b>
pub fn ColorSpace_Rgb_TransferParameters::get_b(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__b.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__c : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"c", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#c>
pub fn ColorSpace_Rgb_TransferParameters::get_c(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__c.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__d : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"d", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#d>
pub fn ColorSpace_Rgb_TransferParameters::get_d(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__d.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__e : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"e", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#e>
pub fn ColorSpace_Rgb_TransferParameters::get_e(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__e.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__f : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"f", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#f>
pub fn ColorSpace_Rgb_TransferParameters::get_f(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__f.get_f64(self.0)
}

///|
let f_color_space_rgb_transfer_parameters__g : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"g", b"D", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#g>
pub fn ColorSpace_Rgb_TransferParameters::get_g(
  self : ColorSpace_Rgb_TransferParameters,
) -> Double {
  f_color_space_rgb_transfer_parameters__g.get_f64(self.0)
}

///|
let m_color_space_rgb_transfer_parameters__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ColorSpace_Rgb_TransferParameters::equals(
  self : ColorSpace_Rgb_TransferParameters,
  o : T,
) -> Bool {
  let value = m_color_space_rgb_transfer_parameters__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_color_space_rgb_transfer_parameters__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#hashCode()>
pub fn ColorSpace_Rgb_TransferParameters::hash_code(
  self : ColorSpace_Rgb_TransferParameters,
) -> Int32 {
  let value = m_color_space_rgb_transfer_parameters__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_color_space_rgb_transfer_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"<init>", b"(DDDDD)V",
  false,
)

///|
/// Defines the parameters for the ICC parametric curve type 3, as defined in ICC.1:2004-10, section 10.15.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#TransferParameters(double,%20double,%20double,%20double,%20double)>
pub fn ColorSpace_Rgb_TransferParameters::new(
  a : Double,
  b : Double,
  c : Double,
  d : Double,
  g : Double,
) -> ColorSpace_Rgb_TransferParameters {
  let args = m_color_space_rgb_transfer_parameters__new.borrow_args(5)
  args.set_f64(0, a)
  args.set_f64(1, b)
  args.set_f64(2, c)
  args.set_f64(3, d)
  args.set_f64(4, g)
  let made = m_color_space_rgb_transfer_parameters__new.invoke_new(args)
  m_color_space_rgb_transfer_parameters__new.release_args()
  match made {
    Some(obj) => ColorSpace_Rgb_TransferParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb_TransferParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_color_space_rgb_transfer_parameters__new_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/ColorSpace$Rgb$TransferParameters", b"<init>", b"(DDDDDDD)V",
  false,
)

///|
/// Defines the parameters for the ICC parametric curve type 4, as defined in ICC.1:2004-10, section 10.15.
/// Docs: <https://developer.android.com/reference/android/graphics/ColorSpace.Rgb.TransferParameters#TransferParameters(double,%20double,%20double,%20double,%20double,%20double,%20double)>
pub fn ColorSpace_Rgb_TransferParameters::new_double_double(
  a : Double,
  b : Double,
  c : Double,
  d : Double,
  e : Double,
  f : Double,
  g : Double,
) -> ColorSpace_Rgb_TransferParameters {
  let args = m_color_space_rgb_transfer_parameters__new_double_double.borrow_args(
    7,
  )
  args.set_f64(0, a)
  args.set_f64(1, b)
  args.set_f64(2, c)
  args.set_f64(3, d)
  args.set_f64(4, e)
  args.set_f64(5, f)
  args.set_f64(6, g)
  let made = m_color_space_rgb_transfer_parameters__new_double_double.invoke_new(
    args,
  )
  m_color_space_rgb_transfer_parameters__new_double_double.release_args()
  match made {
    Some(obj) => ColorSpace_Rgb_TransferParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ColorSpace_Rgb_TransferParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ColorSpace_Rgb_TransferParameters::cast(
  obj : T,
) -> ColorSpace_Rgb_TransferParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
