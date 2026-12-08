///|
/// Enum for specifying the type defined in ISO 3166.
/// signature: Ljava/lang/Enum<Ljava/util/Locale$IsoCountryCode;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode>
/// java: java.util.Locale$IsoCountryCode
pub struct Locale_IsoCountryCode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale_IsoCountryCode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale_IsoCountryCode with fn from_jobject(
  obj,
) {
  Locale_IsoCountryCode(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale_IsoCountryCode with fn static_class_name() {
  Some(b"java/util/Locale$IsoCountryCode")
}

///|
pub impl Eq for Locale_IsoCountryCode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale_IsoCountryCode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale_IsoCountryCode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale_IsoCountryCode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale_IsoCountryCode with Eq::{equal, not_equal}

///|
pub extend Locale_IsoCountryCode with Hash::{hash_combine, hash}

///|
pub extend Locale_IsoCountryCode with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale_IsoCountryCode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Locale_IsoCountryCode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Locale_IsoCountryCode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale_IsoCountryCode {
  fn as_locale_iso_country_code(Self) -> Locale_IsoCountryCode
}

///|
pub impl IsLocale_IsoCountryCode for Locale_IsoCountryCode with fn as_locale_iso_country_code(
  self,
) {
  self
}

///|
pub extend Locale_IsoCountryCode with IsLocale_IsoCountryCode::{
  as_locale_iso_country_code,
}

///|
pub impl @JavaIo.IsSerializable for Locale_IsoCountryCode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Locale_IsoCountryCode with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Locale_IsoCountryCode with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Locale_IsoCountryCode with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Locale_IsoCountryCode with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Locale_IsoCountryCode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Locale_IsoCountryCode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale_IsoCountryCode with @JavaLang.IsObject::{as_object}

///|
let f_locale_iso_country_code__part1_alpha2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$IsoCountryCode", b"PART1_ALPHA2", b"Ljava/util/Locale$IsoCountryCode;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode#PART1_ALPHA2>
pub fn Locale_IsoCountryCode::get_part1_alpha2() -> Locale_IsoCountryCode raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_locale_iso_country_code__part1_alpha2.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_IsoCountryCode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_IsoCountryCode::from_jobject(obj)
  }
}

///|
pub fn Locale_IsoCountryCode::part1_alpha2_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_locale_iso_country_code__part1_alpha3 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$IsoCountryCode", b"PART1_ALPHA3", b"Ljava/util/Locale$IsoCountryCode;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode#PART1_ALPHA3>
pub fn Locale_IsoCountryCode::get_part1_alpha3() -> Locale_IsoCountryCode raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_locale_iso_country_code__part1_alpha3.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_IsoCountryCode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_IsoCountryCode::from_jobject(obj)
  }
}

///|
pub fn Locale_IsoCountryCode::part1_alpha3_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_locale_iso_country_code__part3 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$IsoCountryCode", b"PART3", b"Ljava/util/Locale$IsoCountryCode;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode#PART3>
pub fn Locale_IsoCountryCode::get_part3() -> Locale_IsoCountryCode raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_locale_iso_country_code__part3.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_IsoCountryCode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_IsoCountryCode::from_jobject(obj)
  }
}

///|
pub fn Locale_IsoCountryCode::part3_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_iso_country_code__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$IsoCountryCode", b"valueOf", b"(Ljava/lang/String;)Ljava/util/Locale$IsoCountryCode;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode#valueOf(java.lang.String)>
pub fn Locale_IsoCountryCode::value_of(
  name : String,
) -> Locale_IsoCountryCode? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_locale_iso_country_code__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_locale_iso_country_code__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_locale_iso_country_code__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Locale_IsoCountryCode::from_jobject(obj))
  }
}

///|
pub fn Locale_IsoCountryCode::value_of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_iso_country_code__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$IsoCountryCode", b"values", b"()[Ljava/util/Locale$IsoCountryCode;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Locale.IsoCountryCode#values()>
pub fn Locale_IsoCountryCode::values() -> @JniRuntime.JObjectArray[
  Locale_IsoCountryCode,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_locale_iso_country_code__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn Locale_IsoCountryCode::values_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale_IsoCountryCode::cast(
  obj : T,
) -> Locale_IsoCountryCode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Locale_IsoCountryCode::name(self : Locale_IsoCountryCode) -> String {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Locale_IsoCountryCode::ordinal(self : Locale_IsoCountryCode) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Locale_IsoCountryCode::to_string_(
  self : Locale_IsoCountryCode,
) -> String {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Locale_IsoCountryCode::equals(
  self : Locale_IsoCountryCode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Locale_IsoCountryCode::hash_code(self : Locale_IsoCountryCode) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Locale_IsoCountryCode::clone(
  self : Locale_IsoCountryCode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLocale_IsoCountryCode] Locale_IsoCountryCode::compare_to(
  self : Locale_IsoCountryCode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_locale_iso_country_code())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Locale_IsoCountryCode::declaring_class(
  self : Locale_IsoCountryCode,
) -> @JavaLang.Class[Locale_IsoCountryCode] {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Locale_IsoCountryCode::finalize(self : Locale_IsoCountryCode) -> Unit {
  let super_ : @JavaLang.Enum[Locale_IsoCountryCode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
