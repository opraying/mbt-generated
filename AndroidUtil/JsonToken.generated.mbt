///|
/// A structure, name or value type in a JSON-encoded string.
/// signature: Ljava/lang/Enum<Landroid/util/JsonToken;>;
/// Docs: <https://developer.android.com/reference/android/util/JsonToken>
/// java: android.util.JsonToken
pub struct JsonToken(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JsonToken with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JsonToken with fn from_jobject(obj) {
  JsonToken(obj)
}

///|
pub impl @JniRuntime.JavaObject for JsonToken with fn static_class_name() {
  Some(b"android/util/JsonToken")
}

///|
pub impl Eq for JsonToken with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JsonToken with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JsonToken with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JsonToken with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JsonToken with Eq::{equal, not_equal}

///|
pub extend JsonToken with Hash::{hash_combine, hash}

///|
pub extend JsonToken with Show::{output, to_string}

///|
pub impl @debug.Debug for JsonToken with fn to_repr(self) {
  @debug.Repr::opaque_("JsonToken", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend JsonToken with @debug.Debug::{to_repr}

///|
pub(open) trait IsJsonToken {
  fn as_json_token(Self) -> JsonToken
}

///|
pub impl IsJsonToken for JsonToken with fn as_json_token(self) {
  self
}

///|
pub extend JsonToken with IsJsonToken::{as_json_token}

///|
pub impl @JavaIo.IsSerializable for JsonToken with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend JsonToken with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for JsonToken with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend JsonToken with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for JsonToken with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend JsonToken with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for JsonToken with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JsonToken with @JavaLang.IsObject::{as_object}

///|
let f_json_token__begin_array : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"BEGIN_ARRAY", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#BEGIN_ARRAY>
pub fn JsonToken::get_begin_array() -> JsonToken {
  match f_json_token__begin_array.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__begin_object : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"BEGIN_OBJECT", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#BEGIN_OBJECT>
pub fn JsonToken::get_begin_object() -> JsonToken {
  match f_json_token__begin_object.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__boolean : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"BOOLEAN", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#BOOLEAN>
pub fn JsonToken::get_boolean() -> JsonToken {
  match f_json_token__boolean.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__end_array : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"END_ARRAY", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#END_ARRAY>
pub fn JsonToken::get_end_array() -> JsonToken {
  match f_json_token__end_array.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__end_document : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"END_DOCUMENT", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#END_DOCUMENT>
pub fn JsonToken::get_end_document() -> JsonToken {
  match f_json_token__end_document.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__end_object : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"END_OBJECT", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#END_OBJECT>
pub fn JsonToken::get_end_object() -> JsonToken {
  match f_json_token__end_object.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__name : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"NAME", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#NAME>
pub fn JsonToken::get_name() -> JsonToken {
  match f_json_token__name.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__null : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"NULL", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#NULL>
pub fn JsonToken::get_null() -> JsonToken {
  match f_json_token__null.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__number : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"NUMBER", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#NUMBER>
pub fn JsonToken::get_number() -> JsonToken {
  match f_json_token__number.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let f_json_token__string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/JsonToken", b"STRING", b"Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#STRING>
pub fn JsonToken::get_string() -> JsonToken {
  match f_json_token__string.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      JsonToken::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JsonToken::from_jobject(obj)
  }
}

///|
let m_json_token__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonToken", b"valueOf", b"(Ljava/lang/String;)Landroid/util/JsonToken;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#valueOf(java.lang.String)>
pub fn JsonToken::value_of(name : String) -> JsonToken? {
  let args = m_json_token__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_json_token__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_json_token__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(JsonToken::from_jobject(obj))
  }
}

///|
let m_json_token__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/JsonToken", b"values", b"()[Landroid/util/JsonToken;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/JsonToken#values()>
pub fn JsonToken::values() -> @JniRuntime.JObjectArray[JsonToken]? {
  let value = m_json_token__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JsonToken::cast(obj : T) -> JsonToken? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn JsonToken::name(self : JsonToken) -> String {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn JsonToken::ordinal(self : JsonToken) -> Int32 {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn JsonToken::to_string_(self : JsonToken) -> String {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JsonToken::equals(
  self : JsonToken,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn JsonToken::hash_code(self : JsonToken) -> Int32 {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn JsonToken::clone(
  self : JsonToken,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsJsonToken] JsonToken::compare_to(self : JsonToken, o : T) -> Int32 {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(o.as_json_token())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn JsonToken::declaring_class(
  self : JsonToken,
) -> @JavaLang.Class[JsonToken] {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn JsonToken::finalize(self : JsonToken) -> Unit {
  let super_ : @JavaLang.Enum[JsonToken] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
