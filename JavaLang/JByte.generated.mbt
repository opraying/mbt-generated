///|
/// The `Byte` class wraps a value of primitive type `byte` in an object.
/// signature: Ljava/lang/Number;Ljava/lang/Comparable<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/java/lang/Byte>
/// java: java.lang.Byte
pub struct JByte(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JByte with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JByte with fn from_jobject(obj) {
  JByte(obj)
}

///|
pub impl @JniRuntime.JavaObject for JByte with fn static_class_name() {
  Some(b"java/lang/Byte")
}

///|
pub impl Eq for JByte with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JByte with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JByte with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JByte with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JByte with Eq::{equal, not_equal}

///|
pub extend JByte with Hash::{hash_combine, hash}

///|
pub extend JByte with Show::{output, to_string}

///|
pub impl @debug.Debug for JByte with fn to_repr(self) {
  @debug.Repr::opaque_("JByte", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JByte with @debug.Debug::{to_repr}

///|
pub(open) trait IsJByte {
  fn as_j_byte(Self) -> JByte
}

///|
pub impl IsJByte for JByte with fn as_j_byte(self) {
  self
}

///|
pub extend JByte with IsJByte::{as_j_byte}

///|
pub fn JByte::as_serializable(self : JByte) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for JByte with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend JByte with IsComparable::{as_comparable}

///|
pub impl IsNumber for JByte with fn as_number(self) {
  Number::from_jobject(self.0)
}

///|
pub extend JByte with IsNumber::{as_number}

///|
pub impl IsObject for JByte with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend JByte with IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Byte#BYTES>
pub const JByte_BYTES : Int32 = 1

///|
let f_j_byte__max_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Byte", b"MAX_VALUE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Byte#MAX_VALUE>
pub fn JByte::get_max_value() -> Byte {
  f_j_byte__max_value.get_static_byte()
}

///|
let f_j_byte__min_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Byte", b"MIN_VALUE", b"B", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Byte#MIN_VALUE>
pub fn JByte::get_min_value() -> Byte {
  f_j_byte__min_value.get_static_byte()
}

///|
/// Docs: <https://developer.android.com/reference/java/lang/Byte#SIZE>
pub const JByte_SIZE : Int32 = 8

///|
let f_j_byte__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Byte", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Byte;>;
/// Docs: <https://developer.android.com/reference/java/lang/Byte#TYPE>
pub fn JByte::get_type() -> Class[@JniRuntime.JObject]? {
  match f_j_byte__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_j_byte__byte_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"byteValue", b"()B", false,
)

///|
/// Returns the value of this `Byte` as a `byte`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#byteValue()>
pub fn JByte::byte_value(self : JByte) -> Byte {
  let value = m_j_byte__byte_value.invoke_byte_0(self.0)
  value
}

///|
let m_j_byte__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"compare", b"(BB)I", true,
)

///|
/// Compares two `byte` values numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#compare(byte,%20byte)>
pub fn JByte::compare(x : Byte, y : Byte) -> Int32 {
  let args = m_j_byte__compare.borrow_args(2)
  args.set_byte(0, x)
  args.set_byte(1, y)
  let value = m_j_byte__compare.invoke_static_i32(args)
  m_j_byte__compare.release_args()
  value
}

///|
let m_j_byte__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"compareTo", b"(Ljava/lang/Byte;)I", false,
)

///|
/// Compares two `Byte` objects numerically.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#compareTo(java.lang.Byte)>
pub fn[T : IsJByte] JByte::compare_to(self : JByte, another_byte : T) -> Int32 {
  let value = m_j_byte__compare_to.invoke_i32_obj(
    self.0,
    another_byte.as_j_byte().as_jobject(),
  )
  value
}

///|
let m_j_byte__compare_unsigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"compareUnsigned", b"(BB)I", true,
)

///|
/// Compares two `byte` values numerically treating the values as unsigned.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/Byte#compareUnsigned(byte,%20byte)>
pub fn JByte::compare_unsigned(
  x : Byte,
  y : Byte,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_j_byte__compare_unsigned.borrow_args(2)
  args.set_byte(0, x)
  args.set_byte(1, y)
  let value = m_j_byte__compare_unsigned.invoke_static_i32(args)
  m_j_byte__compare_unsigned.release_args()
  value
}

