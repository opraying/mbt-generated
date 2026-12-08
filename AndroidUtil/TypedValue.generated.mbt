///|
/// Container for a dynamically typed data value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue>
/// java: android.util.TypedValue
pub struct TypedValue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypedValue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypedValue with fn from_jobject(obj) {
  TypedValue(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypedValue with fn static_class_name() {
  Some(b"android/util/TypedValue")
}

///|
pub impl Eq for TypedValue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypedValue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypedValue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypedValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypedValue with Eq::{equal, not_equal}

///|
pub extend TypedValue with Hash::{hash_combine, hash}

///|
pub extend TypedValue with Show::{output, to_string}

///|
pub impl @debug.Debug for TypedValue with fn to_repr(self) {
  @debug.Repr::opaque_("TypedValue", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TypedValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypedValue {
  fn as_typed_value(Self) -> TypedValue
}

///|
pub impl IsTypedValue for TypedValue with fn as_typed_value(self) {
  self
}

///|
pub extend TypedValue with IsTypedValue::{as_typed_value}

///|
pub impl @JavaLang.IsObject for TypedValue with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TypedValue with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_MANTISSA_MASK>
pub const TypedValue_COMPLEX_MANTISSA_MASK : Int32 = 16777215

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_MANTISSA_SHIFT>
pub const TypedValue_COMPLEX_MANTISSA_SHIFT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_0p23>
pub const TypedValue_COMPLEX_RADIX_0p23 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_16p7>
pub const TypedValue_COMPLEX_RADIX_16p7 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_23p0>
pub const TypedValue_COMPLEX_RADIX_23p0 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_8p15>
pub const TypedValue_COMPLEX_RADIX_8p15 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_MASK>
pub const TypedValue_COMPLEX_RADIX_MASK : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_RADIX_SHIFT>
pub const TypedValue_COMPLEX_RADIX_SHIFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_DIP>
pub const TypedValue_COMPLEX_UNIT_DIP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_FRACTION>
pub const TypedValue_COMPLEX_UNIT_FRACTION : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_FRACTION_PARENT>
pub const TypedValue_COMPLEX_UNIT_FRACTION_PARENT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_IN>
pub const TypedValue_COMPLEX_UNIT_IN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_MASK>
pub const TypedValue_COMPLEX_UNIT_MASK : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_MM>
pub const TypedValue_COMPLEX_UNIT_MM : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_PT>
pub const TypedValue_COMPLEX_UNIT_PT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_PX>
pub const TypedValue_COMPLEX_UNIT_PX : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_SHIFT>
pub const TypedValue_COMPLEX_UNIT_SHIFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#COMPLEX_UNIT_SP>
pub const TypedValue_COMPLEX_UNIT_SP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#DATA_NULL_EMPTY>
pub const TypedValue_DATA_NULL_EMPTY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#DATA_NULL_UNDEFINED>
pub const TypedValue_DATA_NULL_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#DENSITY_DEFAULT>
pub const TypedValue_DENSITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#DENSITY_NONE>
pub const TypedValue_DENSITY_NONE : Int32 = 65535

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_ATTRIBUTE>
pub const TypedValue_TYPE_ATTRIBUTE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_DIMENSION>
pub const TypedValue_TYPE_DIMENSION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_FIRST_COLOR_INT>
pub const TypedValue_TYPE_FIRST_COLOR_INT : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_FIRST_INT>
pub const TypedValue_TYPE_FIRST_INT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_FLOAT>
pub const TypedValue_TYPE_FLOAT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_FRACTION>
pub const TypedValue_TYPE_FRACTION : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_BOOLEAN>
pub const TypedValue_TYPE_INT_BOOLEAN : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_COLOR_ARGB4>
pub const TypedValue_TYPE_INT_COLOR_ARGB4 : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_COLOR_ARGB8>
pub const TypedValue_TYPE_INT_COLOR_ARGB8 : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_COLOR_RGB4>
pub const TypedValue_TYPE_INT_COLOR_RGB4 : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_COLOR_RGB8>
pub const TypedValue_TYPE_INT_COLOR_RGB8 : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_DEC>
pub const TypedValue_TYPE_INT_DEC : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_INT_HEX>
pub const TypedValue_TYPE_INT_HEX : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_LAST_COLOR_INT>
pub const TypedValue_TYPE_LAST_COLOR_INT : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_LAST_INT>
pub const TypedValue_TYPE_LAST_INT : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_NULL>
pub const TypedValue_TYPE_NULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_REFERENCE>
pub const TypedValue_TYPE_REFERENCE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TYPE_STRING>
pub const TypedValue_TYPE_STRING : Int32 = 3

///|
let f_typed_value__asset_cookie : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"assetCookie", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#assetCookie>
pub fn TypedValue::get_asset_cookie(self : TypedValue) -> Int32 {
  f_typed_value__asset_cookie.get_i32(self.0)
}

///|
pub fn TypedValue::set_asset_cookie(self : TypedValue, value : Int32) -> Unit {
  f_typed_value__asset_cookie.set_i32(self.0, value)
}

///|
let f_typed_value__changing_configurations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"changingConfigurations", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#changingConfigurations>
pub fn TypedValue::get_changing_configurations(self : TypedValue) -> Int32 {
  f_typed_value__changing_configurations.get_i32(self.0)
}

///|
pub fn TypedValue::set_changing_configurations(
  self : TypedValue,
  value : Int32,
) -> Unit {
  f_typed_value__changing_configurations.set_i32(self.0, value)
}

///|
let f_typed_value__data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"data", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#data>
pub fn TypedValue::get_data(self : TypedValue) -> Int32 {
  f_typed_value__data.get_i32(self.0)
}

///|
pub fn TypedValue::set_data(self : TypedValue, value : Int32) -> Unit {
  f_typed_value__data.set_i32(self.0, value)
}

///|
let f_typed_value__density : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"density", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#density>
pub fn TypedValue::get_density(self : TypedValue) -> Int32 {
  f_typed_value__density.get_i32(self.0)
}

///|
pub fn TypedValue::set_density(self : TypedValue, value : Int32) -> Unit {
  f_typed_value__density.set_i32(self.0, value)
}

///|
let f_typed_value__resource_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"resourceId", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#resourceId>
pub fn TypedValue::get_resource_id(self : TypedValue) -> Int32 {
  f_typed_value__resource_id.get_i32(self.0)
}

///|
pub fn TypedValue::set_resource_id(self : TypedValue, value : Int32) -> Unit {
  f_typed_value__resource_id.set_i32(self.0, value)
}

///|
let f_typed_value__source_resource_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"sourceResourceId", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#sourceResourceId>
pub fn TypedValue::get_source_resource_id(
  self : TypedValue,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_typed_value__source_resource_id.get_i32(self.0)
}

///|
pub fn TypedValue::source_resource_id_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
pub fn TypedValue::set_source_resource_id(
  self : TypedValue,
  value : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_typed_value__source_resource_id.set_i32(self.0, value)
}

///|
let f_typed_value__string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"string", b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#string>
pub fn TypedValue::get_string(self : TypedValue) -> @JavaLang.CharSequence? {
  match f_typed_value__string.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn TypedValue::set_string(self : TypedValue, value : String) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_typed_value__string.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_typed_value__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/TypedValue", b"type", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#type>
pub fn TypedValue::get_type(self : TypedValue) -> Int32 {
  f_typed_value__type.get_i32(self.0)
}

///|
pub fn TypedValue::set_type(self : TypedValue, value : Int32) -> Unit {
  f_typed_value__type.set_i32(self.0, value)
}

///|
let m_typed_value__apply_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"applyDimension", b"(IFLandroid/util/DisplayMetrics;)F",
  true,
)

///|
/// Converts an unpacked complex data value holding a dimension to its final floating point pixel value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#applyDimension(int,%20float,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::apply_dimension(
  unit : Int32,
  value : Float,
  metrics : T,
) -> Float {
  let args = m_typed_value__apply_dimension.borrow_args(3)
  args.set_i32(0, unit)
  args.set_f32(1, value)
  let held2 = metrics.as_display_metrics().as_jobject()
  args.set_obj(2, held2)
  let value = m_typed_value__apply_dimension.invoke_static_f32(args)
  m_typed_value__apply_dimension.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_typed_value__coerce_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"coerceToString", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Regardless of the actual type of the value, try to convert it to a string value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#coerceToString()>
pub fn TypedValue::coerce_to_string(
  self : TypedValue,
) -> @JavaLang.CharSequence? {
  let value = m_typed_value__coerce_to_string.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_typed_value__coerce_to_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"coerceToString", b"(II)Ljava/lang/String;", true,
)

///|
/// Perform type conversion as per `#coerceToString()` on an explicitly supplied type and data.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#coerceToString(int,%20int)>
pub fn TypedValue::coerce_to_string_int_int(
  type_ : Int32,
  data : Int32,
) -> String? {
  let args = m_typed_value__coerce_to_string_int_int.borrow_args(2)
  args.set_i32(0, type_)
  args.set_i32(1, data)
  let value = m_typed_value__coerce_to_string_int_int.invoke_static_string(args)
  m_typed_value__coerce_to_string_int_int.release_args()
  value
}

///|
let m_typed_value__complex_to_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"complexToDimension", b"(ILandroid/util/DisplayMetrics;)F",
  true,
)

///|
/// Converts a complex data value holding a dimension to its final floating point value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#complexToDimension(int,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::complex_to_dimension(
  data : Int32,
  metrics : T,
) -> Float {
  let args = m_typed_value__complex_to_dimension.borrow_args(2)
  args.set_i32(0, data)
  let held1 = metrics.as_display_metrics().as_jobject()
  args.set_obj(1, held1)
  let value = m_typed_value__complex_to_dimension.invoke_static_f32(args)
  m_typed_value__complex_to_dimension.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_typed_value__complex_to_dimension_pixel_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"complexToDimensionPixelOffset", b"(ILandroid/util/DisplayMetrics;)I",
  true,
)

///|
/// Converts a complex data value holding a dimension to its final value as an integer pixel offset.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#complexToDimensionPixelOffset(int,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::complex_to_dimension_pixel_offset(
  data : Int32,
  metrics : T,
) -> Int32 {
  let args = m_typed_value__complex_to_dimension_pixel_offset.borrow_args(2)
  args.set_i32(0, data)
  let held1 = metrics.as_display_metrics().as_jobject()
  args.set_obj(1, held1)
  let value = m_typed_value__complex_to_dimension_pixel_offset.invoke_static_i32(
    args,
  )
  m_typed_value__complex_to_dimension_pixel_offset.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_typed_value__complex_to_dimension_pixel_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"complexToDimensionPixelSize", b"(ILandroid/util/DisplayMetrics;)I",
  true,
)

///|
/// Converts a complex data value holding a dimension to its final value as an integer pixel size.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#complexToDimensionPixelSize(int,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::complex_to_dimension_pixel_size(
  data : Int32,
  metrics : T,
) -> Int32 {
  let args = m_typed_value__complex_to_dimension_pixel_size.borrow_args(2)
  args.set_i32(0, data)
  let held1 = metrics.as_display_metrics().as_jobject()
  args.set_obj(1, held1)
  let value = m_typed_value__complex_to_dimension_pixel_size.invoke_static_i32(
    args,
  )
  m_typed_value__complex_to_dimension_pixel_size.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_typed_value__complex_to_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"complexToFloat", b"(I)F", true,
)

