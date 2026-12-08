///|
/// The `Float` class wraps a value of primitive type `float` in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/java/lang/Float>
/// java: java.lang.Float
pub struct JFloat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JFloat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JFloat with fn from_jobject(obj) {
  JFloat(obj)
}

///|
pub impl @JniRuntime.JavaObject for JFloat with fn static_class_name() {
  Some(b"java/lang/Float")
}

///|
pub impl Eq for JFloat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JFloat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JFloat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JFloat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JFloat with Eq::{equal, not_equal}

///|
pub extend JFloat with Hash::{hash_combine, hash}

///|
pub extend JFloat with Show::{output, to_string}

///|
pub impl @debug.Debug for JFloat with fn to_repr(self) {
  @debug.Repr::opaque_("JFloat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JFloat with @debug.Debug::{to_repr}

///|
pub(open) trait IsJFloat {
  fn as_j_float(Self) -> JFloat
}

///|
pub impl IsJFloat for JFloat with fn as_j_float(self) {
  self
}

///|
pub extend JFloat with IsJFloat::{as_j_float}

///|
pub fn JFloat::as_serializable(self : JFloat) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for JFloat with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend JFloat with IsComparable::{as_comparable}

///|
pub impl IsNumber for JFloat with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend JFloat with IsNumber::{as_number}

///|
pub impl IsObject for JFloat with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend JFloat with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#BYTES>
pub const JFloat_BYTES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#MAX_EXPONENT>
pub const JFloat_MAX_EXPONENT : Int32 = 127

///|
let f_j_float__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"MAX_VALUE", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#MAX_VALUE>
pub fn JFloat::get_max_value() -> Float {
  f_j_float__max_value.get_static_f32()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#MIN_EXPONENT>
pub const JFloat_MIN_EXPONENT : Int32 = -126

///|
let f_j_float__min_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"MIN_NORMAL", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#MIN_NORMAL>
pub fn JFloat::get_min_normal() -> Float {
  f_j_float__min_normal.get_static_f32()
}

///|
let f_j_float__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"MIN_VALUE", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#MIN_VALUE>
pub fn JFloat::get_min_value() -> Float {
  f_j_float__min_value.get_static_f32()
}

///|
let f_j_float__negative_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"NEGATIVE_INFINITY", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#NEGATIVE_INFINITY>
pub fn JFloat::get_negative_infinity() -> Float {
  f_j_float__negative_infinity.get_static_f32()
}

///|
let f_j_float__na_n : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"NaN", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#NaN>
pub fn JFloat::get_na_n() -> Float {
  f_j_float__na_n.get_static_f32()
}

///|
let f_j_float__positive_infinity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"POSITIVE_INFINITY", b"F", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#POSITIVE_INFINITY>
pub fn JFloat::get_positive_infinity() -> Float {
  f_j_float__positive_infinity.get_static_f32()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#PRECISION>
pub const JFloat_PRECISION : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/java/lang/Float#SIZE>
pub const JFloat_SIZE : Int32 = 32

///|
let f_j_float__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Float", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/java/lang/Float#TYPE>
pub fn JFloat::get_type() -> Class[@JniRuntime.JObject]? {
  match f_j_float__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_j_float__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Float` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Float#byteValue()>
pub fn JFloat::byte_value(self : JFloat) -> Byte {
  let value = m_j_float__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_j_float__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"compare", b"(FF)I", true,
)

///|
/// Compares the two specified `float` values.
/// Docs: <https://developer.android.com/reference/java/lang/Float#compare(float,%20float)>
pub fn JFloat::compare(f1 : Float, f2 : Float) -> Int32 {
  let args = m_j_float__compare.borrow_args(2)
  args.set_f32(0, f1)
  args.set_f32(1, f2)
  let value = m_j_float__compare.invoke_static_i32(args)
  m_j_float__compare.release_args()
  value
}

///|
let m_j_float__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"compareTo", b"(Ljava/lang/Float;)I", false,
)

///|
/// Compares two `Float` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Float#compareTo(java.lang.Float)>
pub fn[T : IsJFloat] JFloat::compare_to(
  self : JFloat,
  another_float : T,
) -> Int32 {
  let value = m_j_float__compare_to.invoke_i32_obj(
    self.0,
    another_float.as_j_float().as_jobject(),
  )
  value
}

///|
let m_j_float__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Float` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Float#doubleValue()>
pub fn JFloat::double_value(self : JFloat) -> Double {
  let value = m_j_float__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_j_float__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object against the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Float#equals(java.lang.Object)>
pub fn[T : IsObject] JFloat::equals(self : JFloat, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_j_float__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_j_float__float_to_int_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"floatToIntBits", b"(F)I", true,
)

///|
/// Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "single format" bit layout.
/// Docs: <https://developer.android.com/reference/java/lang/Float#floatToIntBits(float)>
pub fn JFloat::float_to_int_bits(value : Float) -> Int32 {
  let args = m_j_float__float_to_int_bits.borrow_args(1)
  args.set_f32(0, value)
  let value = m_j_float__float_to_int_bits.invoke_static_i32(args)
  m_j_float__float_to_int_bits.release_args()
  value
}

///|
let m_j_float__float_to_raw_int_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"floatToRawIntBits", b"(F)I", true,
)

///|
/// Returns a representation of the specified floating-point value according to the IEEE 754 floating-point "single format" bit layout, preserving Not-a-Number (NaN) values.
/// Docs: <https://developer.android.com/reference/java/lang/Float#floatToRawIntBits(float)>
pub fn JFloat::float_to_raw_int_bits(value : Float) -> Int32 {
  let args = m_j_float__float_to_raw_int_bits.borrow_args(1)
  args.set_f32(0, value)
  let value = m_j_float__float_to_raw_int_bits.invoke_static_i32(args)
  m_j_float__float_to_raw_int_bits.release_args()
  value
}

///|
let m_j_float__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"floatValue", b"()F", false,
)

///|
/// Returns the `float` value of this `Float` object.
/// Docs: <https://developer.android.com/reference/java/lang/Float#floatValue()>
pub fn JFloat::float_value(self : JFloat) -> Float {
  let value = m_j_float__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_j_float__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Float` object.
/// Docs: <https://developer.android.com/reference/java/lang/Float#hashCode()>
pub fn JFloat::hash_code(self : JFloat) -> Int32 {
  let value = m_j_float__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_j_float__hash_code_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"hashCode", b"(F)I", true,
)

///|
/// Returns a hash code for a `float` value; compatible with `Float.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#hashCode(float)>
pub fn JFloat::hash_code_float(value : Float) -> Int32 {
  let args = m_j_float__hash_code_float.borrow_args(1)
  args.set_f32(0, value)
  let value = m_j_float__hash_code_float.invoke_static_i32(args)
  m_j_float__hash_code_float.release_args()
  value
}

///|
let m_j_float__int_bits_to_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"intBitsToFloat", b"(I)F", true,
)

///|
/// Returns the `float` value corresponding to a given bit representation.
/// Docs: <https://developer.android.com/reference/java/lang/Float#intBitsToFloat(int)>
pub fn JFloat::int_bits_to_float(bits : Int32) -> Float {
  let args = m_j_float__int_bits_to_float.borrow_args(1)
  args.set_i32(0, bits)
  let value = m_j_float__int_bits_to_float.invoke_static_f32(args)
  m_j_float__int_bits_to_float.release_args()
  value
}

///|
let m_j_float__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Float` as an `int` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Float#intValue()>
pub fn JFloat::int_value(self : JFloat) -> Int32 {
  let value = m_j_float__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_j_float__is_finite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"isFinite", b"(F)Z", true,
)

///|
/// Returns `true` if the argument is a finite floating-point value; returns `false` otherwise (for NaN and infinity arguments).
/// Docs: <https://developer.android.com/reference/java/lang/Float#isFinite(float)>
pub fn JFloat::is_finite(f : Float) -> Bool {
  let args = m_j_float__is_finite.borrow_args(1)
  args.set_f32(0, f)
  let value = m_j_float__is_finite.invoke_static_bool(args)
  m_j_float__is_finite.release_args()
  value
}

///|
let m_j_float__is_infinite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"isInfinite", b"()Z", false,
)

///|
/// Returns `true` if this `Float` value is infinitely large in magnitude, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Float#isInfinite()>
pub fn JFloat::is_infinite(self : JFloat) -> Bool {
  let value = m_j_float__is_infinite.invoke_bool_0(self.0)
  value
}

///|
let m_j_float__is_infinite_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"isInfinite", b"(F)Z", true,
)

///|
/// Returns `true` if the specified number is infinitely large in magnitude, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Float#isInfinite(float)>
pub fn JFloat::is_infinite_float(v : Float) -> Bool {
  let args = m_j_float__is_infinite_float.borrow_args(1)
  args.set_f32(0, v)
  let value = m_j_float__is_infinite_float.invoke_static_bool(args)
  m_j_float__is_infinite_float.release_args()
  value
}

///|
let m_j_float__is_na_n : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"isNaN", b"()Z", false,
)

///|
/// Returns `true` if this `Float` value is a Not-a-Number (NaN), `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Float#isNaN()>
pub fn JFloat::is_na_n(self : JFloat) -> Bool {
  let value = m_j_float__is_na_n.invoke_bool_0(self.0)
  value
}

///|
let m_j_float__is_na_n_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"isNaN", b"(F)Z", true,
)

///|
/// Returns `true` if the specified number is a Not-a-Number (NaN) value, `false` otherwise.
/// Docs: <https://developer.android.com/reference/java/lang/Float#isNaN(float)>
pub fn JFloat::is_na_n_float(v : Float) -> Bool {
  let args = m_j_float__is_na_n_float.borrow_args(1)
  args.set_f32(0, v)
  let value = m_j_float__is_na_n_float.invoke_static_bool(args)
  m_j_float__is_na_n_float.release_args()
  value
}

///|
let m_j_float__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"longValue", b"()J", false,
)

///|
/// Returns value of this `Float` as a `long` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Float#longValue()>
pub fn JFloat::long_value(self : JFloat) -> Int64 {
  let value = m_j_float__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_j_float__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"max", b"(FF)F", true,
)

///|
/// Returns the greater of two `float` values as if by calling `Math#max(float, float) Math.max`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#max(float,%20float)>
pub fn JFloat::max(a : Float, b : Float) -> Float {
  let args = m_j_float__max.borrow_args(2)
  args.set_f32(0, a)
  args.set_f32(1, b)
  let value = m_j_float__max.invoke_static_f32(args)
  m_j_float__max.release_args()
  value
}

///|
let m_j_float__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"min", b"(FF)F", true,
)

///|
/// Returns the smaller of two `float` values as if by calling `Math#min(float, float) Math.min`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#min(float,%20float)>
pub fn JFloat::min(a : Float, b : Float) -> Float {
  let args = m_j_float__min.borrow_args(2)
  args.set_f32(0, a)
  args.set_f32(1, b)
  let value = m_j_float__min.invoke_static_f32(args)
  m_j_float__min.release_args()
  value
}

///|
let m_j_float__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Float` object that represents the floating-point value of type `float` represented by the string.
/// Docs: <https://developer.android.com/reference/java/lang/Float#Float(java.lang.String)>
pub fn JFloat::new(s : String) -> JFloat {
  let args = m_j_float__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_j_float__new.invoke_new(args)
  args.drop_locals()
  m_j_float__new.release_args()
  match made {
    Some(obj) => JFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JFloat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_float__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"<init>", b"(D)V", false,
)

///|
/// Constructs a newly allocated `Float` object that represents the argument converted to type `float`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#Float(double)>
pub fn JFloat::new_double(value : Double) -> JFloat {
  let args = m_j_float__new_double.borrow_args(1)
  args.set_f64(0, value)
  let made = m_j_float__new_double.invoke_new(args)
  m_j_float__new_double.release_args()
  match made {
    Some(obj) => JFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JFloat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_float__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"<init>", b"(F)V", false,
)

///|
/// Constructs a newly allocated `Float` object that represents the primitive `float` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Float#Float(float)>
pub fn JFloat::new_float(value : Float) -> JFloat {
  let args = m_j_float__new_float.borrow_args(1)
  args.set_f32(0, value)
  let made = m_j_float__new_float.invoke_new(args)
  m_j_float__new_float.release_args()
  match made {
    Some(obj) => JFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JFloat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_float__parse_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"parseFloat", b"(Ljava/lang/String;)F", true,
)

///|
/// Returns a new `float` initialized to the value represented by the specified `String`, as performed by the `valueOf` method of class `Float`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#parseFloat(java.lang.String)>
pub fn JFloat::parse_float(s : String) -> Float {
  let args = m_j_float__parse_float.borrow_args(1)
  args.set_string(0, s)
  let value = m_j_float__parse_float.invoke_static_f32(args)
  args.drop_locals()
  m_j_float__parse_float.release_args()
  value
}

///|
let m_j_float__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Float` as a `short` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Float#shortValue()>
pub fn JFloat::short_value(self : JFloat) -> Int16 {
  let value = m_j_float__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_j_float__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"sum", b"(FF)F", true,
)

///|
/// Adds two `float` values together as per the + operator.
/// Docs: <https://developer.android.com/reference/java/lang/Float#sum(float,%20float)>
pub fn JFloat::sum(a : Float, b : Float) -> Float {
  let args = m_j_float__sum.borrow_args(2)
  args.set_f32(0, a)
  args.set_f32(1, b)
  let value = m_j_float__sum.invoke_static_f32(args)
  m_j_float__sum.release_args()
  value
}

///|
let m_j_float__to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"toHexString", b"(F)Ljava/lang/String;", true,
)

