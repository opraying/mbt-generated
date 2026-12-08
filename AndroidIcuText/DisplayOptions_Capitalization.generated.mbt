///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$Capitalization;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization>
/// java: android.icu.text.DisplayOptions$Capitalization
pub struct DisplayOptions_Capitalization(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Capitalization with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Capitalization with fn from_jobject(
  obj,
) {
  DisplayOptions_Capitalization(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_Capitalization with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$Capitalization")
}

///|
pub impl Eq for DisplayOptions_Capitalization with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_Capitalization with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_Capitalization with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_Capitalization with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_Capitalization with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_Capitalization with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_Capitalization with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_Capitalization with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_Capitalization",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_Capitalization with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_Capitalization {
  fn as_display_options_capitalization(Self) -> DisplayOptions_Capitalization
}

///|
pub impl IsDisplayOptions_Capitalization for DisplayOptions_Capitalization with fn as_display_options_capitalization(
  self,
) {
  self
}

///|
pub extend DisplayOptions_Capitalization with IsDisplayOptions_Capitalization::{
  as_display_options_capitalization,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_Capitalization with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_Capitalization with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_Capitalization with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_Capitalization with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_Capitalization with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_Capitalization with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_Capitalization with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_Capitalization with @JavaLang.IsObject::{as_object}

///|
let f_display_options_capitalization__beginning_of_sentence : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"BEGINNING_OF_SENTENCE", b"Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#BEGINNING_OF_SENTENCE>
pub fn DisplayOptions_Capitalization::get_beginning_of_sentence() -> DisplayOptions_Capitalization raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match
    f_display_options_capitalization__beginning_of_sentence.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Capitalization::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Capitalization::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Capitalization::beginning_of_sentence_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_capitalization__middle_of_sentence : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"MIDDLE_OF_SENTENCE", b"Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#MIDDLE_OF_SENTENCE>
pub fn DisplayOptions_Capitalization::get_middle_of_sentence() -> DisplayOptions_Capitalization raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_capitalization__middle_of_sentence.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Capitalization::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Capitalization::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Capitalization::middle_of_sentence_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_capitalization__standalone : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"STANDALONE", b"Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#STANDALONE>
pub fn DisplayOptions_Capitalization::get_standalone() -> DisplayOptions_Capitalization raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_capitalization__standalone.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Capitalization::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Capitalization::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Capitalization::standalone_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_capitalization__ui_list_or_menu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"UI_LIST_OR_MENU", b"Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#UI_LIST_OR_MENU>
pub fn DisplayOptions_Capitalization::get_ui_list_or_menu() -> DisplayOptions_Capitalization raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_capitalization__ui_list_or_menu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Capitalization::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Capitalization::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Capitalization::ui_list_or_menu_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_capitalization__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#UNDEFINED>
pub fn DisplayOptions_Capitalization::get_undefined() -> DisplayOptions_Capitalization raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_capitalization__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_Capitalization::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_Capitalization::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_Capitalization::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_capitalization__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"VALUES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$Capitalization;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#VALUES>
pub fn DisplayOptions_Capitalization::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_capitalization__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_Capitalization::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_capitalization__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#valueOf(java.lang.String)>
pub fn DisplayOptions_Capitalization::value_of(
  name : String,
) -> DisplayOptions_Capitalization? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_capitalization__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_capitalization__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_options_capitalization__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_Capitalization::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_Capitalization::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_capitalization__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$Capitalization", b"values", b"()[Landroid/icu/text/DisplayOptions$Capitalization;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.Capitalization#values()>
pub fn DisplayOptions_Capitalization::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_Capitalization,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_capitalization__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_Capitalization::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_Capitalization::cast(
  obj : T,
) -> DisplayOptions_Capitalization? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_Capitalization::name(
  self : DisplayOptions_Capitalization,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_Capitalization::ordinal(
  self : DisplayOptions_Capitalization,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_Capitalization::to_string_(
  self : DisplayOptions_Capitalization,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_Capitalization::equals(
  self : DisplayOptions_Capitalization,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_Capitalization::hash_code(
  self : DisplayOptions_Capitalization,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_Capitalization::clone(
  self : DisplayOptions_Capitalization,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_Capitalization] DisplayOptions_Capitalization::compare_to(
  self : DisplayOptions_Capitalization,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_capitalization())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_Capitalization::declaring_class(
  self : DisplayOptions_Capitalization,
) -> @JavaLang.Class[DisplayOptions_Capitalization] {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_Capitalization::finalize(
  self : DisplayOptions_Capitalization,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_Capitalization] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
