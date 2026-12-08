///|
/// signature: Ljava/lang/Enum<Landroid/text/method/TextKeyListener$Capitalize;>;
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize>
/// java: android.text.method.TextKeyListener$Capitalize
pub struct TextKeyListener_Capitalize(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextKeyListener_Capitalize with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextKeyListener_Capitalize with fn from_jobject(
  obj,
) {
  TextKeyListener_Capitalize(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextKeyListener_Capitalize with fn static_class_name() {
  Some(b"android/text/method/TextKeyListener$Capitalize")
}

///|
pub impl Eq for TextKeyListener_Capitalize with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextKeyListener_Capitalize with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextKeyListener_Capitalize with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextKeyListener_Capitalize with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextKeyListener_Capitalize with Eq::{equal, not_equal}

///|
pub extend TextKeyListener_Capitalize with Hash::{hash_combine, hash}

///|
pub extend TextKeyListener_Capitalize with Show::{output, to_string}

///|
pub impl @debug.Debug for TextKeyListener_Capitalize with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextKeyListener_Capitalize",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextKeyListener_Capitalize with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextKeyListener_Capitalize {
  fn as_text_key_listener_capitalize(Self) -> TextKeyListener_Capitalize
}

///|
pub impl IsTextKeyListener_Capitalize for TextKeyListener_Capitalize with fn as_text_key_listener_capitalize(
  self,
) {
  self
}

///|
pub extend TextKeyListener_Capitalize with IsTextKeyListener_Capitalize::{
  as_text_key_listener_capitalize,
}

///|
pub impl @JavaIo.IsSerializable for TextKeyListener_Capitalize with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TextKeyListener_Capitalize with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for TextKeyListener_Capitalize with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TextKeyListener_Capitalize with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for TextKeyListener_Capitalize with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TextKeyListener_Capitalize with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TextKeyListener_Capitalize with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextKeyListener_Capitalize with @JavaLang.IsObject::{as_object}

///|
let f_text_key_listener_capitalize__characters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"CHARACTERS", b"Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#CHARACTERS>
pub fn TextKeyListener_Capitalize::get_characters() -> TextKeyListener_Capitalize {
  match f_text_key_listener_capitalize__characters.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextKeyListener_Capitalize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextKeyListener_Capitalize::from_jobject(obj)
  }
}

///|
let f_text_key_listener_capitalize__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"NONE", b"Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#NONE>
pub fn TextKeyListener_Capitalize::get_none() -> TextKeyListener_Capitalize {
  match f_text_key_listener_capitalize__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextKeyListener_Capitalize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextKeyListener_Capitalize::from_jobject(obj)
  }
}

///|
let f_text_key_listener_capitalize__sentences : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"SENTENCES", b"Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#SENTENCES>
pub fn TextKeyListener_Capitalize::get_sentences() -> TextKeyListener_Capitalize {
  match f_text_key_listener_capitalize__sentences.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextKeyListener_Capitalize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextKeyListener_Capitalize::from_jobject(obj)
  }
}

///|
let f_text_key_listener_capitalize__words : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"WORDS", b"Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#WORDS>
pub fn TextKeyListener_Capitalize::get_words() -> TextKeyListener_Capitalize {
  match f_text_key_listener_capitalize__words.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TextKeyListener_Capitalize::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextKeyListener_Capitalize::from_jobject(obj)
  }
}

///|
let m_text_key_listener_capitalize__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"valueOf", b"(Ljava/lang/String;)Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#valueOf(java.lang.String)>
pub fn TextKeyListener_Capitalize::value_of(
  name : String,
) -> TextKeyListener_Capitalize? {
  let args = m_text_key_listener_capitalize__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_text_key_listener_capitalize__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_text_key_listener_capitalize__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TextKeyListener_Capitalize::from_jobject(obj))
  }
}

///|
let m_text_key_listener_capitalize__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener$Capitalize", b"values", b"()[Landroid/text/method/TextKeyListener$Capitalize;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener.Capitalize#values()>
pub fn TextKeyListener_Capitalize::values() -> @JniRuntime.JObjectArray[
  TextKeyListener_Capitalize,
]? {
  let value = m_text_key_listener_capitalize__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextKeyListener_Capitalize::cast(
  obj : T,
) -> TextKeyListener_Capitalize? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TextKeyListener_Capitalize::name(
  self : TextKeyListener_Capitalize,
) -> String {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TextKeyListener_Capitalize::ordinal(
  self : TextKeyListener_Capitalize,
) -> Int32 {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TextKeyListener_Capitalize::to_string_(
  self : TextKeyListener_Capitalize,
) -> String {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TextKeyListener_Capitalize::equals(
  self : TextKeyListener_Capitalize,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TextKeyListener_Capitalize::hash_code(
  self : TextKeyListener_Capitalize,
) -> Int32 {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TextKeyListener_Capitalize::clone(
  self : TextKeyListener_Capitalize,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTextKeyListener_Capitalize] TextKeyListener_Capitalize::compare_to(
  self : TextKeyListener_Capitalize,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_text_key_listener_capitalize())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TextKeyListener_Capitalize::declaring_class(
  self : TextKeyListener_Capitalize,
) -> @JavaLang.Class[TextKeyListener_Capitalize] {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TextKeyListener_Capitalize::finalize(
  self : TextKeyListener_Capitalize,
) -> Unit {
  let super_ : @JavaLang.Enum[TextKeyListener_Capitalize] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