///|
/// Returns a hexadecimal string representation of the `float` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Float#toHexString(float)>
pub fn JFloat::to_hex_string(f : Float) -> String {
  let args = m_j_float__to_hex_string.borrow_args(1)
  args.set_f32(0, f)
  let value = m_j_float__to_hex_string.invoke_static_string(args)
  m_j_float__to_hex_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_float__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this `Float` object.
/// Docs: <https://developer.android.com/reference/java/lang/Float#toString()>
pub fn JFloat::to_string_(self : JFloat) -> String {
  let value = m_j_float__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_float__to_string_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"toString", b"(F)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the `float` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Float#toString(float)>
pub fn JFloat::to_string_float(f : Float) -> String {
  let args = m_j_float__to_string_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_j_float__to_string_float.invoke_static_string(args)
  m_j_float__to_string_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_float__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Float;", true,
)

///|
/// Returns a `Float` object holding the `float` value represented by the argument string `s`.
/// Docs: <https://developer.android.com/reference/java/lang/Float#valueOf(java.lang.String)>
pub fn JFloat::value_of(name : String) -> JFloat {
  let args = m_j_float__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_j_float__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_j_float__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JFloat::from_jobject(obj)
  }
}

///|
let m_j_float__value_of_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Float", b"valueOf", b"(F)Ljava/lang/Float;", true,
)

///|
/// Returns a `Float` instance representing the specified `float` value.
/// Docs: <https://developer.android.com/reference/java/lang/Float#valueOf(float)>
pub fn JFloat::value_of_float(f : Float) -> JFloat {
  let args = m_j_float__value_of_float.borrow_args(1)
  args.set_f32(0, f)
  let value = m_j_float__value_of_float.invoke_static_obj(args)
  m_j_float__value_of_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JFloat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JFloat::cast(obj : T) -> JFloat? {
  @JniRuntime.cast(obj.as_jobject())
}
