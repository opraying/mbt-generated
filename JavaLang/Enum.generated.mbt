///|
/// This is the common base class of all Java language enumeration classes.
/// signature: <E:Ljava/lang/Enum<TE;>;>Ljava/lang/Object;Ljava/lang/Comparable<TE;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/lang/Enum>
/// java: java.lang.Enum
pub struct Enum[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Enum[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Enum[E] with fn from_jobject(obj) {
  Enum(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Enum[E] with fn static_class_name() {
  Some(b"java/lang/Enum")
}

///|
pub impl[E] Eq for Enum[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Enum[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Enum[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Enum with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Enum with Eq::{equal, not_equal}

///|
pub extend Enum with Hash::{hash_combine, hash}

///|
pub extend Enum with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Enum[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Enum", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Enum with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnum {
  fn as_enum(Self) -> Enum[@JniRuntime.JObject]
}

///|
pub impl[E] IsEnum for Enum[E] with fn as_enum(self) {
  Enum::from_jobject(self.0)
}

///|
pub extend Enum with IsEnum::{as_enum}

///|
pub fn[E] Enum::as_serializable(self : Enum[E]) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl[E] IsComparable for Enum[E] with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Enum with IsComparable::{as_comparable}

///|
pub impl[E] IsObject for Enum[E] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Enum with IsObject::{as_object}

///|
let m_enum__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn[E] Enum::clone(self : Enum[E]) -> Object raise @JniRuntime.JniError {
  let value = m_enum__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Object::from_jobject(obj)
  }
}

///|
let m_enum__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"compareTo", b"(Ljava/lang/Enum;)I", false,
)

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[E : @JniRuntime.JavaObject] Enum::compare_to(
  self : Enum[E],
  o : E,
) -> Int32 {
  let value = m_enum__compare_to.invoke_i32_obj(self.0, o.as_jobject())
  value
}

///|
let m_enum__declaring_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"getDeclaringClass", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn[E] Enum::declaring_class(self : Enum[E]) -> Class[E] {
  let value = m_enum__declaring_class.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Class::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Class::from_jobject(obj)
  }
}

///|
let m_enum__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[E, T : IsObject] Enum::equals(self : Enum[E], other : T?) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_enum__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_enum__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"finalize", b"()V", false,
)

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn[E] Enum::finalize(self : Enum[E]) -> Unit {
  m_enum__finalize.invoke_void_0(self.0)
}

///|
let m_enum__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"hashCode", b"()I", false,
)

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn[E] Enum::hash_code(self : Enum[E]) -> Int32 {
  let value = m_enum__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_enum__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn[E] Enum::name(self : Enum[E]) -> String {
  let value = m_enum__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_enum__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Sole constructor. Programmers cannot invoke this constructor.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#Enum(java.lang.String,%20int)>
pub fn[E] Enum::new(name : String, ordinal : Int32) -> Enum[E] {
  let args = m_enum__new.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, ordinal)
  let made = m_enum__new.invoke_new(args)
  args.drop_locals()
  m_enum__new.release_args()
  match made {
    Some(obj) => Enum::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Enum::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_enum__ordinal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"ordinal", b"()I", false,
)

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn[E] Enum::ordinal(self : Enum[E]) -> Int32 {
  let value = m_enum__ordinal.invoke_i32_0(self.0)
  value
}

///|
let m_enum__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn[E] Enum::to_string_(self : Enum[E]) -> String {
  let value = m_enum__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_enum__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Enum", b"valueOf", b"(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;",
  true,
)

///|
/// Returns the enum constant of the specified enum class with the specified name.
/// signature: <T:Ljava/lang/Enum<TT;>;>(Ljava/lang/Class<TT;>;Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#valueOf(java.lang.Class,%20java.lang.String)>
pub fn[T : @JniRuntime.JavaObject] Enum::value_of(
  enum_class : Class[T],
  name : String,
) -> T {
  let args = m_enum__value_of.borrow_args(2)
  let held0 = enum_class.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_enum__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_enum__value_of.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Enum::cast(obj : T) -> Enum[E]? {
  @JniRuntime.cast(obj.as_jobject())
}
