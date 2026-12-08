///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayContext$Type;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type>
/// java: android.icu.text.DisplayContext$Type
pub struct DisplayContext_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayContext_Type with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayContext_Type with fn from_jobject(
  obj,
) {
  DisplayContext_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayContext_Type with fn static_class_name() {
  Some(b"android/icu/text/DisplayContext$Type")
}

///|
pub impl Eq for DisplayContext_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayContext_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayContext_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayContext_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayContext_Type with Eq::{equal, not_equal}

///|
pub extend DisplayContext_Type with Hash::{hash_combine, hash}

///|
pub extend DisplayContext_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayContext_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayContext_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayContext_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayContext_Type {
  fn as_display_context_type(Self) -> DisplayContext_Type
}

///|
pub impl IsDisplayContext_Type for DisplayContext_Type with fn as_display_context_type(
  self,
) {
  self
}

///|
pub extend DisplayContext_Type with IsDisplayContext_Type::{
  as_display_context_type,
}

///|
pub impl @JavaIo.IsSerializable for DisplayContext_Type with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayContext_Type with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for DisplayContext_Type with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayContext_Type with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DisplayContext_Type with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayContext_Type with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayContext_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayContext_Type with @JavaLang.IsObject::{as_object}

///|
let f_display_context_type__capitalization : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext$Type", b"CAPITALIZATION", b"Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#CAPITALIZATION>
pub fn DisplayContext_Type::get_capitalization() -> DisplayContext_Type {
  match f_display_context_type__capitalization.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext_Type::from_jobject(obj)
  }
}

///|
let f_display_context_type__dialect_handling : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext$Type", b"DIALECT_HANDLING", b"Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#DIALECT_HANDLING>
pub fn DisplayContext_Type::get_dialect_handling() -> DisplayContext_Type {
  match f_display_context_type__dialect_handling.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext_Type::from_jobject(obj)
  }
}

///|
let f_display_context_type__display_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext$Type", b"DISPLAY_LENGTH", b"Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#DISPLAY_LENGTH>
pub fn DisplayContext_Type::get_display_length() -> DisplayContext_Type {
  match f_display_context_type__display_length.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext_Type::from_jobject(obj)
  }
}

///|
let f_display_context_type__substitute_handling : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext$Type", b"SUBSTITUTE_HANDLING", b"Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#SUBSTITUTE_HANDLING>
pub fn DisplayContext_Type::get_substitute_handling() -> DisplayContext_Type raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_display_context_type__substitute_handling.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext_Type::from_jobject(obj)
  }
}

///|
pub fn DisplayContext_Type::substitute_handling_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_context_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext$Type", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#valueOf(java.lang.String)>
pub fn DisplayContext_Type::value_of(name : String) -> DisplayContext_Type? {
  let args = m_display_context_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_context_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_context_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayContext_Type::from_jobject(obj))
  }
}

///|
let m_display_context_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext$Type", b"values", b"()[Landroid/icu/text/DisplayContext$Type;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext.Type#values()>
pub fn DisplayContext_Type::values() -> @JniRuntime.JObjectArray[
  DisplayContext_Type,
]? {
  let value = m_display_context_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayContext_Type::cast(
  obj : T,
) -> DisplayContext_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayContext_Type::name(self : DisplayContext_Type) -> String {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayContext_Type::ordinal(self : DisplayContext_Type) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayContext_Type::to_string_(self : DisplayContext_Type) -> String {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayContext_Type::equals(
  self : DisplayContext_Type,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayContext_Type::hash_code(self : DisplayContext_Type) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayContext_Type::clone(
  self : DisplayContext_Type,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayContext_Type] DisplayContext_Type::compare_to(
  self : DisplayContext_Type,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_context_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayContext_Type::declaring_class(
  self : DisplayContext_Type,
) -> @JavaLang.Class[DisplayContext_Type] {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayContext_Type::finalize(self : DisplayContext_Type) -> Unit {
  let super_ : @JavaLang.Enum[DisplayContext_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
