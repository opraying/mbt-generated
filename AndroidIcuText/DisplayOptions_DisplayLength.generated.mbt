///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$DisplayLength;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength>
/// java: android.icu.text.DisplayOptions$DisplayLength
pub struct DisplayOptions_DisplayLength(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_DisplayLength with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_DisplayLength with fn from_jobject(
  obj,
) {
  DisplayOptions_DisplayLength(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_DisplayLength with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$DisplayLength")
}

///|
pub impl Eq for DisplayOptions_DisplayLength with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_DisplayLength with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_DisplayLength with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_DisplayLength with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_DisplayLength with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_DisplayLength with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_DisplayLength with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_DisplayLength with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_DisplayLength",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_DisplayLength with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_DisplayLength {
  fn as_display_options_display_length(Self) -> DisplayOptions_DisplayLength
}

///|
pub impl IsDisplayOptions_DisplayLength for DisplayOptions_DisplayLength with fn as_display_options_display_length(
  self,
) {
  self
}

///|
pub extend DisplayOptions_DisplayLength with IsDisplayOptions_DisplayLength::{
  as_display_options_display_length,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_DisplayLength with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_DisplayLength with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_DisplayLength with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_DisplayLength with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_DisplayLength with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_DisplayLength with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_DisplayLength with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_DisplayLength with @JavaLang.IsObject::{as_object}

///|
let f_display_options_display_length__length_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"LENGTH_FULL", b"Landroid/icu/text/DisplayOptions$DisplayLength;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#LENGTH_FULL>
pub fn DisplayOptions_DisplayLength::get_length_full() -> DisplayOptions_DisplayLength raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_display_length__length_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_DisplayLength::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_DisplayLength::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_DisplayLength::length_full_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_display_length__length_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"LENGTH_SHORT", b"Landroid/icu/text/DisplayOptions$DisplayLength;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#LENGTH_SHORT>
pub fn DisplayOptions_DisplayLength::get_length_short() -> DisplayOptions_DisplayLength raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_display_length__length_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_DisplayLength::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_DisplayLength::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_DisplayLength::length_short_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_display_length__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$DisplayLength;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#UNDEFINED>
pub fn DisplayOptions_DisplayLength::get_undefined() -> DisplayOptions_DisplayLength raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_display_length__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_DisplayLength::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_DisplayLength::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_DisplayLength::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_display_length__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"VALUES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$DisplayLength;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#VALUES>
pub fn DisplayOptions_DisplayLength::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_display_length__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_DisplayLength::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_display_length__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$DisplayLength;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#valueOf(java.lang.String)>
pub fn DisplayOptions_DisplayLength::value_of(
  name : String,
) -> DisplayOptions_DisplayLength? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_display_length__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_display_length__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_options_display_length__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_DisplayLength::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_DisplayLength::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_display_length__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$DisplayLength", b"values", b"()[Landroid/icu/text/DisplayOptions$DisplayLength;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.DisplayLength#values()>
pub fn DisplayOptions_DisplayLength::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_DisplayLength,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_display_length__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_DisplayLength::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_DisplayLength::cast(
  obj : T,
) -> DisplayOptions_DisplayLength? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_DisplayLength::name(
  self : DisplayOptions_DisplayLength,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_DisplayLength::ordinal(
  self : DisplayOptions_DisplayLength,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_DisplayLength::to_string_(
  self : DisplayOptions_DisplayLength,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_DisplayLength::equals(
  self : DisplayOptions_DisplayLength,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_DisplayLength::hash_code(
  self : DisplayOptions_DisplayLength,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_DisplayLength::clone(
  self : DisplayOptions_DisplayLength,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_DisplayLength] DisplayOptions_DisplayLength::compare_to(
  self : DisplayOptions_DisplayLength,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_display_length())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_DisplayLength::declaring_class(
  self : DisplayOptions_DisplayLength,
) -> @JavaLang.Class[DisplayOptions_DisplayLength] {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_DisplayLength::finalize(
  self : DisplayOptions_DisplayLength,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_DisplayLength] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