///|
pub fn JByte::compare_unsigned_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_j_byte__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"decode", b"(Ljava/lang/String;)Ljava/lang/Byte;", true,
)

///|
/// Decodes a `String` into a `Byte`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#decode(java.lang.String)>
pub fn JByte::decode(nm : String) -> JByte {
  let args = m_j_byte__decode.borrow_args(1)
  args.set_string(0, nm)
  let value = m_j_byte__decode.invoke_static_obj(args)
  args.drop_locals()
  m_j_byte__decode.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JByte::from_jobject(obj)
  }
}

///|
let m_j_byte__double_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"doubleValue", b"()D", false,
)

///|
/// Returns the value of this `Byte` as a `double` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#doubleValue()>
pub fn JByte::double_value(self : JByte) -> Double {
  let value = m_j_byte__double_value.invoke_f64_0(self.0)
  value
}

///|
let m_j_byte__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this object to the specified object.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#equals(java.lang.Object)>
pub fn[T : IsObject] JByte::equals(self : JByte, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_j_byte__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_j_byte__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"floatValue", b"()F", false,
)

///|
/// Returns the value of this `Byte` as a `float` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#floatValue()>
pub fn JByte::float_value(self : JByte) -> Float {
  let value = m_j_byte__float_value.invoke_f32_0(self.0)
  value
}

///|
let m_j_byte__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Byte`; equal to the result of invoking `intValue()`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#hashCode()>
pub fn JByte::hash_code(self : JByte) -> Int32 {
  let value = m_j_byte__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_j_byte__hash_code_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"hashCode", b"(B)I", true,
)

///|
/// Returns a hash code for a `byte` value; compatible with `Byte.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#hashCode(byte)>
pub fn JByte::hash_code_byte(value : Byte) -> Int32 {
  let args = m_j_byte__hash_code_byte.borrow_args(1)
  args.set_byte(0, value)
  let value = m_j_byte__hash_code_byte.invoke_static_i32(args)
  m_j_byte__hash_code_byte.release_args()
  value
}

///|
let m_j_byte__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"intValue", b"()I", false,
)

///|
/// Returns the value of this `Byte` as an `int` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#intValue()>
pub fn JByte::int_value(self : JByte) -> Int32 {
  let value = m_j_byte__int_value.invoke_i32_0(self.0)
  value
}

///|
let m_j_byte__long_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"longValue", b"()J", false,
)

///|
/// Returns the value of this `Byte` as a `long` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#longValue()>
pub fn JByte::long_value(self : JByte) -> Int64 {
  let value = m_j_byte__long_value.invoke_i64_0(self.0)
  value
}

///|
let m_j_byte__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a newly allocated `Byte` object that represents the `byte` value indicated by the `String` parameter.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#Byte(java.lang.String)>
pub fn JByte::new(s : String) -> JByte {
  let args = m_j_byte__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_j_byte__new.invoke_new(args)
  args.drop_locals()
  m_j_byte__new.release_args()
  match made {
    Some(obj) => JByte::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_byte__new_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"<init>", b"(B)V", false,
)

///|
/// Constructs a newly allocated `Byte` object that represents the specified `byte` value.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#Byte(byte)>
pub fn JByte::new_byte(value : Byte) -> JByte {
  let args = m_j_byte__new_byte.borrow_args(1)
  args.set_byte(0, value)
  let made = m_j_byte__new_byte.invoke_new(args)
  m_j_byte__new_byte.release_args()
  match made {
    Some(obj) => JByte::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_j_byte__parse_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"parseByte", b"(Ljava/lang/String;)B", true,
)

///|
/// Parses the string argument as a signed decimal byte}.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#parseByte(java.lang.String)>
pub fn JByte::parse_byte(s : String) -> Byte {
  let args = m_j_byte__parse_byte.borrow_args(1)
  args.set_string(0, s)
  let value = m_j_byte__parse_byte.invoke_static_byte(args)
  args.drop_locals()
  m_j_byte__parse_byte.release_args()
  value
}

///|
let m_j_byte__parse_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"parseByte", b"(Ljava/lang/String;I)B", true,
)

///|
/// Parses the string argument as a signed `byte` in the radix specified by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#parseByte(java.lang.String,%20int)>
pub fn JByte::parse_byte_int(s : String, radix : Int32) -> Byte {
  let args = m_j_byte__parse_byte_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_j_byte__parse_byte_int.invoke_static_byte(args)
  args.drop_locals()
  m_j_byte__parse_byte_int.release_args()
  value
}

///|
let m_j_byte__short_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"shortValue", b"()S", false,
)

