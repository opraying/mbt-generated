///|
/// The Boolean class wraps a value of the primitive type `boolean` in an object.
/// signature: Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Comparable<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/lang/Boolean>
/// java: java.lang.Boolean
pub struct Boolean(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Boolean with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Boolean with fn from_jobject(obj) {
  Boolean(obj)
}

///|
pub impl @JniRuntime.JavaObject for Boolean with fn static_class_name() {
  Some(b"java/lang/Boolean")
}

///|
pub impl Eq for Boolean with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Boolean with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Boolean with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Boolean with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Boolean with Eq::{equal, not_equal}

///|
pub extend Boolean with Hash::{hash_combine, hash}

///|
pub extend Boolean with Show::{output, to_string}

///|
pub impl @debug.Debug for Boolean with fn to_repr(self) {
  @debug.Repr::opaque_("Boolean", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Boolean with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoolean {
  fn as_boolean(Self) -> Boolean
}

///|
pub impl IsBoolean for Boolean with fn as_boolean(self) {
  self
}

///|
pub extend Boolean with IsBoolean::{as_boolean}

///|
pub fn Boolean::as_serializable(self : Boolean) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsComparable for Boolean with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Boolean with IsComparable::{as_comparable}

///|
pub impl IsObject for Boolean with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Boolean with IsObject::{as_object}

///|
let f_boolean__false : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Boolean", b"FALSE", b"Ljava/lang/Boolean;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#FALSE>
pub fn Boolean::get_false() -> Boolean? {
  match f_boolean__false.get_static_obj() {
    None => None
    Some(obj) => Some(Boolean::from_jobject(obj))
  }
}

///|
let f_boolean__true : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Boolean", b"TRUE", b"Ljava/lang/Boolean;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#TRUE>
pub fn Boolean::get_true() -> Boolean? {
  match f_boolean__true.get_static_obj() {
    None => None
    Some(obj) => Some(Boolean::from_jobject(obj))
  }
}

///|
let f_boolean__type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/lang/Boolean", b"TYPE", b"Ljava/lang/Class;", true,
)

///|
/// signature: Ljava/lang/Class<Ljava/lang/Boolean;>;
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#TYPE>
pub fn Boolean::get_type() -> Class[@JniRuntime.JObject]? {
  match f_boolean__type.get_static_obj() {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_boolean__boolean_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"booleanValue", b"()Z", false,
)

///|
/// Returns the value of this `Boolean` object as a boolean primitive.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#booleanValue()>
pub fn Boolean::boolean_value(self : Boolean) -> Bool {
  let value = m_boolean__boolean_value.invoke_bool_0(self.0)
  value
}

///|
let m_boolean__compare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"compare", b"(ZZ)I", true,
)

///|
/// Compares two `boolean` values.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#compare(boolean,%20boolean)>
pub fn Boolean::compare(x : Bool, y : Bool) -> Int32 {
  let args = m_boolean__compare.borrow_args(2)
  args.set_bool(0, x)
  args.set_bool(1, y)
  let value = m_boolean__compare.invoke_static_i32(args)
  m_boolean__compare.release_args()
  value
}

///|
let m_boolean__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"compareTo", b"(Ljava/lang/Boolean;)I", false,
)

///|
/// Compares this `Boolean` instance with another.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#compareTo(java.lang.Boolean)>
pub fn[T : IsBoolean] Boolean::compare_to(self : Boolean, b : T) -> Int32 {
  let value = m_boolean__compare_to.invoke_i32_obj(
    self.0,
    b.as_boolean().as_jobject(),
  )
  value
}

///|
let m_boolean__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns `true` if and only if the argument is not `null` and is a `Boolean` object that represents the same `boolean` value as this object.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#equals(java.lang.Object)>
pub fn[T : IsObject] Boolean::equals(self : Boolean, obj : T?) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_boolean__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_boolean__get_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"getBoolean", b"(Ljava/lang/String;)Z", true,
)

///|
/// Returns `true` if and only if the system property named by the argument exists and is equal to, ignoring case, the string `"true"`.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#getBoolean(java.lang.String)>
pub fn Boolean::get_boolean(name : String) -> Bool {
  let args = m_boolean__get_boolean.borrow_args(1)
  args.set_string(0, name)
  let value = m_boolean__get_boolean.invoke_static_bool(args)
  args.drop_locals()
  m_boolean__get_boolean.release_args()
  value
}

///|
let m_boolean__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this `Boolean` object.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#hashCode()>
pub fn Boolean::hash_code(self : Boolean) -> Int32 {
  let value = m_boolean__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_boolean__hash_code_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"hashCode", b"(Z)I", true,
)

///|
/// Returns a hash code for a `boolean` value; compatible with `Boolean.hashCode()`.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#hashCode(boolean)>
pub fn Boolean::hash_code_bool(value : Bool) -> Int32 {
  let args = m_boolean__hash_code_bool.borrow_args(1)
  args.set_bool(0, value)
  let value = m_boolean__hash_code_bool.invoke_static_i32(args)
  m_boolean__hash_code_bool.release_args()
  value
}

