///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$SubstituteHandling;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling>
/// java: android.icu.text.DisplayOptions$SubstituteHandling
pub struct DisplayOptions_SubstituteHandling(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_SubstituteHandling with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_SubstituteHandling with fn from_jobject(
  obj,
) {
  DisplayOptions_SubstituteHandling(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_SubstituteHandling with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$SubstituteHandling")
}

///|
pub impl Eq for DisplayOptions_SubstituteHandling with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_SubstituteHandling with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_SubstituteHandling with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_SubstituteHandling with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_SubstituteHandling with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_SubstituteHandling with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_SubstituteHandling with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_SubstituteHandling with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DisplayOptions_SubstituteHandling",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_SubstituteHandling with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_SubstituteHandling {
  fn as_display_options_substitute_handling(Self) -> DisplayOptions_SubstituteHandling
}

///|
pub impl IsDisplayOptions_SubstituteHandling for DisplayOptions_SubstituteHandling with fn as_display_options_substitute_handling(
  self,
) {
  self
}

///|
pub extend DisplayOptions_SubstituteHandling with IsDisplayOptions_SubstituteHandling::{
  as_display_options_substitute_handling,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_SubstituteHandling with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_SubstituteHandling with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_SubstituteHandling with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_SubstituteHandling with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_SubstituteHandling with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_SubstituteHandling with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_SubstituteHandling with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_SubstituteHandling with @JavaLang.IsObject::{
  as_object,
}

///|
let f_display_options_substitute_handling__no_substitute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"NO_SUBSTITUTE", b"Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#NO_SUBSTITUTE>
pub fn DisplayOptions_SubstituteHandling::get_no_substitute() -> DisplayOptions_SubstituteHandling raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_substitute_handling__no_substitute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_SubstituteHandling::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_SubstituteHandling::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::no_substitute_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_substitute_handling__substitute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"SUBSTITUTE", b"Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#SUBSTITUTE>
pub fn DisplayOptions_SubstituteHandling::get_substitute() -> DisplayOptions_SubstituteHandling raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_substitute_handling__substitute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_SubstituteHandling::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_SubstituteHandling::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::substitute_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_substitute_handling__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#UNDEFINED>
pub fn DisplayOptions_SubstituteHandling::get_undefined() -> DisplayOptions_SubstituteHandling raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_substitute_handling__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_SubstituteHandling::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_SubstituteHandling::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_substitute_handling__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"VALUES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$SubstituteHandling;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#VALUES>
pub fn DisplayOptions_SubstituteHandling::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_substitute_handling__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_substitute_handling__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#valueOf(java.lang.String)>
pub fn DisplayOptions_SubstituteHandling::value_of(
  name : String,
) -> DisplayOptions_SubstituteHandling? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_substitute_handling__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_substitute_handling__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_substitute_handling__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_SubstituteHandling::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_substitute_handling__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$SubstituteHandling", b"values", b"()[Landroid/icu/text/DisplayOptions$SubstituteHandling;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.SubstituteHandling#values()>
pub fn DisplayOptions_SubstituteHandling::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_SubstituteHandling,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_substitute_handling__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_SubstituteHandling::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_SubstituteHandling::cast(
  obj : T,
) -> DisplayOptions_SubstituteHandling? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_SubstituteHandling::name(
  self : DisplayOptions_SubstituteHandling,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_SubstituteHandling::ordinal(
  self : DisplayOptions_SubstituteHandling,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_SubstituteHandling::to_string_(
  self : DisplayOptions_SubstituteHandling,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_SubstituteHandling::equals(
  self : DisplayOptions_SubstituteHandling,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_SubstituteHandling::hash_code(
  self : DisplayOptions_SubstituteHandling,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_SubstituteHandling::clone(
  self : DisplayOptions_SubstituteHandling,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_SubstituteHandling] DisplayOptions_SubstituteHandling::compare_to(
  self : DisplayOptions_SubstituteHandling,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_substitute_handling())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_SubstituteHandling::declaring_class(
  self : DisplayOptions_SubstituteHandling,
) -> @JavaLang.Class[DisplayOptions_SubstituteHandling] {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_SubstituteHandling::finalize(
  self : DisplayOptions_SubstituteHandling,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_SubstituteHandling] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
