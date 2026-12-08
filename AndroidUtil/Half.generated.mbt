///|
/// The `Half` class is a wrapper and a utility class to manipulate half-precision 16-bit IEEE 754 floating point data types (also called fp16 or binary16).
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Landroid/util/Half;>;
/// Docs: <https://developer.android.com/reference/android/util/Half>
/// java: android.util.Half
pub struct Half(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Half with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Half with fn from_jobject(obj) {
  Half(obj)
}

///|
pub impl @JniRuntime.JavaObject for Half with fn static_class_name() {
  Some(b"android/util/Half")
}

///|
pub impl Eq for Half with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Half with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Half with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Half with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Half with Eq::{equal, not_equal}

///|
pub extend Half with Hash::{hash_combine, hash}

///|
pub extend Half with Show::{output, to_string}

///|
pub impl @debug.Debug for Half with fn to_repr(self) {
  @debug.Repr::opaque_("Half", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Half with @debug.Debug::{to_repr}

///|
pub(open) trait IsHalf {
  fn as_half(Self) -> Half
}

///|
pub impl IsHalf for Half with fn as_half(self) {
  self
}

///|
pub extend Half with IsHalf::{as_half}

///|
pub impl @JavaIo.IsSerializable for Half with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Half with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Half with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Half with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsNumber for Half with fn as_number(self) {
  @JavaLang.Number::from_jobject(self.0)
}

///|
pub extend Half with @JavaLang.IsNumber::{as_number}

///|
pub impl @JavaLang.IsObject for Half with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Half with @JavaLang.IsObject::{as_object}

///|
let f_half__epsilon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"EPSILON", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#EPSILON>
pub fn Half::get_epsilon() -> Int16 {
  f_half__epsilon.get_static_i16()
}

///|
let f_half__lowest_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"LOWEST_VALUE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#LOWEST_VALUE>
pub fn Half::get_lowest_value() -> Int16 {
  f_half__lowest_value.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#MAX_EXPONENT>
pub const Half_MAX_EXPONENT : Int32 = 15

///|
let f_half__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"MAX_VALUE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#MAX_VALUE>
pub fn Half::get_max_value() -> Int16 {
  f_half__max_value.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#MIN_EXPONENT>
pub const Half_MIN_EXPONENT : Int32 = -14

///|
let f_half__min_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"MIN_NORMAL", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#MIN_NORMAL>
pub fn Half::get_min_normal() -> Int16 {
  f_half__min_normal.get_static_i16()
}

///|
let f_half__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"MIN_VALUE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#MIN_VALUE>
pub fn Half::get_min_value() -> Int16 {
  f_half__min_value.get_static_i16()
}

///|
let f_half__negative_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"NEGATIVE_INFINITY", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#NEGATIVE_INFINITY>
pub fn Half::get_negative_infinity() -> Int16 {
  f_half__negative_infinity.get_static_i16()
}

///|
let f_half__negative_zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"NEGATIVE_ZERO", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#NEGATIVE_ZERO>
pub fn Half::get_negative_zero() -> Int16 {
  f_half__negative_zero.get_static_i16()
}

///|
let f_half__na_n : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"NaN", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#NaN>
pub fn Half::get_na_n() -> Int16 {
  f_half__na_n.get_static_i16()
}

///|
let f_half__positive_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"POSITIVE_INFINITY", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#POSITIVE_INFINITY>
pub fn Half::get_positive_infinity() -> Int16 {
  f_half__positive_infinity.get_static_i16()
}

///|
let f_half__positive_zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Half", b"POSITIVE_ZERO", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#POSITIVE_ZERO>
pub fn Half::get_positive_zero() -> Int16 {
  f_half__positive_zero.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/android/util/Half#SIZE>
pub const Half_SIZE : Int32 = 16

///|
let m_half__abs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"abs", b"(S)S", true,
)

///|
/// Returns the absolute value of the specified half-precision float.
/// Docs: <https://developer.android.com/reference/android/util/Half#abs(short)>
pub fn Half::abs(h : Int16) -> Int16 {
  let args = m_half__abs.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__abs.invoke_static_i16(args)
  m_half__abs.release_args()
  value
}

///|
let m_half__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Half` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#byteValue()>
pub fn Half::byte_value(self : Half) -> Byte {
  let value = m_half__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_half__ceil : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"ceil", b"(S)S", true,
)

///|
/// Returns the smallest half-precision float value toward negative infinity greater than or equal to the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#ceil(short)>
pub fn Half::ceil(h : Int16) -> Int16 {
  let args = m_half__ceil.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__ceil.invoke_static_i16(args)
  m_half__ceil.release_args()
  value
}

///|
let m_half__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"compare", b"(SS)I", true,
)

///|
/// Compares the two specified half-precision float values.
/// Docs: <https://developer.android.com/reference/android/util/Half#compare(short,%20short)>
pub fn Half::compare(x : Int16, y : Int16) -> Int32 {
  let args = m_half__compare.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__compare.invoke_static_i32(args)
  m_half__compare.release_args()
  value
}

///|
let m_half__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"compareTo", b"(Landroid/util/Half;)I", false,
)

///|
/// Compares the two specified half-precision float values.
/// Docs: <https://developer.android.com/reference/android/util/Half#compareTo(android.util.Half)>
pub fn[T : IsHalf] Half::compare_to(self : Half, h : T) -> Int32 {
  let value = m_half__compare_to.invoke_i32_obj(
    self.0,
    h.as_half().as_jobject(),
  )
  value
}

///|
let m_half__copy_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"copySign", b"(SS)S", true,
)

///|
/// Returns the first parameter with the sign of the second parameter.
/// Docs: <https://developer.android.com/reference/android/util/Half#copySign(short,%20short)>
pub fn Half::copy_sign(magnitude : Int16, sign : Int16) -> Int16 {
  let args = m_half__copy_sign.borrow_args(2)
  args.set_i16(0, magnitude)
  args.set_i16(1, sign)
  let value = m_half__copy_sign.invoke_static_i16(args)
  m_half__copy_sign.release_args()
  value
}

///|
let m_half__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Half` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#doubleValue()>
pub fn Half::double_value(self : Half) -> Double {
  let value = m_half__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_half__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object against the specified object.
/// Docs: <https://developer.android.com/reference/android/util/Half#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Half::equals(self : Half, o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_half__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_half__equals_short_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"equals", b"(SS)Z", true,
)

///|
/// Returns true if the two half-precision float values are equal.
/// Docs: <https://developer.android.com/reference/android/util/Half#equals(short,%20short)>
pub fn Half::equals_short_short(x : Int16, y : Int16) -> Bool {
  let args = m_half__equals_short_short.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__equals_short_short.invoke_static_bool(args)
  m_half__equals_short_short.release_args()
  value
}

///|
let m_half__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Half` as a `float` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#floatValue()>
pub fn Half::float_value(self : Half) -> Float {
  let value = m_half__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_half__floor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"floor", b"(S)S", true,
)

///|
/// Returns the largest half-precision float value toward positive infinity less than or equal to the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#floor(short)>
pub fn Half::floor(h : Int16) -> Int16 {
  let args = m_half__floor.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__floor.invoke_static_i16(args)
  m_half__floor.release_args()
  value
}

///|
let m_half__get_exponent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"getExponent", b"(S)I", true,
)

///|
/// Returns the unbiased exponent used in the representation of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#getExponent(short)>
pub fn Half::get_exponent(h : Int16) -> Int32 {
  let args = m_half__get_exponent.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__get_exponent.invoke_static_i32(args)
  m_half__get_exponent.release_args()
  value
}

///|
let m_half__get_sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"getSign", b"(S)I", true,
)

///|
/// Returns the sign of the specified half-precision float.
/// Docs: <https://developer.android.com/reference/android/util/Half#getSign(short)>
pub fn Half::get_sign(h : Int16) -> Int32 {
  let args = m_half__get_sign.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__get_sign.invoke_static_i32(args)
  m_half__get_sign.release_args()
  value
}

///|
let m_half__get_significand : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"getSignificand", b"(S)I", true,
)

///|
/// Returns the significand, or mantissa, used in the representation of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#getSignificand(short)>
pub fn Half::get_significand(h : Int16) -> Int32 {
  let args = m_half__get_significand.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__get_significand.invoke_static_i32(args)
  m_half__get_significand.release_args()
  value
}

///|
let m_half__greater : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"greater", b"(SS)Z", true,
)

///|
/// Returns true if the first half-precision float value is greater (larger toward positive infinity) than the second half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#greater(short,%20short)>
pub fn Half::greater(x : Int16, y : Int16) -> Bool {
  let args = m_half__greater.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__greater.invoke_static_bool(args)
  m_half__greater.release_args()
  value
}

///|
let m_half__greater_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"greaterEquals", b"(SS)Z", true,
)

///|
/// Returns true if the first half-precision float value is greater (larger toward positive infinity) than or equal to the second half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#greaterEquals(short,%20short)>
pub fn Half::greater_equals(x : Int16, y : Int16) -> Bool {
  let args = m_half__greater_equals.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__greater_equals.invoke_static_bool(args)
  m_half__greater_equals.release_args()
  value
}

///|
let m_half__half_to_int_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"halfToIntBits", b"(S)I", true,
)

///|
/// Returns a representation of the specified half-precision float value according to the bit layout described in `Half`.
/// Docs: <https://developer.android.com/reference/android/util/Half#halfToIntBits(short)>
pub fn Half::half_to_int_bits(h : Int16) -> Int32 {
  let args = m_half__half_to_int_bits.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__half_to_int_bits.invoke_static_i32(args)
  m_half__half_to_int_bits.release_args()
  value
}

///|
let m_half__half_to_raw_int_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"halfToRawIntBits", b"(S)I", true,
)

///|
/// Returns a representation of the specified half-precision float value according to the bit layout described in `Half`.
/// Docs: <https://developer.android.com/reference/android/util/Half#halfToRawIntBits(short)>
pub fn Half::half_to_raw_int_bits(h : Int16) -> Int32 {
  let args = m_half__half_to_raw_int_bits.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__half_to_raw_int_bits.invoke_static_i32(args)
  m_half__half_to_raw_int_bits.release_args()
  value
}

///|
let m_half__half_to_short_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"halfToShortBits", b"(S)S", true,
)

///|
/// Returns a representation of the specified half-precision float value according to the bit layout described in `Half`.
/// Docs: <https://developer.android.com/reference/android/util/Half#halfToShortBits(short)>
pub fn Half::half_to_short_bits(h : Int16) -> Int16 {
  let args = m_half__half_to_short_bits.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__half_to_short_bits.invoke_static_i16(args)
  m_half__half_to_short_bits.release_args()
  value
}

///|
let m_half__half_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"halfValue", b"()S", false,
)

///|
/// Returns the half-precision value of this `Half` as a `short` containing the bit representation described in `Half`.
/// Docs: <https://developer.android.com/reference/android/util/Half#halfValue()>
pub fn Half::half_value(self : Half) -> Int16 {
  let value = m_half__half_value.invoke_i16_0(self.0)
  value
}

///|
let m_half__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Half` object.
/// Docs: <https://developer.android.com/reference/android/util/Half#hashCode()>
pub fn Half::hash_code(self : Half) -> Int32 {
  let value = m_half__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_half__hash_code_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"hashCode", b"(S)I", true,
)

///|
/// Returns a hash code for a half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#hashCode(short)>
pub fn Half::hash_code_short(h : Int16) -> Int32 {
  let args = m_half__hash_code_short.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__hash_code_short.invoke_static_i32(args)
  m_half__hash_code_short.release_args()
  value
}

///|
let m_half__int_bits_to_half : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"intBitsToHalf", b"(I)S", true,
)

///|
/// Returns the half-precision float value corresponding to a given bit representation.
/// Docs: <https://developer.android.com/reference/android/util/Half#intBitsToHalf(int)>
pub fn Half::int_bits_to_half(bits : Int32) -> Int16 {
  let args = m_half__int_bits_to_half.borrow_args(1)
  args.set_i32(0, bits)
  let value = m_half__int_bits_to_half.invoke_static_i16(args)
  m_half__int_bits_to_half.release_args()
  value
}

///|
let m_half__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Half` as a `int` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#intValue()>
pub fn Half::int_value(self : Half) -> Int32 {
  let value = m_half__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_half__is_infinite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"isInfinite", b"(S)Z", true,
)

///|
/// Returns true if the specified half-precision float value represents infinity, false otherwise.
/// Docs: <https://developer.android.com/reference/android/util/Half#isInfinite(short)>
pub fn Half::is_infinite(h : Int16) -> Bool {
  let args = m_half__is_infinite.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__is_infinite.invoke_static_bool(args)
  m_half__is_infinite.release_args()
  value
}

///|
let m_half__is_na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"isNaN", b"()Z", false,
)

///|
/// Returns true if this `Half` value represents a Not-a-Number, false otherwise.
/// Docs: <https://developer.android.com/reference/android/util/Half#isNaN()>
pub fn Half::is_na_n(self : Half) -> Bool {
  let value = m_half__is_na_n.invoke_bool_0(self.0)
  value
}

///|
let m_half__is_na_n_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"isNaN", b"(S)Z", true,
)

///|
/// Returns true if the specified half-precision float value represents a Not-a-Number, false otherwise.
/// Docs: <https://developer.android.com/reference/android/util/Half#isNaN(short)>
pub fn Half::is_na_n_short(h : Int16) -> Bool {
  let args = m_half__is_na_n_short.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__is_na_n_short.invoke_static_bool(args)
  m_half__is_na_n_short.release_args()
  value
}

///|
let m_half__is_normalized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"isNormalized", b"(S)Z", true,
)

///|
/// Returns true if the specified half-precision float value is normalized (does not have a subnormal representation).
/// Docs: <https://developer.android.com/reference/android/util/Half#isNormalized(short)>
pub fn Half::is_normalized(h : Int16) -> Bool {
  let args = m_half__is_normalized.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__is_normalized.invoke_static_bool(args)
  m_half__is_normalized.release_args()
  value
}

///|
let m_half__less : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"less", b"(SS)Z", true,
)

///|
/// Returns true if the first half-precision float value is less (smaller toward negative infinity) than the second half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#less(short,%20short)>
pub fn Half::less(x : Int16, y : Int16) -> Bool {
  let args = m_half__less.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__less.invoke_static_bool(args)
  m_half__less.release_args()
  value
}

///|
let m_half__less_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"lessEquals", b"(SS)Z", true,
)

///|
/// Returns true if the first half-precision float value is less (smaller toward negative infinity) than or equal to the second half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#lessEquals(short,%20short)>
pub fn Half::less_equals(x : Int16, y : Int16) -> Bool {
  let args = m_half__less_equals.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__less_equals.invoke_static_bool(args)
  m_half__less_equals.release_args()
  value
}

///|
let m_half__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Half` as a `long` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#longValue()>
pub fn Half::long_value(self : Half) -> Int64 {
  let value = m_half__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_half__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"max", b"(SS)S", true,
)

///|
/// Returns the larger of two half-precision float values (the value closest to positive infinity).
/// Docs: <https://developer.android.com/reference/android/util/Half#max(short,%20short)>
pub fn Half::max(x : Int16, y : Int16) -> Int16 {
  let args = m_half__max.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__max.invoke_static_i16(args)
  m_half__max.release_args()
  value
}

///|
let m_half__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"min", b"(SS)S", true,
)

///|
/// Returns the smaller of two half-precision float values (the value closest to negative infinity).
/// Docs: <https://developer.android.com/reference/android/util/Half#min(short,%20short)>
pub fn Half::min(x : Int16, y : Int16) -> Int16 {
  let args = m_half__min.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_half__min.invoke_static_i16(args)
  m_half__min.release_args()
  value
}

///|
let m_half__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Half` object that represents the half-precision float value represented by the string.
/// Docs: <https://developer.android.com/reference/android/util/Half#Half(java.lang.String)>
pub fn Half::new(value : String) -> Half {
  let args = m_half__new.borrow_args(1)
  args.set_string(0, value)
  let made = m_half__new.invoke_new(args)
  args.drop_locals()
  m_half__new.release_args()
  match made {
    Some(obj) => Half::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_half__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"<init>", b"(D)V", false,
)

///|
/// Constructs a newly allocated `Half` object that represents the argument converted to a half-precision float.
/// Docs: <https://developer.android.com/reference/android/util/Half#Half(double)>
pub fn Half::new_double(value : Double) -> Half {
  let args = m_half__new_double.borrow_args(1)
  args.set_f64(0, value)
  let made = m_half__new_double.invoke_new(args)
  m_half__new_double.release_args()
  match made {
    Some(obj) => Half::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_half__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"<init>", b"(F)V", false,
)

///|
/// Constructs a newly allocated `Half` object that represents the argument converted to a half-precision float.
/// Docs: <https://developer.android.com/reference/android/util/Half#Half(float)>
pub fn Half::new_float(value : Float) -> Half {
  let args = m_half__new_float.borrow_args(1)
  args.set_f32(0, value)
  let made = m_half__new_float.invoke_new(args)
  m_half__new_float.release_args()
  match made {
    Some(obj) => Half::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_half__new_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"<init>", b"(S)V", false,
)

///|
/// Constructs a newly allocated `Half` object that represents the half-precision float type argument.
/// Docs: <https://developer.android.com/reference/android/util/Half#Half(short)>
pub fn Half::new_short(value : Int16) -> Half {
  let args = m_half__new_short.borrow_args(1)
  args.set_i16(0, value)
  let made = m_half__new_short.invoke_new(args)
  m_half__new_short.release_args()
  match made {
    Some(obj) => Half::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_half__parse_half : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"parseHalf", b"(Ljava/lang/String;)S", true,
)

///|
/// Returns the half-precision float value represented by the specified string.
/// Docs: <https://developer.android.com/reference/android/util/Half#parseHalf(java.lang.String)>
pub fn Half::parse_half(s : String) -> Int16 {
  let args = m_half__parse_half.borrow_args(1)
  args.set_string(0, s)
  let value = m_half__parse_half.invoke_static_i16(args)
  args.drop_locals()
  m_half__parse_half.release_args()
  value
}

///|
let m_half__round : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"round", b"(S)S", true,
)

///|
/// Returns the closest integral half-precision float value to the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#round(short)>
pub fn Half::round(h : Int16) -> Int16 {
  let args = m_half__round.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__round.invoke_static_i16(args)
  m_half__round.release_args()
  value
}

///|
let m_half__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Half` as a `short` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/android/util/Half#shortValue()>
pub fn Half::short_value(self : Half) -> Int16 {
  let value = m_half__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_half__to_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"toFloat", b"(S)F", true,
)

///|
/// Converts the specified half-precision float value into a single-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#toFloat(short)>
pub fn Half::to_float(h : Int16) -> Float {
  let args = m_half__to_float.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__to_float.invoke_static_f32(args)
  m_half__to_float.release_args()
  value
}

///|
let m_half__to_half : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"toHalf", b"(F)S", true,
)

///|
/// Converts the specified single-precision float value into a half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#toHalf(float)>
pub fn Half::to_half(f : Float) -> Int16 {
  let args = m_half__to_half.borrow_args(1)
  args.set_f32(0, f)
  let value = m_half__to_half.invoke_static_i16(args)
  m_half__to_half.release_args()
  value
}

///|
let m_half__to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"toHexString", b"(S)Ljava/lang/String;", true,
)

///|
/// Returns a hexadecimal string representation of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#toHexString(short)>
pub fn Half::to_hex_string(h : Int16) -> String {
  let args = m_half__to_hex_string.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__to_hex_string.invoke_static_string(args)
  m_half__to_hex_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_half__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#toString()>
pub fn Half::to_string_(self : Half) -> String {
  let value = m_half__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_half__to_string_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"toString", b"(S)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#toString(short)>
pub fn Half::to_string_short(h : Int16) -> String {
  let args = m_half__to_string_short.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__to_string_short.invoke_static_string(args)
  m_half__to_string_short.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_half__trunc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"trunc", b"(S)S", true,
)

///|
/// Returns the truncated half-precision float value of the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#trunc(short)>
pub fn Half::trunc(h : Int16) -> Int16 {
  let args = m_half__trunc.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__trunc.invoke_static_i16(args)
  m_half__trunc.release_args()
  value
}

///|
let m_half__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"valueOf", b"(Ljava/lang/String;)Landroid/util/Half;", true,
)

///|
/// Returns a `Half` instance representing the specified string value.
/// Docs: <https://developer.android.com/reference/android/util/Half#valueOf(java.lang.String)>
pub fn Half::value_of(name : String) -> Half {
  let args = m_half__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_half__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_half__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Half::from_jobject(obj)
  }
}

///|
let m_half__value_of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"valueOf", b"(F)Landroid/util/Half;", true,
)

///|
/// Returns a `Half` instance representing the specified float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#valueOf(float)>
pub fn Half::value_of_float(f : Float) -> Half {
  let args = m_half__value_of_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_half__value_of_float.invoke_static_obj(args)
  m_half__value_of_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Half::from_jobject(obj)
  }
}

///|
let m_half__value_of_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Half", b"valueOf", b"(S)Landroid/util/Half;", true,
)

///|
/// Returns a `Half` instance representing the specified half-precision float value.
/// Docs: <https://developer.android.com/reference/android/util/Half#valueOf(short)>
pub fn Half::value_of_short(h : Int16) -> Half {
  let args = m_half__value_of_short.borrow_args(1)
  args.set_i16(0, h)
  let value = m_half__value_of_short.invoke_static_obj(args)
  m_half__value_of_short.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Half::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Half::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Half::cast(obj : T) -> Half? {
  @JniRuntime.cast(obj.as_jobject())
}
