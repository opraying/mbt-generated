///|
/// The `Long` class wraps a value of the primitive type long} in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/java/lang/Long>
/// java: java.lang.Long
pub struct Long(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Long with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Long with fn from_jobject(obj) {
  Long(obj)
}

///|
pub impl @JniRuntime.JavaObject for Long with fn static_class_name() {
  Some(b"java/lang/Long")
}

///|
pub impl Eq for Long with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Long with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Long with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Long with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Long with Eq::{equal, not_equal}

///|
pub extend Long with Hash::{hash_combine, hash}

///|
pub extend Long with Show::{output, to_string}

///|
pub impl @debug.Debug for Long with fn to_repr(self) {
  @debug.Repr::opaque_("Long", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Long with @debug.Debug::{to_repr}

///|
pub(open) trait IsLong {
  fn as_long(Self) -> Long
}

///|
pub impl IsLong for Long with fn as_long(self) {
  self
}

///|
pub extend Long with IsLong::{as_long}

///|
pub fn Long::as_serializable(self : Long) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Long with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Long with IsComparable::{as_comparable}

///|
pub impl IsNumber for Long with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend Long with IsNumber::{as_number}

///|
pub impl IsObject for Long with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Long with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Long#BYTES>
pub const Long_BYTES : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/java/lang/Long#MAX_VALUE>
pub const Long_MAX_VALUE : Int64 = 9223372036854775807L

///|
/// Docs: <https://developer.android.com/reference/java/lang/Long#MIN_VALUE>
pub const Long_MIN_VALUE : Int64 = -9223372036854775808L

///|
/// Docs: <https://developer.android.com/reference/java/lang/Long#SIZE>
pub const Long_SIZE : Int32 = 64

///|
let f_long__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Long", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Long;>;
/// Docs: <https://developer.android.com/reference/java/lang/Long#TYPE>
pub fn Long::get_type() -> Class[@JniRuntime.JObject]? {
  match f_long__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_long__bit_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"bitCount", b"(J)I", true,
)

///|
/// Returns the number of one-bits in the two's complement binary representation of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#bitCount(long)>
pub fn Long::bit_count(i : Int64) -> Int32 {
  let args = m_long__bit_count.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__bit_count.invoke_static_i32(args)
  m_long__bit_count.release_args()
  value
}

///|
let m_long__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Long` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Long#byteValue()>
pub fn Long::byte_value(self : Long) -> Byte {
  let value = m_long__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_long__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"compare", b"(JJ)I", true,
)

///|
/// Compares two `long` values numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Long#compare(long,%20long)>
pub fn Long::compare(x : Int64, y : Int64) -> Int32 {
  let args = m_long__compare.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_long__compare.invoke_static_i32(args)
  m_long__compare.release_args()
  value
}

///|
let m_long__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"compareTo", b"(Ljava/lang/Long;)I", false,
)

///|
/// Compares two `Long` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Long#compareTo(java.lang.Long)>
pub fn[T : IsLong] Long::compare_to(self : Long, another_long : T) -> Int32 {
  let value = m_long__compare_to.invoke_i32_obj(
    self.0,
    another_long.as_long().as_jobject(),
  )
  value
}

///|
let m_long__compare_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"compareUnsigned", b"(JJ)I", true,
)

///|
/// Compares two `long` values numerically treating the values as unsigned.
/// Docs: <https://developer.android.com/reference/java/lang/Long#compareUnsigned(long,%20long)>
pub fn Long::compare_unsigned(x : Int64, y : Int64) -> Int32 {
  let args = m_long__compare_unsigned.borrow_args(2)
  args.set_i64(0, x)
  args.set_i64(1, y)
  let value = m_long__compare_unsigned.invoke_static_i32(args)
  m_long__compare_unsigned.release_args()
  value
}

///|
let m_long__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"decode", b"(Ljava/lang/String;)Ljava/lang/Long;", true,
)

///|
/// Decodes a `String` into a `Long`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#decode(java.lang.String)>
pub fn Long::decode(nm : String) -> Long {
  let args = m_long__decode.borrow_args(1)
  args.set_string(0, nm)
  let value = m_long__decode.invoke_static_obj(args)
  args.drop_locals()
  m_long__decode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Long::from_jobject(obj)
  }
}

///|
let m_long__divide_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"divideUnsigned", b"(JJ)J", true,
)

///|
/// Returns the unsigned quotient of dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#divideUnsigned(long,%20long)>
pub fn Long::divide_unsigned(dividend : Int64, divisor : Int64) -> Int64 {
  let args = m_long__divide_unsigned.borrow_args(2)
  args.set_i64(0, dividend)
  args.set_i64(1, divisor)
  let value = m_long__divide_unsigned.invoke_static_i64(args)
  m_long__divide_unsigned.release_args()
  value
}

///|
let m_long__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Long` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Long#doubleValue()>
pub fn Long::double_value(self : Long) -> Double {
  let value = m_long__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_long__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Long#equals(java.lang.Object)>
pub fn[T : IsObject] Long::equals(self : Long, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_long__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_long__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Long` as a `float` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Long#floatValue()>
pub fn Long::float_value(self : Long) -> Float {
  let value = m_long__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_long__get_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"getLong", b"(Ljava/lang/String;)Ljava/lang/Long;", true,
)

///|
/// Determines the `long` value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Long#getLong(java.lang.String)>
pub fn Long::get_long(nm : String) -> Long? {
  let args = m_long__get_long.borrow_args(1)
  args.set_string(0, nm)
  let value = m_long__get_long.invoke_static_obj(args)
  args.drop_locals()
  m_long__get_long.release_args()
  match value {
    None => None
    Some(obj) => Some(Long::from_jobject(obj))
  }
}

///|
let m_long__get_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"getLong", b"(Ljava/lang/String;J)Ljava/lang/Long;", true,
)

///|
/// Determines the `long` value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Long#getLong(java.lang.String,%20long)>
pub fn Long::get_long_long(nm : String, val : Int64) -> Long? {
  let args = m_long__get_long_long.borrow_args(2)
  args.set_string(0, nm)
  args.set_i64(1, val)
  let value = m_long__get_long_long.invoke_static_obj(args)
  args.drop_locals()
  m_long__get_long_long.release_args()
  match value {
    None => None
    Some(obj) => Some(Long::from_jobject(obj))
  }
}

///|
let m_long__get_long_long_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"getLong", b"(Ljava/lang/String;Ljava/lang/Long;)Ljava/lang/Long;",
  true,
)

///|
/// Returns the `long` value of the system property with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/Long#getLong(java.lang.String,%20java.lang.Long)>
pub fn[T : IsLong] Long::get_long_long_long(nm : String, val : T?) -> Long? {
  let args = m_long__get_long_long_long.borrow_args(2)
  args.set_string(0, nm)
  let held1 = match val {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_long().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_long__get_long_long_long.invoke_static_obj(args)
  args.drop_locals()
  m_long__get_long_long_long.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Long::from_jobject(obj))
  }
}

///|
let m_long__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Long`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#hashCode()>
pub fn Long::hash_code(self : Long) -> Int32 {
  let value = m_long__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_long__hash_code_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"hashCode", b"(J)I", true,
)

///|
/// Returns a hash code for a `long` value; compatible with `Long.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#hashCode(long)>
pub fn Long::hash_code_long(value : Int64) -> Int32 {
  let args = m_long__hash_code_long.borrow_args(1)
  args.set_i64(0, value)
  let value = m_long__hash_code_long.invoke_static_i32(args)
  m_long__hash_code_long.release_args()
  value
}

///|
let m_long__highest_one_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"highestOneBit", b"(J)J", true,
)

///|
/// Returns a `long` value with at most a single one-bit, in the position of the highest-order ("leftmost") one-bit in the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#highestOneBit(long)>
pub fn Long::highest_one_bit(i : Int64) -> Int64 {
  let args = m_long__highest_one_bit.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__highest_one_bit.invoke_static_i64(args)
  m_long__highest_one_bit.release_args()
  value
}

///|
let m_long__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Long` as an `int` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Long#intValue()>
pub fn Long::int_value(self : Long) -> Int32 {
  let value = m_long__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_long__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Long` as a `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#longValue()>
pub fn Long::long_value(self : Long) -> Int64 {
  let value = m_long__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_long__lowest_one_bit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"lowestOneBit", b"(J)J", true,
)

///|
/// Returns a `long` value with at most a single one-bit, in the position of the lowest-order ("rightmost") one-bit in the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#lowestOneBit(long)>
pub fn Long::lowest_one_bit(i : Int64) -> Int64 {
  let args = m_long__lowest_one_bit.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__lowest_one_bit.invoke_static_i64(args)
  m_long__lowest_one_bit.release_args()
  value
}

///|
let m_long__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"max", b"(JJ)J", true,
)

///|
/// Returns the greater of two `long` values as if by calling `Math#max(long, long) Math.max`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#max(long,%20long)>
pub fn Long::max(a : Int64, b : Int64) -> Int64 {
  let args = m_long__max.borrow_args(2)
  args.set_i64(0, a)
  args.set_i64(1, b)
  let value = m_long__max.invoke_static_i64(args)
  m_long__max.release_args()
  value
}

///|
let m_long__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"min", b"(JJ)J", true,
)

///|
/// Returns the smaller of two `long` values as if by calling `Math#min(long, long) Math.min`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#min(long,%20long)>
pub fn Long::min(a : Int64, b : Int64) -> Int64 {
  let args = m_long__min.borrow_args(2)
  args.set_i64(0, a)
  args.set_i64(1, b)
  let value = m_long__min.invoke_static_i64(args)
  m_long__min.release_args()
  value
}

///|
let m_long__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Long` object that represents the `long` value indicated by the `String` parameter.
/// Docs: <https://developer.android.com/reference/java/lang/Long#Long(java.lang.String)>
pub fn Long::new(s : String) -> Long {
  let args = m_long__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_long__new.invoke_new(args)
  args.drop_locals()
  m_long__new.release_args()
  match made {
    Some(obj) => Long::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"<init>", b"(J)V", false,
)

///|
/// Constructs a newly allocated `Long` object that represents the specified `long` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#Long(long)>
pub fn Long::new_long(value : Int64) -> Long {
  let args = m_long__new_long.borrow_args(1)
  args.set_i64(0, value)
  let made = m_long__new_long.invoke_new(args)
  m_long__new_long.release_args()
  match made {
    Some(obj) => Long::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_long__number_of_leading_zeros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"numberOfLeadingZeros", b"(J)I", true,
)

///|
/// Returns the number of zero bits preceding the highest-order ("leftmost") one-bit in the two's complement binary representation of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#numberOfLeadingZeros(long)>
pub fn Long::number_of_leading_zeros(i : Int64) -> Int32 {
  let args = m_long__number_of_leading_zeros.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__number_of_leading_zeros.invoke_static_i32(args)
  m_long__number_of_leading_zeros.release_args()
  value
}

///|
let m_long__number_of_trailing_zeros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"numberOfTrailingZeros", b"(J)I", true,
)

///|
/// Returns the number of zero bits following the lowest-order ("rightmost") one-bit in the two's complement binary representation of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#numberOfTrailingZeros(long)>
pub fn Long::number_of_trailing_zeros(i : Int64) -> Int32 {
  let args = m_long__number_of_trailing_zeros.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__number_of_trailing_zeros.invoke_static_i32(args)
  m_long__number_of_trailing_zeros.release_args()
  value
}

///|
let m_long__parse_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseLong", b"(Ljava/lang/String;)J", true,
)

///|
/// Parses the string argument as a signed decimal `long`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseLong(java.lang.String)>
pub fn Long::parse_long(s : String) -> Int64 {
  let args = m_long__parse_long.borrow_args(1)
  args.set_string(0, s)
  let value = m_long__parse_long.invoke_static_i64(args)
  args.drop_locals()
  m_long__parse_long.release_args()
  value
}

///|
let m_long__parse_long_char_sequence_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseLong", b"(Ljava/lang/CharSequence;III)J", true,
)

///|
/// Parses the `CharSequence` argument as a signed `long` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseLong(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : ToCharSequence] Long::parse_long_char_sequence_int_int_int(
  s : T,
  begin_index : Int32,
  end_index : Int32,
  radix : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_long__parse_long_char_sequence_int_int_int.borrow_args(4)
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, begin_index)
  args.set_i32(2, end_index)
  args.set_i32(3, radix)
  let value = m_long__parse_long_char_sequence_int_int_int.invoke_static_i64(
    args,
  )
  m_long__parse_long_char_sequence_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Long::parse_long_char_sequence_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_long__parse_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseLong", b"(Ljava/lang/String;I)J", true,
)

///|
/// Parses the string argument as a signed `long` in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseLong(java.lang.String,%20int)>
pub fn Long::parse_long_int(s : String, radix : Int32) -> Int64 {
  let args = m_long__parse_long_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_long__parse_long_int.invoke_static_i64(args)
  args.drop_locals()
  m_long__parse_long_int.release_args()
  value
}

///|
let m_long__parse_unsigned_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseUnsignedLong", b"(Ljava/lang/String;)J", true,
)

///|
/// Parses the string argument as an unsigned decimal `long`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseUnsignedLong(java.lang.String)>
pub fn Long::parse_unsigned_long(s : String) -> Int64 {
  let args = m_long__parse_unsigned_long.borrow_args(1)
  args.set_string(0, s)
  let value = m_long__parse_unsigned_long.invoke_static_i64(args)
  args.drop_locals()
  m_long__parse_unsigned_long.release_args()
  value
}

///|
let m_long__parse_unsigned_long_char_sequence_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseUnsignedLong", b"(Ljava/lang/CharSequence;III)J", true,
)

///|
/// Parses the `CharSequence` argument as an unsigned `long` in the specified `radix`, beginning at the specified `beginIndex` and extending to `endIndex - 1`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseUnsignedLong(java.lang.CharSequence,%20int,%20int,%20int)>
pub fn[T : ToCharSequence] Long::parse_unsigned_long_char_sequence_int_int_int(
  s : T,
  begin_index : Int32,
  end_index : Int32,
  radix : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_long__parse_unsigned_long_char_sequence_int_int_int.borrow_args(
    4,
  )
  let held0 = s.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, begin_index)
  args.set_i32(2, end_index)
  args.set_i32(3, radix)
  let value = m_long__parse_unsigned_long_char_sequence_int_int_int.invoke_static_i64(
    args,
  )
  m_long__parse_unsigned_long_char_sequence_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn Long::parse_unsigned_long_char_sequence_int_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_long__parse_unsigned_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"parseUnsignedLong", b"(Ljava/lang/String;I)J", true,
)

///|
/// Parses the string argument as an unsigned `long` in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#parseUnsignedLong(java.lang.String,%20int)>
pub fn Long::parse_unsigned_long_int(s : String, radix : Int32) -> Int64 {
  let args = m_long__parse_unsigned_long_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_long__parse_unsigned_long_int.invoke_static_i64(args)
  args.drop_locals()
  m_long__parse_unsigned_long_int.release_args()
  value
}

///|
let m_long__remainder_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"remainderUnsigned", b"(JJ)J", true,
)

///|
/// Returns the unsigned remainder from dividing the first argument by the second where each argument and the result is interpreted as an unsigned value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#remainderUnsigned(long,%20long)>
pub fn Long::remainder_unsigned(dividend : Int64, divisor : Int64) -> Int64 {
  let args = m_long__remainder_unsigned.borrow_args(2)
  args.set_i64(0, dividend)
  args.set_i64(1, divisor)
  let value = m_long__remainder_unsigned.invoke_static_i64(args)
  m_long__remainder_unsigned.release_args()
  value
}

///|
let m_long__reverse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"reverse", b"(J)J", true,
)

///|
/// Returns the value obtained by reversing the order of the bits in the two's complement binary representation of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#reverse(long)>
pub fn Long::reverse(i : Int64) -> Int64 {
  let args = m_long__reverse.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__reverse.invoke_static_i64(args)
  m_long__reverse.release_args()
  value
}

///|
let m_long__reverse_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"reverseBytes", b"(J)J", true,
)

///|
/// Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#reverseBytes(long)>
pub fn Long::reverse_bytes(i : Int64) -> Int64 {
  let args = m_long__reverse_bytes.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__reverse_bytes.invoke_static_i64(args)
  m_long__reverse_bytes.release_args()
  value
}

///|
let m_long__rotate_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"rotateLeft", b"(JI)J", true,
)

///|
/// Returns the value obtained by rotating the two's complement binary representation of the specified `long` value left by the specified number of bits.
/// Docs: <https://developer.android.com/reference/java/lang/Long#rotateLeft(long,%20int)>
pub fn Long::rotate_left(i : Int64, distance : Int32) -> Int64 {
  let args = m_long__rotate_left.borrow_args(2)
  args.set_i64(0, i)
  args.set_i32(1, distance)
  let value = m_long__rotate_left.invoke_static_i64(args)
  m_long__rotate_left.release_args()
  value
}

///|
let m_long__rotate_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"rotateRight", b"(JI)J", true,
)

///|
/// Returns the value obtained by rotating the two's complement binary representation of the specified `long` value right by the specified number of bits.
/// Docs: <https://developer.android.com/reference/java/lang/Long#rotateRight(long,%20int)>
pub fn Long::rotate_right(i : Int64, distance : Int32) -> Int64 {
  let args = m_long__rotate_right.borrow_args(2)
  args.set_i64(0, i)
  args.set_i32(1, distance)
  let value = m_long__rotate_right.invoke_static_i64(args)
  m_long__rotate_right.release_args()
  value
}

///|
let m_long__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Long` as a `short` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Long#shortValue()>
pub fn Long::short_value(self : Long) -> Int16 {
  let value = m_long__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_long__signum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"signum", b"(J)I", true,
)

///|
/// Returns the signum function of the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#signum(long)>
pub fn Long::signum(i : Int64) -> Int32 {
  let args = m_long__signum.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__signum.invoke_static_i32(args)
  m_long__signum.release_args()
  value
}

///|
let m_long__sum : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"sum", b"(JJ)J", true,
)

///|
/// Adds two `long` values together as per the + operator.
/// Docs: <https://developer.android.com/reference/java/lang/Long#sum(long,%20long)>
pub fn Long::sum(a : Int64, b : Int64) -> Int64 {
  let args = m_long__sum.borrow_args(2)
  args.set_i64(0, a)
  args.set_i64(1, b)
  let value = m_long__sum.invoke_static_i64(args)
  m_long__sum.release_args()
  value
}

///|
let m_long__to_binary_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toBinaryString", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the `long` argument as an unsigned integer in base&nbsp;2.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toBinaryString(long)>
pub fn Long::to_binary_string(i : Int64) -> String {
  let args = m_long__to_binary_string.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__to_binary_string.invoke_static_string(args)
  m_long__to_binary_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_hex_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toHexString", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the `long` argument as an unsigned integer in base&nbsp;16.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toHexString(long)>
pub fn Long::to_hex_string(i : Int64) -> String {
  let args = m_long__to_hex_string.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__to_hex_string.invoke_static_string(args)
  m_long__to_hex_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_octal_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toOctalString", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the `long` argument as an unsigned integer in base&nbsp;8.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toOctalString(long)>
pub fn Long::to_octal_string(i : Int64) -> String {
  let args = m_long__to_octal_string.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__to_octal_string.invoke_static_string(args)
  m_long__to_octal_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `Long`'s value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toString()>
pub fn Long::to_string_(self : Long) -> String {
  let value = m_long__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_string_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toString", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns a `String` object representing the specified `long`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toString(long)>
pub fn Long::to_string_long(i : Int64) -> String {
  let args = m_long__to_string_long.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__to_string_long.invoke_static_string(args)
  m_long__to_string_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_string_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toString", b"(JI)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the first argument in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toString(long,%20int)>
pub fn Long::to_string_long_int(i : Int64, radix : Int32) -> String {
  let args = m_long__to_string_long_int.borrow_args(2)
  args.set_i64(0, i)
  args.set_i32(1, radix)
  let value = m_long__to_string_long_int.invoke_static_string(args)
  m_long__to_string_long_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_unsigned_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toUnsignedString", b"(J)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the argument as an unsigned decimal value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toUnsignedString(long)>
pub fn Long::to_unsigned_string(i : Int64) -> String {
  let args = m_long__to_unsigned_string.borrow_args(1)
  args.set_i64(0, i)
  let value = m_long__to_unsigned_string.invoke_static_string(args)
  m_long__to_unsigned_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__to_unsigned_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"toUnsignedString", b"(JI)Ljava/lang/String;", true,
)

///|
/// Returns a string representation of the first argument as an unsigned integer value in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#toUnsignedString(long,%20int)>
pub fn Long::to_unsigned_string_int(i : Int64, radix : Int32) -> String {
  let args = m_long__to_unsigned_string_int.borrow_args(2)
  args.set_i64(0, i)
  args.set_i32(1, radix)
  let value = m_long__to_unsigned_string_int.invoke_static_string(args)
  m_long__to_unsigned_string_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_long__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Long;", true,
)

///|
/// Returns a `Long` object holding the value of the specified `String`.
/// Docs: <https://developer.android.com/reference/java/lang/Long#valueOf(java.lang.String)>
pub fn Long::value_of(name : String) -> Long {
  let args = m_long__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_long__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_long__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Long::from_jobject(obj)
  }
}

///|
let m_long__value_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"valueOf", b"(Ljava/lang/String;I)Ljava/lang/Long;", true,
)

///|
/// Returns a `Long` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Long#valueOf(java.lang.String,%20int)>
pub fn Long::value_of_int(s : String, radix : Int32) -> Long {
  let args = m_long__value_of_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_long__value_of_int.invoke_static_obj(args)
  args.drop_locals()
  m_long__value_of_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Long::from_jobject(obj)
  }
}

///|
let m_long__value_of_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Long", b"valueOf", b"(J)Ljava/lang/Long;", true,
)

///|
/// Returns a `Long` instance representing the specified `long` value.
/// Docs: <https://developer.android.com/reference/java/lang/Long#valueOf(long)>
pub fn Long::value_of_long(l : Int64) -> Long {
  let args = m_long__value_of_long.borrow_args(1)
  args.set_i64(0, l)
  let value = m_long__value_of_long.invoke_static_obj(args)
  m_long__value_of_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Long::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Long::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Long::cast(obj : T) -> Long? {
  @JniRuntime.cast(obj.as_jobject())
}