///|
let m_boolean__logical_and : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"logicalAnd", b"(ZZ)Z", true,
)

///|
/// Returns the result of applying the logical AND operator to the specified `boolean` operands.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#logicalAnd(boolean,%20boolean)>
pub fn Boolean::logical_and(a : Bool, b : Bool) -> Bool {
  let args = m_boolean__logical_and.borrow_args(2)
  args.set_bool(0, a)
  args.set_bool(1, b)
  let value = m_boolean__logical_and.invoke_static_bool(args)
  m_boolean__logical_and.release_args()
  value
}

///|
let m_boolean__logical_or : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"logicalOr", b"(ZZ)Z", true,
)

///|
/// Returns the result of applying the logical OR operator to the specified `boolean` operands.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#logicalOr(boolean,%20boolean)>
pub fn Boolean::logical_or(a : Bool, b : Bool) -> Bool {
  let args = m_boolean__logical_or.borrow_args(2)
  args.set_bool(0, a)
  args.set_bool(1, b)
  let value = m_boolean__logical_or.invoke_static_bool(args)
  m_boolean__logical_or.release_args()
  value
}

///|
let m_boolean__logical_xor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"logicalXor", b"(ZZ)Z", true,
)

///|
/// Returns the result of applying the logical XOR operator to the specified `boolean` operands.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#logicalXor(boolean,%20boolean)>
pub fn Boolean::logical_xor(a : Bool, b : Bool) -> Bool {
  let args = m_boolean__logical_xor.borrow_args(2)
  args.set_bool(0, a)
  args.set_bool(1, b)
  let value = m_boolean__logical_xor.invoke_static_bool(args)
  m_boolean__logical_xor.release_args()
  value
}

///|
let m_boolean__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Allocates a `Boolean` object representing the value `true` if the string argument is not `null` and is equal, ignoring case, to the string `"true"`.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#Boolean(java.lang.String)>
pub fn Boolean::new(s : String?) -> Boolean {
  let args = m_boolean__new.borrow_args(1)
  args.set_string_opt(0, s)
  let made = m_boolean__new.invoke_new(args)
  args.drop_locals()
  m_boolean__new.release_args()
  match made {
    Some(obj) => Boolean::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Boolean::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_boolean__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"<init>", b"(Z)V", false,
)

///|
/// Allocates a `Boolean` object representing the `value` argument.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#Boolean(boolean)>
pub fn Boolean::new_bool(value : Bool) -> Boolean {
  let args = m_boolean__new_bool.borrow_args(1)
  args.set_bool(0, value)
  let made = m_boolean__new_bool.invoke_new(args)
  m_boolean__new_bool.release_args()
  match made {
    Some(obj) => Boolean::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Boolean::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_boolean__parse_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"parseBoolean", b"(Ljava/lang/String;)Z", true,
)

///|
/// Parses the string argument as a boolean.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#parseBoolean(java.lang.String)>
pub fn Boolean::parse_boolean(s : String?) -> Bool {
  let args = m_boolean__parse_boolean.borrow_args(1)
  args.set_string_opt(0, s)
  let value = m_boolean__parse_boolean.invoke_static_bool(args)
  args.drop_locals()
  m_boolean__parse_boolean.release_args()
  value
}

///|
let m_boolean__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a `String` object representing this Boolean's value.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#toString()>
pub fn Boolean::to_string_(self : Boolean) -> String {
  let value = m_boolean__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_boolean__to_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"toString", b"(Z)Ljava/lang/String;", true,
)

///|
/// Returns a `String` object representing the specified boolean.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#toString(boolean)>
pub fn Boolean::to_string_bool(b : Bool) -> String {
  let args = m_boolean__to_string_bool.borrow_args(1)
  args.set_bool(0, b)
  let value = m_boolean__to_string_bool.invoke_static_string(args)
  m_boolean__to_string_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_boolean__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"valueOf", b"(Ljava/lang/String;)Ljava/lang/Boolean;", true,
)

///|
/// Returns a `Boolean` with a value represented by the specified string.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#valueOf(java.lang.String)>
pub fn Boolean::value_of(name : String?) -> Boolean {
  let args = m_boolean__value_of.borrow_args(1)
  args.set_string_opt(0, name)
  let value = m_boolean__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_boolean__value_of.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Boolean::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Boolean::from_jobject(obj)
  }
}

///|
let m_boolean__value_of_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Boolean", b"valueOf", b"(Z)Ljava/lang/Boolean;", true,
)

///|
/// Returns a `Boolean` instance representing the specified `boolean` value.
/// Docs: <https://developer.android.com/reference/java/lang/Boolean#valueOf(boolean)>
pub fn Boolean::value_of_bool(b : Bool) -> Boolean {
  let args = m_boolean__value_of_bool.borrow_args(1)
  args.set_bool(0, b)
  let value = m_boolean__value_of_bool.invoke_static_obj(args)
  m_boolean__value_of_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Boolean::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Boolean::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Boolean::cast(obj : T) -> Boolean? {
  @JniRuntime.cast(obj.as_jobject())
}