///|
/// Retrieve the base value from a complex data integer.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#complexToFloat(int)>
pub fn TypedValue::complex_to_float(complex : Int32) -> Float {
  let args = m_typed_value__complex_to_float.borrow_args(1)
  args.set_i32(0, complex)
  let value = m_typed_value__complex_to_float.invoke_static_f32(args)
  m_typed_value__complex_to_float.release_args()
  value
}

///|
let m_typed_value__complex_to_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"complexToFraction", b"(IFF)F", true,
)

///|
/// Converts a complex data value holding a fraction to its final floating point value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#complexToFraction(int,%20float,%20float)>
pub fn TypedValue::complex_to_fraction(
  data : Int32,
  base : Float,
  pbase : Float,
) -> Float {
  let args = m_typed_value__complex_to_fraction.borrow_args(3)
  args.set_i32(0, data)
  args.set_f32(1, base)
  args.set_f32(2, pbase)
  let value = m_typed_value__complex_to_fraction.invoke_static_f32(args)
  m_typed_value__complex_to_fraction.release_args()
  value
}

///|
let m_typed_value__complex_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"getComplexUnit", b"()I", false,
)

///|
/// Return the complex unit type for this value.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#getComplexUnit()>
pub fn TypedValue::complex_unit(self : TypedValue) -> Int32 {
  let value = m_typed_value__complex_unit.invoke_i32_0(self.0)
  value
}