///|
/// Returns the value of this `Byte` as a `short` after a widening primitive conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#shortValue()>
pub fn JByte::short_value(self : JByte) -> Int16 {
  let value = m_j_byte__short_value.invoke_i16_0(self.0)
  value
}

///|
let m_j_byte__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this `Byte`'s value.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#toString()>
pub fn JByte::to_string_(self : JByte) -> String {
  let value = m_j_byte__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_byte__to_string_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"toString", b"(B)Ljava/lang/String;", true,
)

///|
/// Returns a new `String` object representing the specified `byte`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#toString(byte)>
pub fn JByte::to_string_byte(b : Byte) -> String {
  let args = m_j_byte__to_string_byte.borrow_args(1)
  args.set_byte(0, b)
  let value = m_j_byte__to_string_byte.invoke_static_string(args)
  m_j_byte__to_string_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_j_byte__to_unsigned_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"toUnsignedInt", b"(B)I", true,
)

///|
/// Converts the argument to an `int` by an unsigned conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#toUnsignedInt(byte)>
pub fn JByte::to_unsigned_int(x : Byte) -> Int32 {
  let args = m_j_byte__to_unsigned_int.borrow_args(1)
  args.set_byte(0, x)
  let value = m_j_byte__to_unsigned_int.invoke_static_i32(args)
  m_j_byte__to_unsigned_int.release_args()
  value
}

///|
let m_j_byte__to_unsigned_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"toUnsignedLong", b"(B)J", true,
)

///|
/// Converts the argument to a `long` by an unsigned conversion.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#toUnsignedLong(byte)>
pub fn JByte::to_unsigned_long(x : Byte) -> Int64 {
  let args = m_j_byte__to_unsigned_long.borrow_args(1)
  args.set_byte(0, x)
  let value = m_j_byte__to_unsigned_long.invoke_static_i64(args)
  m_j_byte__to_unsigned_long.release_args()
  value
}

///|
let m_j_byte__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Byte;", true,
)

///|
/// Returns a `Byte` object holding the value given by the specified `String`.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#valueOf(java.lang.String)>
pub fn JByte::value_of(name : String) -> JByte {
  let args = m_j_byte__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_j_byte__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_j_byte__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JByte::from_jobject(obj)
  }
}

///|
let m_j_byte__value_of_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"valueOf", b"(B)Ljava/lang/Byte;", true,
)

///|
/// Returns a `Byte` instance representing the specified `byte` value.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#valueOf(byte)>
pub fn JByte::value_of_byte(b : Byte) -> JByte {
  let args = m_j_byte__value_of_byte.borrow_args(1)
  args.set_byte(0, b)
  let value = m_j_byte__value_of_byte.invoke_static_obj(args)
  m_j_byte__value_of_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JByte::from_jobject(obj)
  }
}

///|
let m_j_byte__value_of_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Byte", b"valueOf", b"(Ljava/lang/String;I)Ljava/lang/Byte;", true,
)

///|
/// Returns a `Byte` object holding the value extracted from the specified `String` when parsed with the radix given by the second argument.
/// Docs: <https://developer.android.com/reference/java/lang/Byte#valueOf(java.lang.String,%20int)>
pub fn JByte::value_of_int(s : String, radix : Int32) -> JByte {
  let args = m_j_byte__value_of_int.borrow_args(2)
  args.set_string(0, s)
  args.set_i32(1, radix)
  let value = m_j_byte__value_of_int.invoke_static_obj(args)
  args.drop_locals()
  m_j_byte__value_of_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      JByte::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JByte::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JByte::cast(obj : T) -> JByte? {
  @JniRuntime.cast(obj.as_jobject())
}
