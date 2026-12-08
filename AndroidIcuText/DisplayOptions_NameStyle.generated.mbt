///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$NameStyle;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle>
/// java: android.icu.text.DisplayOptions$NameStyle
pub struct DisplayOptions_NameStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NameStyle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NameStyle with fn from_jobject(
  obj,
) {
  DisplayOptions_NameStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NameStyle with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$NameStyle")
}

///|
pub impl Eq for DisplayOptions_NameStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_NameStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_NameStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_NameStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_NameStyle with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_NameStyle with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_NameStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_NameStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_NameStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_NameStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_NameStyle {
  fn as_display_options_name_style(Self) -> DisplayOptions_NameStyle
}

///|
pub impl IsDisplayOptions_NameStyle for DisplayOptions_NameStyle with fn as_display_options_name_style(
  self,
) {
  self
}

///|
pub extend DisplayOptions_NameStyle with IsDisplayOptions_NameStyle::{
  as_display_options_name_style,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_NameStyle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NameStyle with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_NameStyle with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NameStyle with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_NameStyle with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NameStyle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_NameStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NameStyle with @JavaLang.IsObject::{as_object}

///|
let f_display_options_name_style__dialect_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"DIALECT_NAMES", b"Landroid/icu/text/DisplayOptions$NameStyle;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#DIALECT_NAMES>
pub fn DisplayOptions_NameStyle::get_dialect_names() -> DisplayOptions_NameStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_name_style__dialect_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NameStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NameStyle::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NameStyle::dialect_names_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_name_style__standard_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"STANDARD_NAMES", b"Landroid/icu/text/DisplayOptions$NameStyle;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#STANDARD_NAMES>
pub fn DisplayOptions_NameStyle::get_standard_names() -> DisplayOptions_NameStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_name_style__standard_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NameStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NameStyle::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NameStyle::standard_names_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_name_style__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$NameStyle;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#UNDEFINED>
pub fn DisplayOptions_NameStyle::get_undefined() -> DisplayOptions_NameStyle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_name_style__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NameStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NameStyle::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NameStyle::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_name_style__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"VALUES", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$NameStyle;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#VALUES>
pub fn DisplayOptions_NameStyle::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_name_style__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NameStyle::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_name_style__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$NameStyle;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#valueOf(java.lang.String)>
pub fn DisplayOptions_NameStyle::value_of(
  name : String,
) -> DisplayOptions_NameStyle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_name_style__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_name_style__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_options_name_style__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_NameStyle::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NameStyle::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_name_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NameStyle", b"values", b"()[Landroid/icu/text/DisplayOptions$NameStyle;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NameStyle#values()>
pub fn DisplayOptions_NameStyle::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_NameStyle,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_name_style__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NameStyle::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_NameStyle::cast(
  obj : T,
) -> DisplayOptions_NameStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_NameStyle::name(
  self : DisplayOptions_NameStyle,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_NameStyle::ordinal(
  self : DisplayOptions_NameStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_NameStyle::to_string_(
  self : DisplayOptions_NameStyle,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_NameStyle::equals(
  self : DisplayOptions_NameStyle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_NameStyle::hash_code(
  self : DisplayOptions_NameStyle,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_NameStyle::clone(
  self : DisplayOptions_NameStyle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_NameStyle] DisplayOptions_NameStyle::compare_to(
  self : DisplayOptions_NameStyle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_name_style())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_NameStyle::declaring_class(
  self : DisplayOptions_NameStyle,
) -> @JavaLang.Class[DisplayOptions_NameStyle] {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_NameStyle::finalize(
  self : DisplayOptions_NameStyle,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_NameStyle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
