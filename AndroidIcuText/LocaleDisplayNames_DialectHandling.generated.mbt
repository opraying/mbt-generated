///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/LocaleDisplayNames$DialectHandling;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.DialectHandling>
/// java: android.icu.text.LocaleDisplayNames$DialectHandling
pub struct LocaleDisplayNames_DialectHandling(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_DialectHandling with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_DialectHandling with fn from_jobject(
  obj,
) {
  LocaleDisplayNames_DialectHandling(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleDisplayNames_DialectHandling with fn static_class_name() {
  Some(b"android/icu/text/LocaleDisplayNames$DialectHandling")
}

///|
pub impl Eq for LocaleDisplayNames_DialectHandling with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleDisplayNames_DialectHandling with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleDisplayNames_DialectHandling with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleDisplayNames_DialectHandling with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleDisplayNames_DialectHandling with Eq::{equal, not_equal}

///|
pub extend LocaleDisplayNames_DialectHandling with Hash::{hash_combine, hash}

///|
pub extend LocaleDisplayNames_DialectHandling with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleDisplayNames_DialectHandling with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LocaleDisplayNames_DialectHandling",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleDisplayNames_DialectHandling with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleDisplayNames_DialectHandling {
  fn as_locale_display_names_dialect_handling(Self) -> LocaleDisplayNames_DialectHandling
}

///|
pub impl IsLocaleDisplayNames_DialectHandling for LocaleDisplayNames_DialectHandling with fn as_locale_display_names_dialect_handling(
  self,
) {
  self
}

///|
pub extend LocaleDisplayNames_DialectHandling with IsLocaleDisplayNames_DialectHandling::{
  as_locale_display_names_dialect_handling,
}

///|
pub impl @JavaIo.IsSerializable for LocaleDisplayNames_DialectHandling with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames_DialectHandling with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for LocaleDisplayNames_DialectHandling with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames_DialectHandling with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for LocaleDisplayNames_DialectHandling with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames_DialectHandling with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for LocaleDisplayNames_DialectHandling with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleDisplayNames_DialectHandling with @JavaLang.IsObject::{
  as_object,
}

///|
let f_locale_display_names_dialect_handling__dialect_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$DialectHandling", b"DIALECT_NAMES", b"Landroid/icu/text/LocaleDisplayNames$DialectHandling;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.DialectHandling#DIALECT_NAMES>
pub fn LocaleDisplayNames_DialectHandling::get_dialect_names() -> LocaleDisplayNames_DialectHandling {
  match
    f_locale_display_names_dialect_handling__dialect_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LocaleDisplayNames_DialectHandling::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LocaleDisplayNames_DialectHandling::from_jobject(obj)
  }
}

///|
let f_locale_display_names_dialect_handling__standard_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/LocaleDisplayNames$DialectHandling", b"STANDARD_NAMES", b"Landroid/icu/text/LocaleDisplayNames$DialectHandling;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.DialectHandling#STANDARD_NAMES>
pub fn LocaleDisplayNames_DialectHandling::get_standard_names() -> LocaleDisplayNames_DialectHandling {
  match
    f_locale_display_names_dialect_handling__standard_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      LocaleDisplayNames_DialectHandling::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LocaleDisplayNames_DialectHandling::from_jobject(obj)
  }
}

///|
let m_locale_display_names_dialect_handling__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$DialectHandling", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/LocaleDisplayNames$DialectHandling;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.DialectHandling#valueOf(java.lang.String)>
pub fn LocaleDisplayNames_DialectHandling::value_of(
  name : String,
) -> LocaleDisplayNames_DialectHandling? {
  let args = m_locale_display_names_dialect_handling__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_locale_display_names_dialect_handling__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_locale_display_names_dialect_handling__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(LocaleDisplayNames_DialectHandling::from_jobject(obj))
  }
}

///|
let m_locale_display_names_dialect_handling__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/LocaleDisplayNames$DialectHandling", b"values", b"()[Landroid/icu/text/LocaleDisplayNames$DialectHandling;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/LocaleDisplayNames.DialectHandling#values()>
pub fn LocaleDisplayNames_DialectHandling::values() -> @JniRuntime.JObjectArray[
  LocaleDisplayNames_DialectHandling,
]? {
  let value = m_locale_display_names_dialect_handling__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleDisplayNames_DialectHandling::cast(
  obj : T,
) -> LocaleDisplayNames_DialectHandling? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn LocaleDisplayNames_DialectHandling::name(
  self : LocaleDisplayNames_DialectHandling,
) -> String {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn LocaleDisplayNames_DialectHandling::ordinal(
  self : LocaleDisplayNames_DialectHandling,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn LocaleDisplayNames_DialectHandling::to_string_(
  self : LocaleDisplayNames_DialectHandling,
) -> String {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocaleDisplayNames_DialectHandling::equals(
  self : LocaleDisplayNames_DialectHandling,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn LocaleDisplayNames_DialectHandling::hash_code(
  self : LocaleDisplayNames_DialectHandling,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn LocaleDisplayNames_DialectHandling::clone(
  self : LocaleDisplayNames_DialectHandling,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLocaleDisplayNames_DialectHandling] LocaleDisplayNames_DialectHandling::compare_to(
  self : LocaleDisplayNames_DialectHandling,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_locale_display_names_dialect_handling())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn LocaleDisplayNames_DialectHandling::declaring_class(
  self : LocaleDisplayNames_DialectHandling,
) -> @JavaLang.Class[LocaleDisplayNames_DialectHandling] {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn LocaleDisplayNames_DialectHandling::finalize(
  self : LocaleDisplayNames_DialectHandling,
) -> Unit {
  let super_ : @JavaLang.Enum[LocaleDisplayNames_DialectHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
