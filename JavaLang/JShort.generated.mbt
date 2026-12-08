///|
/// The `Short` class wraps a value of primitive type short} in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Short;>;
/// Docs: <https://developer.android.com/reference/java/lang/Short>
/// java: java.lang.Short
pub struct JShort(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JShort with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JShort with fn from_jobject(obj) {
  JShort(obj)
}

///|
pub impl @JniRuntime.JavaObject for JShort with fn static_class_name() {
  Some(b"java/lang/Short")
}

///|
pub impl Eq for JShort with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JShort with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JShort with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JShort with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JShort with Eq::{equal, not_equal}

///|
pub extend JShort with Hash::{hash_combine, hash}

///|
pub extend JShort with Show::{output, to_string}

///|
pub impl @debug.Debug for JShort with fn to_repr(self) {
  @debug.Repr::opaque_("JShort", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JShort with @debug.Debug::{to_repr}

///|
pub(open) trait IsJShort {
  fn as_j_short(Self) -> JShort
}

///|
pub impl IsJShort for JShort with fn as_j_short(self) {
  self
}

///|
pub extend JShort with IsJShort::{as_j_short}

///|
pub fn JShort::as_serializable(self : JShort) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for JShort with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend JShort with IsComparable::{as_comparable}

///|
pub impl IsNumber for JShort with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend JShort with IsNumber::{as_number}

///|
pub impl IsObject for JShort with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend JShort with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Short#BYTES>
pub const JShort_BYTES : Int32 = 2

///|
let f_j_short__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Short", b"MAX_VALUE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Short#MAX_VALUE>
pub fn JShort::get_max_value() -> Int16 {
  f_j_short__max_value.get_static_i16()
}

///|
let f_j_short__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Short", b"MIN_VALUE", b"S", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Short#MIN_VALUE>
pub fn JShort::get_min_value() -> Int16 {
  f_j_short__min_value.get_static_i16()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Short#SIZE>
pub const JShort_SIZE : Int32 = 16

///|
let f_j_short__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Short", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Short;>;
/// Docs: <https://developer.android.com/reference/java/lang/Short#TYPE>
pub fn JShort::get_type() -> Class[@JniRuntime.JObject]? {
  match f_j_short__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_j_short__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Short` as a `byte` after a narrowing primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#byteValue()>
pub fn JShort::byte_value(self : JShort) -> Byte {
  let value = m_j_short__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_j_short__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"compare", b"(SS)I", true,
)

///|
/// Compares two `short` values numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Short#compare(short,%20short)>
pub fn JShort::compare(x : Int16, y : Int16) -> Int32 {
  let args = m_j_short__compare.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_j_short__compare.invoke_static_i32(args)
  m_j_short__compare.release_args()
  value
}

///|
let m_j_short__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"compareTo", b"(Ljava/lang/Short;)I", false,
)

///|
/// Compares two `Short` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Short#compareTo(java.lang.Short)>
pub fn[T : IsJShort] JShort::compare_to(
  self : JShort,
  another_short : T,
) -> Int32 {
  let value = m_j_short__compare_to.invoke_i32_obj(
    self.0,
    another_short.as_j_short().as_jobject(),
  )
  value
}

///|
let m_j_short__compare_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"compareUnsigned", b"(SS)I", true,
)

///|
/// Compares two `short` values numerically treating the values as unsigned.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Short#compareUnsigned(short,%20short)>
pub fn JShort::compare_unsigned(
  x : Int16,
  y : Int16,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_j_short__compare_unsigned.borrow_args(2)
  args.set_i16(0, x)
  args.set_i16(1, y)
  let value = m_j_short__compare_unsigned.invoke_static_i32(args)
  m_j_short__compare_unsigned.release_args()
  value
}

///|
pub fn JShort::compare_unsigned_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_j_short__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"decode", b"(Ljava/lang/String;)Ljava/lang/Short;", true,
)

///|
/// Decodes a `String` into a `Short`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#decode(java.lang.String)>
pub fn JShort::decode(nm : String) -> JShort? {
  let args = m_j_short__decode.borrow_args(1)
  args.set_string(0, nm)
  let value = m_j_short__decode.invoke_static_obj(args)
  args.drop_locals()
  m_j_short__decode.release_args()
  match value {
    None => None
    Some(obj) => Some(JShort::from_jobject(obj))
  }
}

///|
let m_j_short__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Short` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#doubleValue()>
pub fn JShort::double_value(self : JShort) -> Double {
  let value = m_j_short__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_j_short__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Short#equals(java.lang.Object)>
pub fn[T : IsObject] JShort::equals(self : JShort, obj : T) -> Bool {
  let value = m_j_short__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_j_short__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Short` as a `float` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#floatValue()>
pub fn JShort::float_value(self : JShort) -> Float {
  let value = m_j_short__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_j_short__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Short`; equal to the result of invoking `intValue()`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#hashCode()>
pub fn JShort::hash_code(self : JShort) -> Int32 {
  let value = m_j_short__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_j_short__hash_code_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"hashCode", b"(S)I", true,
)

///|
/// Returns a hash code for a `short` value; compatible with `Short.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#hashCode(short)>
pub fn JShort::hash_code_short(value : Int16) -> Int32 {
  let args = m_j_short__hash_code_short.borrow_args(1)
  args.set_i16(0, value)
  let value = m_j_short__hash_code_short.invoke_static_i32(args)
  m_j_short__hash_code_short.release_args()
  value
}

///|
let m_j_short__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Short` as an `int` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#intValue()>
pub fn JShort::int_value(self : JShort) -> Int32 {
  let value = m_j_short__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_j_short__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Short` as a `long` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#longValue()>
pub fn JShort::long_value(self : JShort) -> Int64 {
  let value = m_j_short__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_j_short__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Short` object that represents the `short` value indicated by the `String` parameter.
/// Docs: <https://developer.android.com/reference/java/lang/Short#Short(java.lang.String)>
pub fn JShort::new(s : String) -> JShort {
  let args = m_j_short__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_j_short__new.invoke_new(args)
  args.drop_locals()
  m_j_short__new.release_args()
  match made {
    Some(obj) => JShort::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JShort::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_short__new_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"<init>", b"(S)V", false,
)

///|
/// Constructs a newly allocated `Short` object that represents the specified `short` value.
/// Docs: <https://developer.android.com/reference/java/lang/Short#Short(short)>
pub fn JShort::new_short(value : Int16) -> JShort {
  let args = m_j_short__new_short.borrow_args(1)
  args.set_i16(0, value)
  let made = m_j_short__new_short.invoke_new(args)
  m_j_short__new_short.release_args()
  match made {
    Some(obj) => JShort::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JShort::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_short__parse_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"parseShort", b"(Ljava/lang/String;)S", true,
)

///|
/// Parses the string argument as a signed decimal short}.
/// Docs: <https://developer.android.com/reference/java/lang/Short#parseShort(java.lang.String)>
pub fn JShort::parse_short(s : String) -> Int16 {
  let args = m_j_short__parse_short.borrow_args(1)
  args.set_string(0, s)
  let value = m_j_short__parse_short.invoke_static_i16(args)
  args.drop_locals()
  m_j_short__parse_short.release_args()
  value
}

///|
let m_j_short__parse_short_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"parseShort", b"(Ljava/lang/String;I)S", true,
)

///|
/// Parses the string argument as a signed `short` in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Short#parseShort(java.lang.String,%20int)>
pub fn JShort::parse_short_int(s : String, radix : Int32) -> Int16 {
  let args = m_j_short__parse_short_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_j_short__parse_short_int.invoke_static_i16(args)
  args.drop_locals()
  m_j_short__parse_short_int.release_args()
  value
}

///|
let m_j_short__reverse_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"reverseBytes", b"(S)S", true,
)

///|
/// Returns the value obtained by reversing the order of the bytes in the two's complement representation of the specified `short` value.
/// Docs: <https://developer.android.com/reference/java/lang/Short#reverseBytes(short)>
pub fn JShort::reverse_bytes(i : Int16) -> Int16 {
  let args = m_j_short__reverse_bytes.borrow_args(1)
  args.set_i16(0, i)
  let value = m_j_short__reverse_bytes.invoke_static_i16(args)
  m_j_short__reverse_bytes.release_args()
  value
}

///|
let m_j_short__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Short` as a `short`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#shortValue()>
pub fn JShort::short_value(self : JShort) -> Int16 {
  let value = m_j_short__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_j_short__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `Short`'s value.
/// Docs: <https://developer.android.com/reference/java/lang/Short#toString()>
pub fn JShort::to_string_(self : JShort) -> String? {
  let value = m_j_short__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_j_short__to_string_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"toString", b"(S)Ljava/lang/String;", true,
)

///|
/// Returns a new `String` object representing the specified `short`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#toString(short)>
pub fn JShort::to_string_short(s : Int16) -> String? {
  let args = m_j_short__to_string_short.borrow_args(1)
  args.set_i16(0, s)
  let value = m_j_short__to_string_short.invoke_static_string(args)
  m_j_short__to_string_short.release_args()
  value
}

///|
let m_j_short__to_unsigned_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"toUnsignedInt", b"(S)I", true,
)

///|
/// Converts the argument to an `int` by an unsigned conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#toUnsignedInt(short)>
pub fn JShort::to_unsigned_int(x : Int16) -> Int32 {
  let args = m_j_short__to_unsigned_int.borrow_args(1)
  args.set_i16(0, x)
  let value = m_j_short__to_unsigned_int.invoke_static_i32(args)
  m_j_short__to_unsigned_int.release_args()
  value
}

///|
let m_j_short__to_unsigned_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"toUnsignedLong", b"(S)J", true,
)

///|
/// Converts the argument to a `long` by an unsigned conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Short#toUnsignedLong(short)>
pub fn JShort::to_unsigned_long(x : Int16) -> Int64 {
  let args = m_j_short__to_unsigned_long.borrow_args(1)
  args.set_i16(0, x)
  let value = m_j_short__to_unsigned_long.invoke_static_i64(args)
  m_j_short__to_unsigned_long.release_args()
  value
}

///|
let m_j_short__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Short;", true,
)

///|
/// Returns a `Short` object holding the value given by the specified `String`.
/// Docs: <https://developer.android.com/reference/java/lang/Short#valueOf(java.lang.String)>
pub fn JShort::value_of(name : String) -> JShort? {
  let args = m_j_short__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_j_short__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_j_short__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(JShort::from_jobject(obj))
  }
}

///|
let m_j_short__value_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"valueOf", b"(Ljava/lang/String;I)Ljava/lang/Short;", true,
)

///|
/// Returns a `Short` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Short#valueOf(java.lang.String,%20int)>
pub fn JShort::value_of_int(s : String, radix : Int32) -> JShort? {
  let args = m_j_short__value_of_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_j_short__value_of_int.invoke_static_obj(args)
  args.drop_locals()
  m_j_short__value_of_int.release_args()
  match value {
    None => None
    Some(obj) => Some(JShort::from_jobject(obj))
  }
}

///|
let m_j_short__value_of_short : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Short", b"valueOf", b"(S)Ljava/lang/Short;", true,
)

///|
/// Returns a `Short` instance representing the specified `short` value.
/// Docs: <https://developer.android.com/reference/java/lang/Short#valueOf(short)>
pub fn JShort::value_of_short(s : Int16) -> JShort? {
  let args = m_j_short__value_of_short.borrow_args(1)
  args.set_i16(0, s)
  let value = m_j_short__value_of_short.invoke_static_obj(args)
  m_j_short__value_of_short.release_args()
  match value {
    None => None
    Some(obj) => Some(JShort::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JShort::cast(obj : T) -> JShort? {
  @JniRuntime.cast(obj.as_jobject())
}