///|
let m_typed_value__convert_dimension_to_pixels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"convertDimensionToPixels", b"(IFLandroid/util/DisplayMetrics;)F",
  true,
)

///|
/// Converts a dimension value to raw pixels, e.g.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#convertDimensionToPixels(int,%20float,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::convert_dimension_to_pixels(
  unit_to_convert_from : Int32,
  value : Float,
  metrics : T,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_typed_value__convert_dimension_to_pixels.borrow_args(3)
  args.set_i32(0, unit_to_convert_from)
  args.set_f32(1, value)
  let held2 = metrics.as_display_metrics().as_jobject()
  args.set_obj(2, held2)
  let value = m_typed_value__convert_dimension_to_pixels.invoke_static_f32(args)
  m_typed_value__convert_dimension_to_pixels.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn TypedValue::convert_dimension_to_pixels_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_typed_value__convert_pixels_to_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"convertPixelsToDimension", b"(IFLandroid/util/DisplayMetrics;)F",
  true,
)

///|
/// Converts a pixel value to the given dimension, e.g.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#convertPixelsToDimension(int,%20float,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::convert_pixels_to_dimension(
  unit_to_convert_to : Int32,
  pixel_value : Float,
  metrics : T,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_typed_value__convert_pixels_to_dimension.borrow_args(3)
  args.set_i32(0, unit_to_convert_to)
  args.set_f32(1, pixel_value)
  let held2 = metrics.as_display_metrics().as_jobject()
  args.set_obj(2, held2)
  let value = m_typed_value__convert_pixels_to_dimension.invoke_static_f32(args)
  m_typed_value__convert_pixels_to_dimension.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn TypedValue::convert_pixels_to_dimension_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_typed_value__derive_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"deriveDimension", b"(IFLandroid/util/DisplayMetrics;)F",
  true,
)

