///|
/// signature: Ljava/lang/Enum<Ljava/security/KeyRep$Type;>;
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type>
/// java: java.security.KeyRep$Type
pub struct KeyRep_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyRep_Type with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyRep_Type with fn from_jobject(obj) {
  KeyRep_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyRep_Type with fn static_class_name() {
  Some(b"java/security/KeyRep$Type")
}

///|
pub impl Eq for KeyRep_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyRep_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyRep_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyRep_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyRep_Type with Eq::{equal, not_equal}

///|
pub extend KeyRep_Type with Hash::{hash_combine, hash}

///|
pub extend KeyRep_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyRep_Type with fn to_repr(self) {
  @debug.Repr::opaque_("KeyRep_Type", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyRep_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyRep_Type {
  fn as_key_rep_type(Self) -> KeyRep_Type
}

///|
pub impl IsKeyRep_Type for KeyRep_Type with fn as_key_rep_type(self) {
  self
}

///|
pub extend KeyRep_Type with IsKeyRep_Type::{as_key_rep_type}

///|
pub fn KeyRep_Type::as_serializable(self : KeyRep_Type) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyRep_Type::as_comparable(self : KeyRep_Type) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyRep_Type::as_enum(self : KeyRep_Type) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn KeyRep_Type::as_object(self : KeyRep_Type) -> @JniRuntime.JObject {
  self.0
}

///|
let f_key_rep_type__private : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/KeyRep$Type", b"PRIVATE", b"Ljava/security/KeyRep$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type#PRIVATE>
pub fn KeyRep_Type::get_private() -> KeyRep_Type {
  match f_key_rep_type__private.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      KeyRep_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyRep_Type::from_jobject(obj)
  }
}

///|
let f_key_rep_type__public : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/KeyRep$Type", b"PUBLIC", b"Ljava/security/KeyRep$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type#PUBLIC>
pub fn KeyRep_Type::get_public() -> KeyRep_Type {
  match f_key_rep_type__public.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      KeyRep_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyRep_Type::from_jobject(obj)
  }
}

///|
let f_key_rep_type__secret : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/security/KeyRep$Type", b"SECRET", b"Ljava/security/KeyRep$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type#SECRET>
pub fn KeyRep_Type::get_secret() -> KeyRep_Type {
  match f_key_rep_type__secret.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      KeyRep_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => KeyRep_Type::from_jobject(obj)
  }
}

///|
let m_key_rep_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyRep$Type", b"valueOf", b"(Ljava/lang/String;)Ljava/security/KeyRep$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type#valueOf(java.lang.String)>
pub fn KeyRep_Type::value_of(name : String) -> KeyRep_Type? {
  let args = m_key_rep_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_key_rep_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_key_rep_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(KeyRep_Type::from_jobject(obj))
  }
}

///|
let m_key_rep_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/KeyRep$Type", b"values", b"()[Ljava/security/KeyRep$Type;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/KeyRep.Type#values()>
pub fn KeyRep_Type::values() -> @JniRuntime.JObjectArray[KeyRep_Type]? {
  let value = m_key_rep_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyRep_Type::cast(obj : T) -> KeyRep_Type? {
  @JniRuntime.cast(obj.as_jobject())
}
