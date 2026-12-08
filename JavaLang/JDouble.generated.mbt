///|
/// The `Double` class wraps a value of the primitive type `double` in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/java/lang/Double>
/// java: java.lang.Double
pub struct JDouble(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JDouble with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JDouble with fn from_jobject(obj) {
  JDouble(obj)
}

///|
pub impl @JniRuntime.JavaObject for JDouble with fn static_class_name() {
  Some(b"java/lang/Double")
}

///|
pub impl Eq for JDouble with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JDouble with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JDouble with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JDouble with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JDouble with Eq::{equal, not_equal}

///|
pub extend JDouble with Hash::{hash_combine, hash}

///|
pub extend JDouble with Show::{output, to_string}

///|
pub impl @debug.Debug for JDouble with fn to_repr(self) {
  @debug.Repr::opaque_("JDouble", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JDouble with @debug.Debug::{to_repr}

///|
pub(open) trait IsJDouble {
  fn as_j_double(Self) -> JDouble
}

///|
pub impl IsJDouble for JDouble with fn as_j_double(self) {
  self
}

///|
pub extend JDouble with IsJDouble::{as_j_double}

///|
pub fn JDouble::as_serializable(self : JDouble) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for JDouble with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend JDouble with IsComparable::{as_comparable}

///|
pub impl IsNumber for JDouble with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend JDouble with IsNumber::{as_number}

///|
pub impl IsObject for JDouble with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend JDouble with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#BYTES>
pub const JDouble_BYTES : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#MAX_EXPONENT>
pub const JDouble_MAX_EXPONENT : Int32 = 1023

///|
let f_j_double__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"MAX_VALUE", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#MAX_VALUE>
pub fn JDouble::get_max_value() -> Double {
  f_j_double__max_value.get_static_f64()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#MIN_EXPONENT>
pub const JDouble_MIN_EXPONENT : Int32 = -1022

///|
let f_j_double__min_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"MIN_NORMAL", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#MIN_NORMAL>
pub fn JDouble::get_min_normal() -> Double {
  f_j_double__min_normal.get_static_f64()
}

///|
let f_j_double__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"MIN_VALUE", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#MIN_VALUE>
pub fn JDouble::get_min_value() -> Double {
  f_j_double__min_value.get_static_f64()
}

///|
let f_j_double__negative_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"NEGATIVE_INFINITY", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#NEGATIVE_INFINITY>
pub fn JDouble::get_negative_infinity() -> Double {
  f_j_double__negative_infinity.get_static_f64()
}

///|
let f_j_double__na_n : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"NaN", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#NaN>
pub fn JDouble::get_na_n() -> Double {
  f_j_double__na_n.get_static_f64()
}

///|
let f_j_double__positive_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"POSITIVE_INFINITY", b"D", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#POSITIVE_INFINITY>
pub fn JDouble::get_positive_infinity() -> Double {
  f_j_double__positive_infinity.get_static_f64()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#PRECISION>
pub const JDouble_PRECISION : Int32 = 53

///|
/// Docs: <https://developer.android.com/reference/java/lang/Double#SIZE>
pub const JDouble_SIZE : Int32 = 64

///|
let f_j_double__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Double", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Double;>;
/// Docs: <https://developer.android.com/reference/java/lang/Double#TYPE>
pub fn JDouble::get_type() -> Class[@JniRuntime.JObject]? {
  match f_j_double__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_j_double__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Double` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Double#byteValue()>
pub fn JDouble::byte_value(self : JDouble) -> Byte {
  let value = m_j_double__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_j_double__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"compare", b"(DD)I", true,
)

///|
/// Compares the two specified `double` values.
/// Docs: <https://developer.android.com/reference/java/lang/Double#compare(double,%20double)>
pub fn JDouble::compare(d1 : Double, d2 : Double) -> Int32 {
  let args = m_j_double__compare.borrow_args(2)
  args.set_f64(0, d1)
  args.set_f64(1, d2)
  let value = m_j_double__compare.invoke_static_i32(args)
  m_j_double__compare.release_args()
  value
}

///|
let m_j_double__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"compareTo", b"(Ljava/lang/Double;)I", false,
)

///|
/// Compares two `Double` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Double#compareTo(java.lang.Double)>
pub fn[T : IsJDouble] JDouble::compare_to(
  self : JDouble,
  another_double : T,
) -> Int32 {
  let value = m_j_double__compare_to.invoke_i32_obj(
    self.0,
    another_double.as_j_double().as_jobject(),
  )
  value
}

///|
let m_j_double__double_to_long_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"doubleToLongBits", b"(D)J", true,
)

///|
/// Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "double format" bit layout.
/// Docs: <https://developer.android.com/reference/java/lang/Double#doubleToLongBits(double)>
pub fn JDouble::double_to_long_bits(value : Double) -> Int64 {
  let args = m_j_double__double_to_long_bits.borrow_args(1)
  args.set_f64(0, value)
  let value = m_j_double__double_to_long_bits.invoke_static_i64(args)
  m_j_double__double_to_long_bits.release_args()
  value
}

///|
let m_j_double__double_to_raw_long_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"doubleToRawLongBits", b"(D)J", true,
)

///|
/// Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "double format" bit layout, preserving Not-a-Number (NaN) values.
/// Docs: <https://developer.android.com/reference/java/lang/Double#doubleToRawLongBits(double)>
pub fn JDouble::double_to_raw_long_bits(value : Double) -> Int64 {
  let args = m_j_double__double_to_raw_long_bits.borrow_args(1)
  args.set_f64(0, value)
  let value = m_j_double__double_to_raw_long_bits.invoke_static_i64(args)
  m_j_double__double_to_raw_long_bits.release_args()
  value
}

///|
let m_j_double__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"doubleValue", b"()D", false,
)

///|
/// Returns the `double` value of this `Double` object.
/// Docs: <https://developer.android.com/reference/java/lang/Double#doubleValue()>
pub fn JDouble::double_value(self : JDouble) -> Double {
  let value = m_j_double__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_j_double__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object against the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Double#equals(java.lang.Object)>
pub fn[T : IsObject] JDouble::equals(self : JDouble, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_j_double__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_j_double__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Double` as a `float` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Double#floatValue()>
pub fn JDouble::float_value(self : JDouble) -> Float {
  let value = m_j_double__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_j_double__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Double` object.
/// Docs: <https://developer.android.com/reference/java/lang/Double#hashCode()>
pub fn JDouble::hash_code(self : JDouble) -> Int32 {
  let value = m_j_double__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_j_double__hash_code_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"hashCode", b"(D)I", true,
)

///|
/// Returns a hash code for a `double` value; compatible with `Double.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Double#hashCode(double)>
pub fn JDouble::hash_code_double(value : Double) -> Int32 {
  let args = m_j_double__hash_code_double.borrow_args(1)
  args.set_f64(0, value)
  let value = m_j_double__hash_code_double.invoke_static_i32(args)
  m_j_double__hash_code_double.release_args()
  value
}

///|
let m_j_double__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Double` as an `int` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Double#intValue()>
pub fn JDouble::int_value(self : JDouble) -> Int32 {
  let value = m_j_double__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_j_double__is_finite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"isFinite", b"(D)Z", true,
)

///|
/// Returns `true` if the argument is a finite floating-point value; returns `false` otherwise (for NaN and infinity arguments).
/// Docs: <https://developer.android.com/reference/java/lang/Double#isFinite(double)>
pub fn JDouble::is_finite(d : Double) -> Bool {
  let args = m_j_double__is_finite.borrow_args(1)
  args.set_f64(0, d)
  let value = m_j_double__is_finite.invoke_static_bool(args)
  m_j_double__is_finite.release_args()
  value
}

///|
let m_j_double__is_infinite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"isInfinite", b"()Z", false,
)

///|
/// Returns `true` if this `Double` value is infinitely large in magnitude, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Double#isInfinite()>
pub fn JDouble::is_infinite(self : JDouble) -> Bool {
  let value = m_j_double__is_infinite.invoke_bool_0(self.0)
  value
}

///|
let m_j_double__is_infinite_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"isInfinite", b"(D)Z", true,
)

///|
/// Returns `true` if the specified number is infinitely large in magnitude, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Double#isInfinite(double)>
pub fn JDouble::is_infinite_double(v : Double) -> Bool {
  let args = m_j_double__is_infinite_double.borrow_args(1)
  args.set_f64(0, v)
  let value = m_j_double__is_infinite_double.invoke_static_bool(args)
  m_j_double__is_infinite_double.release_args()
  value
}

///|
let m_j_double__is_na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"isNaN", b"()Z", false,
)

///|
/// Returns `true` if this `Double` value is a Not-a-Number (NaN), `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Double#isNaN()>
pub fn JDouble::is_na_n(self : JDouble) -> Bool {
  let value = m_j_double__is_na_n.invoke_bool_0(self.0)
  value
}

///|
let m_j_double__is_na_n_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"isNaN", b"(D)Z", true,
)

///|
/// Returns `true` if the specified number is a Not-a-Number (NaN) value, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Double#isNaN(double)>
pub fn JDouble::is_na_n_double(v : Double) -> Bool {
  let args = m_j_double__is_na_n_double.borrow_args(1)
  args.set_f64(0, v)
  let value = m_j_double__is_na_n_double.invoke_static_bool(args)
  m_j_double__is_na_n_double.release_args()
  value
}

///|
let m_j_double__long_bits_to_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"longBitsToDouble", b"(J)D", true,
)

///|
/// Returns the `double` value corresponding to a given bit representation.
/// Docs: <https://developer.android.com/reference/java/lang/Double#longBitsToDouble(long)>
pub fn JDouble::long_bits_to_double(bits : Int64) -> Double {
  let args = m_j_double__long_bits_to_double.borrow_args(1)
  args.set_i64(0, bits)
  let value = m_j_double__long_bits_to_double.invoke_static_f64(args)
  m_j_double__long_bits_to_double.release_args()
  value
}

///|
let m_j_double__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Double` as a `long` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Double#longValue()>
pub fn JDouble::long_value(self : JDouble) -> Int64 {
  let value = m_j_double__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_j_double__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"max", b"(DD)D", true,
)

///|
/// Returns the greater of two `double` values as if by calling `Math#max(double, double) Math.max`.
/// Docs: <https://developer.android.com/reference/java/lang/Double#max(double,%20double)>
pub fn JDouble::max(a : Double, b : Double) -> Double {
  let args = m_j_double__max.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_j_double__max.invoke_static_f64(args)
  m_j_double__max.release_args()
  value
}

///|
let m_j_double__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"min", b"(DD)D", true,
)

///|
/// Returns the smaller of two `double` values as if by calling `Math#min(double, double) Math.min`.
/// Docs: <https://developer.android.com/reference/java/lang/Double#min(double,%20double)>
pub fn JDouble::min(a : Double, b : Double) -> Double {
  let args = m_j_double__min.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_j_double__min.invoke_static_f64(args)
  m_j_double__min.release_args()
  value
}

///|
let m_j_double__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Double` object that represents the floating-point value of type `double` represented by the string.
/// Docs: <https://developer.android.com/reference/java/lang/Double#Double(java.lang.String)>
pub fn JDouble::new(s : String) -> JDouble {
  let args = m_j_double__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_j_double__new.invoke_new(args)
  args.drop_locals()
  m_j_double__new.release_args()
  match made {
    Some(obj) => JDouble::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JDouble::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_double__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"<init>", b"(D)V", false,
)

///|
/// Constructs a newly allocated `Double` object that represents the primitive `double` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Double#Double(double)>
pub fn JDouble::new_double(value : Double) -> JDouble {
  let args = m_j_double__new_double.borrow_args(1)
  args.set_f64(0, value)
  let made = m_j_double__new_double.invoke_new(args)
  m_j_double__new_double.release_args()
  match made {
    Some(obj) => JDouble::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JDouble::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_double__parse_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"parseDouble", b"(Ljava/lang/String;)D", true,
)

///|
/// Returns a new `double` initialized to the value represented by the specified `String`, as performed by the `valueOf` method of class `Double`.
/// Docs: <https://developer.android.com/reference/java/lang/Double#parseDouble(java.lang.String)>
pub fn JDouble::parse_double(s : String) -> Double {
  let args = m_j_double__parse_double.borrow_args(1)
  args.set_string(0, s)
  let value = m_j_double__parse_double.invoke_static_f64(args)
  args.drop_locals()
  m_j_double__parse_double.release_args()
  value
}

///|
let m_j_double__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Double` as a `short` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Double#shortValue()>
pub fn JDouble::short_value(self : JDouble) -> Int16 {
  let value = m_j_double__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_j_double__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"sum", b"(DD)D", true,
)

///|
/// Adds two `double` values together as per the + operator.
/// Docs: <https://developer.android.com/reference/java/lang/Double#sum(double,%20double)>
pub fn JDouble::sum(a : Double, b : Double) -> Double {
  let args = m_j_double__sum.borrow_args(2)
  args.set_f64(0, a)
  args.set_f64(1, b)
  let value = m_j_double__sum.invoke_static_f64(args)
  m_j_double__sum.release_args()
  value
}

///|
let m_j_double__to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"toHexString", b"(D)Ljava/lang/String;", true,
)

///|
/// Returns a hexadecimal string representation of the `double` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Double#toHexString(double)>
pub fn JDouble::to_hex_string(d : Double) -> String {
  let args = m_j_double__to_hex_string.borrow_args(1)
  args.set_f64(0, d)
  let value = m_j_double__to_hex_string.invoke_static_string(args)
  m_j_double__to_hex_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_double__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this `Double` object.
/// Docs: <https://developer.android.com/reference/java/lang/Double#toString()>
pub fn JDouble::to_string_(self : JDouble) -> String {
  let value = m_j_double__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_double__to_string_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"toString", b"(D)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the `double` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Double#toString(double)>
pub fn JDouble::to_string_double(d : Double) -> String {
  let args = m_j_double__to_string_double.borrow_args(1)
  args.set_f64(0, d)
  let value = m_j_double__to_string_double.invoke_static_string(args)
  m_j_double__to_string_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_double__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Double;", true,
)

///|
/// Returns a `Double` object holding the `double` value represented by the argument string `s`.
/// Docs: <https://developer.android.com/reference/java/lang/Double#valueOf(java.lang.String)>
pub fn JDouble::value_of(name : String) -> JDouble {
  let args = m_j_double__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_j_double__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_j_double__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JDouble::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JDouble::from_jobject(obj)
  }
}

///|
let m_j_double__value_of_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Double", b"valueOf", b"(D)Ljava/lang/Double;", true,
)

///|
/// Returns a `Double` instance representing the specified `double` value.
/// Docs: <https://developer.android.com/reference/java/lang/Double#valueOf(double)>
pub fn JDouble::value_of_double(d : Double) -> JDouble {
  let args = m_j_double__value_of_double.borrow_args(1)
  args.set_f64(0, d)
  let value = m_j_double__value_of_double.invoke_static_obj(args)
  m_j_double__value_of_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JDouble::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JDouble::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JDouble::cast(obj : T) -> JDouble? {
  @JniRuntime.cast(obj.as_jobject())
}
