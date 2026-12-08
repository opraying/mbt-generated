///|
/// The `Integer` class wraps a value of the primitive type `int` in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/lang/Integer>
/// java: java.lang.Integer
pub struct Integer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Integer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Integer with fn from_jobject(obj) {
  Integer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Integer with fn static_class_name() {
  Some(b"java/lang/Integer")
}

///|
pub impl Eq for Integer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Integer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Integer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Integer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Integer with Eq::{equal, not_equal}

///|
pub extend Integer with Hash::{hash_combine, hash}

///|
pub extend Integer with Show::{output, to_string}

///|
pub impl @debug.Debug for Integer with fn to_repr(self) {
  @debug.Repr::opaque_("Integer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Integer with @debug.Debug::{to_repr}

///|
pub(open) trait IsInteger {
  fn as_integer(Self) -> Integer
}

///|
pub impl IsInteger for Integer with fn as_integer(self) {
  self
}

///|
pub extend Integer with IsInteger::{as_integer}

///|
pub fn Integer::as_serializable(self : Integer) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Integer with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Integer with IsComparable::{as_comparable}

///|
pub impl IsNumber for Integer with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend Integer with IsNumber::{as_number}

///|
pub impl IsObject for Integer with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Integer with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Integer#BYTES>
pub const Integer_BYTES : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/java/lang/Integer#MAX_VALUE>
pub const Integer_MAX_VALUE : Int32 = 2147483647

///|
/// Docs: <https://developer.android.com/reference/java/lang/Integer#MIN_VALUE>
pub const Integer_MIN_VALUE : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/java/lang/Integer#SIZE>
pub const Integer_SIZE : Int32 = 32

///|
let f_integer__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Integer", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/java/lang/Integer#TYPE>
pub fn Integer::get_type() -> Class[@JniRuntime.JObject]? {
  match f_integer__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_integer__bit_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"bitCount", b"(I)I", true,
)

///|
/// Returns the number of one-bits in the two's complement binary representation of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#bitCount(int)>
pub fn Integer::bit_count(i : Int32) -> Int32 {
  let args = m_integer__bit_count.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__bit_count.invoke_static_i32(args)
  m_integer__bit_count.release_args()
  value
}

///|
let m_integer__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Integer` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#byteValue()>
pub fn Integer::byte_value(self : Integer) -> Byte {
  let value = m_integer__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_integer__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"compare", b"(II)I", true,
)

///|
/// Compares two `int` values numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#compare(int,%20int)>
pub fn Integer::compare(x : Int32, y : Int32) -> Int32 {
  let args = m_integer__compare.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_integer__compare.invoke_static_i32(args)
  m_integer__compare.release_args()
  value
}

///|
let m_integer__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"compareTo", b"(Ljava/lang/Integer;)I", false,
)

///|
/// Compares two `Integer` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#compareTo(java.lang.Integer)>
pub fn[T : IsInteger] Integer::compare_to(
  self : Integer,
  another_integer : T,
) -> Int32 {
  let value = m_integer__compare_to.invoke_i32_obj(
    self.0,
    another_integer.as_integer().as_jobject(),
  )
  value
}

///|
let m_integer__compare_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"compareUnsigned", b"(II)I", true,
)

///|
/// Compares two `int` values numerically treating the values as unsigned.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#compareUnsigned(int,%20int)>
pub fn Integer::compare_unsigned(x : Int32, y : Int32) -> Int32 {
  let args = m_integer__compare_unsigned.borrow_args(2)
  args.set_i32(0, x)
  args.set_i32(1, y)
  let value = m_integer__compare_unsigned.invoke_static_i32(args)
  m_integer__compare_unsigned.release_args()
  value
}

///|
let m_integer__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"decode", b"(Ljava/lang/String;)Ljava/lang/Integer;", true,
)

///|
/// Decodes a `String` into an `Integer`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#decode(java.lang.String)>
pub fn Integer::decode(nm : String) -> Integer {
  let args = m_integer__decode.borrow_args(1)
  args.set_string(0, nm)
  let value = m_integer__decode.invoke_static_obj(args)
  args.drop_locals()
  m_integer__decode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Integer::from_jobject(obj)
  }
}

///|
let m_integer__divide_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"divideUnsigned", b"(II)I", true,
)

///|
/// Returns the unsigned quotient of dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#divideUnsigned(int,%20int)>
pub fn Integer::divide_unsigned(dividend : Int32, divisor : Int32) -> Int32 {
  let args = m_integer__divide_unsigned.borrow_args(2)
  args.set_i32(0, dividend)
  args.set_i32(1, divisor)
  let value = m_integer__divide_unsigned.invoke_static_i32(args)
  m_integer__divide_unsigned.release_args()
  value
}

///|
let m_integer__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Integer` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#doubleValue()>
pub fn Integer::double_value(self : Integer) -> Double {
  let value = m_integer__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_integer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#equals(java.lang.Object)>
pub fn[T : IsObject] Integer::equals(self : Integer, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_integer__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_integer__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Integer` as a `float` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#floatValue()>
pub fn Integer::float_value(self : Integer) -> Float {
  let value = m_integer__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_integer__get_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"getInteger", b"(Ljava/lang/String;)Ljava/lang/Integer;",
  true,
)

///|
/// Determines the integer value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#getInteger(java.lang.String)>
pub fn Integer::get_integer(nm : String) -> Integer? {
  let args = m_integer__get_integer.borrow_args(1)
  args.set_string(0, nm)
  let value = m_integer__get_integer.invoke_static_obj(args)
  args.drop_locals()
  m_integer__get_integer.release_args()
  match value {
    None => None
    Some(obj) => Some(Integer::from_jobject(obj))
  }
}

///|
let m_integer__get_integer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"getInteger", b"(Ljava/lang/String;I)Ljava/lang/Integer;",
  true,
)

///|
/// Determines the integer value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#getInteger(java.lang.String,%20int)>
pub fn Integer::get_integer_int(nm : String, val : Int32) -> Integer? {
  let args = m_integer__get_integer_int.borrow_args(2)
  args.set_string(0, nm)
  args.set_i32(1, val)
  let value = m_integer__get_integer_int.invoke_static_obj(args)
  args.drop_locals()
  m_integer__get_integer_int.release_args()
  match value {
    None => None
    Some(obj) => Some(Integer::from_jobject(obj))
  }
}

///|
let m_integer__get_integer_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"getInteger", b"(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;",
  true,
)

///|
/// Returns the integer value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#getInteger(java.lang.String,%20java.lang.Integer)>
pub fn[T : IsInteger] Integer::get_integer_integer(
  nm : String,
  val : T?,
) -> Integer? {
  let args = m_integer__get_integer_integer.borrow_args(2)
  args.set_string(0, nm)
  let held1 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_integer().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_integer__get_integer_integer.invoke_static_obj(args)
  args.drop_locals()
  m_integer__get_integer_integer.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Integer::from_jobject(obj))
  }
}

///|
let m_integer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Integer`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#hashCode()>
pub fn Integer::hash_code(self : Integer) -> Int32 {
  let value = m_integer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_integer__hash_code_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"hashCode", b"(I)I", true,
)

///|
/// Returns a hash code for an `int` value; compatible with `Integer.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#hashCode(int)>
pub fn Integer::hash_code_int(value : Int32) -> Int32 {
  let args = m_integer__hash_code_int.borrow_args(1)
  args.set_i32(0, value)
  let value = m_integer__hash_code_int.invoke_static_i32(args)
  m_integer__hash_code_int.release_args()
  value
}

///|
let m_integer__highest_one_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"highestOneBit", b"(I)I", true,
)

///|
/// Returns an `int` value with at most a single one-bit, in the position of the highest-order ("leftmost") one-bit in the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#highestOneBit(int)>
pub fn Integer::highest_one_bit(i : Int32) -> Int32 {
  let args = m_integer__highest_one_bit.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__highest_one_bit.invoke_static_i32(args)
  m_integer__highest_one_bit.release_args()
  value
}

///|
let m_integer__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Integer` as an `int`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#intValue()>
pub fn Integer::int_value(self : Integer) -> Int32 {
  let value = m_integer__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_integer__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Integer` as a `long` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#longValue()>
pub fn Integer::long_value(self : Integer) -> Int64 {
  let value = m_integer__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_integer__lowest_one_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"lowestOneBit", b"(I)I", true,
)

///|
/// Returns an `int` value with at most a single one-bit, in the position of the lowest-order ("rightmost") one-bit in the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#lowestOneBit(int)>
pub fn Integer::lowest_one_bit(i : Int32) -> Int32 {
  let args = m_integer__lowest_one_bit.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__lowest_one_bit.invoke_static_i32(args)
  m_integer__lowest_one_bit.release_args()
  value
}

///|
let m_integer__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"max", b"(II)I", true,
)

///|
/// Returns the greater of two `int` values as if by calling `Math#max(int, int) Math.max`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#max(int,%20int)>
pub fn Integer::max(a : Int32, b : Int32) -> Int32 {
  let args = m_integer__max.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_integer__max.invoke_static_i32(args)
  m_integer__max.release_args()
  value
}

///|
let m_integer__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"min", b"(II)I", true,
)

///|
/// Returns the smaller of two `int` values as if by calling `Math#min(int, int) Math.min`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#min(int,%20int)>
pub fn Integer::min(a : Int32, b : Int32) -> Int32 {
  let args = m_integer__min.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_integer__min.invoke_static_i32(args)
  m_integer__min.release_args()
  value
}

///|
let m_integer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Integer` object that represents the `int` value indicated by the `String` parameter.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#Integer(java.lang.String)>
pub fn Integer::new(s : String) -> Integer {
  let args = m_integer__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_integer__new.invoke_new(args)
  args.drop_locals()
  m_integer__new.release_args()
  match made {
    Some(obj) => Integer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_integer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"<init>", b"(I)V", false,
)

///|
/// Constructs a newly allocated `Integer` object that represents the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#Integer(int)>
pub fn Integer::new_int(value : Int32) -> Integer {
  let made = m_integer__new_int.invoke_new_i32(value)
  match made {
    Some(obj) => Integer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_integer__number_of_leading_zeros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"numberOfLeadingZeros", b"(I)I", true,
)

///|
/// Returns the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#numberOfLeadingZeros(int)>
pub fn Integer::number_of_leading_zeros(i : Int32) -> Int32 {
  let args = m_integer__number_of_leading_zeros.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__number_of_leading_zeros.invoke_static_i32(args)
  m_integer__number_of_leading_zeros.release_args()
  value
}

///|
let m_integer__number_of_trailing_zeros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"numberOfTrailingZeros", b"(I)I", true,
)

///|
/// Returns the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#numberOfTrailingZeros(int)>
pub fn Integer::number_of_trailing_zeros(i : Int32) -> Int32 {
  let args = m_integer__number_of_trailing_zeros.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__number_of_trailing_zeros.invoke_static_i32(args)
  m_integer__number_of_trailing_zeros.release_args()
  value
}

///|
let m_integer__parse_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseInt", b"(Ljava/lang/String;)I", true,
)

///|
/// Parses the string argument as a signed decimal integer.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseInt(java.lang.String)>
pub fn Integer::parse_int(s : String) -> Int32 {
  let args = m_integer__parse_int.borrow_args(1)
  args.set_string(0, s)
  let value = m_integer__parse_int.invoke_static_i32(args)
  args.drop_locals()
  m_integer__parse_int.release_args()
  value
}

///|
let m_integer__parse_int_char_sequence_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseInt", b"(Ljava/lang/CharSequence;III)I", true,
)

///|
/// Parses the `CharSequence` argument as a signed `int` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseInt(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : ToCharSequence] Integer::parse_int_char_sequence_int_int_int(
  s : T,
  begin_index : Int32,
  end_index : Int32,
  radix : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_integer__parse_int_char_sequence_int_int_int.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, begin_index)
  args.set_i32(2, end_index)
  args.set_i32(3, radix)
  let value = m_integer__parse_int_char_sequence_int_int_int.invoke_static_i32(
    args,
  )
  m_integer__parse_int_char_sequence_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Integer::parse_int_char_sequence_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_integer__parse_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseInt", b"(Ljava/lang/String;I)I", true,
)

///|
/// Parses the string argument as a signed integer in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseInt(java.lang.String,%20int)>
pub fn Integer::parse_int_int(s : String, radix : Int32) -> Int32 {
  let args = m_integer__parse_int_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_integer__parse_int_int.invoke_static_i32(args)
  args.drop_locals()
  m_integer__parse_int_int.release_args()
  value
}

///|
let m_integer__parse_unsigned_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseUnsignedInt", b"(Ljava/lang/String;)I", true,
)

///|
/// Parses the string argument as an unsigned decimal integer.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseUnsignedInt(java.lang.String)>
pub fn Integer::parse_unsigned_int(s : String) -> Int32 {
  let args = m_integer__parse_unsigned_int.borrow_args(1)
  args.set_string(0, s)
  let value = m_integer__parse_unsigned_int.invoke_static_i32(args)
  args.drop_locals()
  m_integer__parse_unsigned_int.release_args()
  value
}

///|
let m_integer__parse_unsigned_int_char_sequence_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseUnsignedInt", b"(Ljava/lang/CharSequence;III)I", true,
)

///|
/// Parses the `CharSequence` argument as an unsigned `int` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseUnsignedInt(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : ToCharSequence] Integer::parse_unsigned_int_char_sequence_int_int_int(
  s : T,
  begin_index : Int32,
  end_index : Int32,
  radix : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_integer__parse_unsigned_int_char_sequence_int_int_int.borrow_args(
    4,
  )
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, begin_index)
  args.set_i32(2, end_index)
  args.set_i32(3, radix)
  let value = m_integer__parse_unsigned_int_char_sequence_int_int_int.invoke_static_i32(
    args,
  )
  m_integer__parse_unsigned_int_char_sequence_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Integer::parse_unsigned_int_char_sequence_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_integer__parse_unsigned_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"parseUnsignedInt", b"(Ljava/lang/String;I)I", true,
)

///|
/// Parses the string argument as an unsigned integer in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#parseUnsignedInt(java.lang.String,%20int)>
pub fn Integer::parse_unsigned_int_int(s : String, radix : Int32) -> Int32 {
  let args = m_integer__parse_unsigned_int_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_integer__parse_unsigned_int_int.invoke_static_i32(args)
  args.drop_locals()
  m_integer__parse_unsigned_int_int.release_args()
  value
}

///|
let m_integer__remainder_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"remainderUnsigned", b"(II)I", true,
)

///|
/// Returns the unsigned remainder from dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#remainderUnsigned(int,%20int)>
pub fn Integer::remainder_unsigned(dividend : Int32, divisor : Int32) -> Int32 {
  let args = m_integer__remainder_unsigned.borrow_args(2)
  args.set_i32(0, dividend)
  args.set_i32(1, divisor)
  let value = m_integer__remainder_unsigned.invoke_static_i32(args)
  m_integer__remainder_unsigned.release_args()
  value
}

///|
let m_integer__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"reverse", b"(I)I", true,
)

///|
/// Returns the value obtained by reversing the order of the bits in the two's complement binary representation of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#reverse(int)>
pub fn Integer::reverse(i : Int32) -> Int32 {
  let args = m_integer__reverse.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__reverse.invoke_static_i32(args)
  m_integer__reverse.release_args()
  value
}

///|
let m_integer__reverse_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"reverseBytes", b"(I)I", true,
)

///|
/// Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#reverseBytes(int)>
pub fn Integer::reverse_bytes(i : Int32) -> Int32 {
  let args = m_integer__reverse_bytes.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__reverse_bytes.invoke_static_i32(args)
  m_integer__reverse_bytes.release_args()
  value
}

///|
let m_integer__rotate_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"rotateLeft", b"(II)I", true,
)

///|
/// Returns the value obtained by rotating the two's complement binary representation of the specified `int` value left by the specified number of bits.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#rotateLeft(int,%20int)>
pub fn Integer::rotate_left(i : Int32, distance : Int32) -> Int32 {
  let args = m_integer__rotate_left.borrow_args(2)
  args.set_i32(0, i)
  args.set_i32(1, distance)
  let value = m_integer__rotate_left.invoke_static_i32(args)
  m_integer__rotate_left.release_args()
  value
}

///|
let m_integer__rotate_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"rotateRight", b"(II)I", true,
)

///|
/// Returns the value obtained by rotating the two's complement binary representation of the specified `int` value right by the specified number of bits.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#rotateRight(int,%20int)>
pub fn Integer::rotate_right(i : Int32, distance : Int32) -> Int32 {
  let args = m_integer__rotate_right.borrow_args(2)
  args.set_i32(0, i)
  args.set_i32(1, distance)
  let value = m_integer__rotate_right.invoke_static_i32(args)
  m_integer__rotate_right.release_args()
  value
}

///|
let m_integer__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Integer` as a `short` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#shortValue()>
pub fn Integer::short_value(self : Integer) -> Int16 {
  let value = m_integer__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_integer__signum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"signum", b"(I)I", true,
)

///|
/// Returns the signum function of the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#signum(int)>
pub fn Integer::signum(i : Int32) -> Int32 {
  let args = m_integer__signum.borrow_args(1)
  args.set_i32(0, i)
  let value = m_integer__signum.invoke_static_i32(args)
  m_integer__signum.release_args()
  value
}

///|
let m_integer__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"sum", b"(II)I", true,
)

///|
/// Adds two integers together as per the + operator.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#sum(int,%20int)>
pub fn Integer::sum(a : Int32, b : Int32) -> Int32 {
  let args = m_integer__sum.borrow_args(2)
  args.set_i32(0, a)
  args.set_i32(1, b)
  let value = m_integer__sum.invoke_static_i32(args)
  m_integer__sum.release_args()
  value
}

///|
let m_integer__to_binary_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toBinaryString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the integer argument as an unsigned integer in base&nbsp;2.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toBinaryString(int)>
pub fn Integer::to_binary_string(i : Int32) -> String {
  let value = m_integer__to_binary_string.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toHexString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the integer argument as an unsigned integer in base&nbsp;16.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toHexString(int)>
pub fn Integer::to_hex_string(i : Int32) -> String {
  let value = m_integer__to_hex_string.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_octal_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toOctalString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the integer argument as an unsigned integer in base&nbsp;8.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toOctalString(int)>
pub fn Integer::to_octal_string(i : Int32) -> String {
  let value = m_integer__to_octal_string.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `Integer`'s value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toString()>
pub fn Integer::to_string_(self : Integer) -> String {
  let value = m_integer__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a `String` object representing the specified integer.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toString(int)>
pub fn Integer::to_string_int(i : Int32) -> String {
  let value = m_integer__to_string_int.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_string_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toString", b"(II)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the first argument in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toString(int,%20int)>
pub fn Integer::to_string_int_int(i : Int32, radix : Int32) -> String {
  let args = m_integer__to_string_int_int.borrow_args(2)
  args.set_i32(0, i)
  args.set_i32(1, radix)
  let value = m_integer__to_string_int_int.invoke_static_string(args)
  m_integer__to_string_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_unsigned_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toUnsignedLong", b"(I)J", true,
)

///|
/// Converts the argument to a `long` by an unsigned conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toUnsignedLong(int)>
pub fn Integer::to_unsigned_long(x : Int32) -> Int64 {
  let args = m_integer__to_unsigned_long.borrow_args(1)
  args.set_i32(0, x)
  let value = m_integer__to_unsigned_long.invoke_static_i64(args)
  m_integer__to_unsigned_long.release_args()
  value
}

///|
let m_integer__to_unsigned_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toUnsignedString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the argument as an unsigned decimal value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toUnsignedString(int)>
pub fn Integer::to_unsigned_string(i : Int32) -> String {
  let value = m_integer__to_unsigned_string.invoke_static_string_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__to_unsigned_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"toUnsignedString", b"(II)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the first argument as an unsigned integer value in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#toUnsignedString(int,%20int)>
pub fn Integer::to_unsigned_string_int(i : Int32, radix : Int32) -> String {
  let args = m_integer__to_unsigned_string_int.borrow_args(2)
  args.set_i32(0, i)
  args.set_i32(1, radix)
  let value = m_integer__to_unsigned_string_int.invoke_static_string(args)
  m_integer__to_unsigned_string_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_integer__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Integer;", true,
)

///|
/// Returns an `Integer` object holding the value of the specified `String`.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#valueOf(java.lang.String)>
pub fn Integer::value_of(name : String) -> Integer {
  let args = m_integer__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_integer__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_integer__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Integer::from_jobject(obj)
  }
}

///|
let m_integer__value_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"valueOf", b"(I)Ljava/lang/Integer;", true,
)

///|
/// Returns an `Integer` instance representing the specified `int` value.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#valueOf(int)>
pub fn Integer::value_of_int(i : Int32) -> Integer {
  let value = m_integer__value_of_int.invoke_static_obj_i32(i)
  match value {
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Integer::from_jobject(obj)
  }
}

///|
let m_integer__value_of_int_integer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Integer", b"valueOf", b"(Ljava/lang/String;I)Ljava/lang/Integer;",
  true,
)

///|
/// Returns an `Integer` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Integer#valueOf(java.lang.String,%20int)>
pub fn Integer::value_of_int_integer(s : String, radix : Int32) -> Integer {
  let args = m_integer__value_of_int_integer.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_integer__value_of_int_integer.invoke_static_obj(args)
  args.drop_locals()
  m_integer__value_of_int_integer.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Integer::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Integer::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Integer::cast(obj : T) -> Integer? {
  @JniRuntime.cast(obj.as_jobject())
}