///|
/// Converts a pixel value to the given dimension, e.g.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#deriveDimension(int,%20float,%20android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::derive_dimension(
  unit_to_convert_to : Int32,
  pixel_value : Float,
  metrics : T,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_typed_value__derive_dimension.borrow_args(3)
  args.set_i32(0, unit_to_convert_to)
  args.set_f32(1, pixel_value)
  let held2 = metrics.as_display_metrics().as_jobject()
  args.set_obj(2, held2)
  let value = m_typed_value__derive_dimension.invoke_static_f32(args)
  m_typed_value__derive_dimension.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn TypedValue::derive_dimension_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_typed_value__float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"getFloat", b"()F", false,
)

///|
/// Return the data for this value as a float.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#getFloat()>
pub fn TypedValue::float(self : TypedValue) -> Float {
  let value = m_typed_value__float.invoke_f32_0(self.0)
  value
}

///|
let m_typed_value__get_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"getDimension", b"(Landroid/util/DisplayMetrics;)F",
  false,
)

///|
/// Return the data for this value as a dimension.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#getDimension(android.util.DisplayMetrics)>
pub fn[T : IsDisplayMetrics] TypedValue::get_dimension(
  self : TypedValue,
  metrics : T,
) -> Float {
  let args = m_typed_value__get_dimension.borrow_args(1)
  let held0 = metrics.as_display_metrics().as_jobject()
  args.set_obj(0, held0)
  let value = m_typed_value__get_dimension.invoke_f32(self.0, args)
  m_typed_value__get_dimension.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_typed_value__get_fraction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"getFraction", b"(FF)F", false,
)

///|
/// Return the data for this value as a fraction.
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#getFraction(float,%20float)>
pub fn TypedValue::get_fraction(
  self : TypedValue,
  base : Float,
  pbase : Float,
) -> Float {
  let args = m_typed_value__get_fraction.borrow_args(2)
  args.set_f32(0, base)
  args.set_f32(1, pbase)
  let value = m_typed_value__get_fraction.invoke_f32(self.0, args)
  m_typed_value__get_fraction.release_args()
  value
}

///|
let m_typed_value__is_color_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"isColorType", b"()Z", false,
)

///|
/// Determine if a value is a color.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#isColorType()>
pub fn TypedValue::is_color_type(
  self : TypedValue,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_typed_value__is_color_type.invoke_bool_0(self.0)
  value
}

///|
pub fn TypedValue::is_color_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_typed_value__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#TypedValue()>
pub fn TypedValue::new() -> TypedValue {
  let made = m_typed_value__new.invoke_new_0()
  match made {
    Some(obj) => TypedValue::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypedValue::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_typed_value__set_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"setTo", b"(Landroid/util/TypedValue;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#setTo(android.util.TypedValue)>
pub fn[T : IsTypedValue] TypedValue::set_to(
  self : TypedValue,
  other : T,
) -> Unit {
  m_typed_value__set_to.invoke_void_obj(
    self.0,
    other.as_typed_value().as_jobject(),
  )
}

///|
let m_typed_value__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TypedValue", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/TypedValue#toString()>
pub fn TypedValue::to_string_(self : TypedValue) -> String? {
  let value = m_typed_value__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypedValue::cast(obj : T) -> TypedValue? {
  @JniRuntime.cast(obj.as_jobject())
}
