///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$PluralCategory;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory>
/// java: android.icu.text.DisplayOptions$PluralCategory
pub struct DisplayOptions_PluralCategory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_PluralCategory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_PluralCategory with fn from_jobject(
  obj,
) {
  DisplayOptions_PluralCategory(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_PluralCategory with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$PluralCategory")
}

///|
pub impl Eq for DisplayOptions_PluralCategory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_PluralCategory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_PluralCategory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_PluralCategory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_PluralCategory with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_PluralCategory with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_PluralCategory with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_PluralCategory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_PluralCategory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_PluralCategory with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_PluralCategory {
  fn as_display_options_plural_category(Self) -> DisplayOptions_PluralCategory
}

///|
pub impl IsDisplayOptions_PluralCategory for DisplayOptions_PluralCategory with fn as_display_options_plural_category(
  self,
) {
  self
}

///|
pub extend DisplayOptions_PluralCategory with IsDisplayOptions_PluralCategory::{
  as_display_options_plural_category,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_PluralCategory with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_PluralCategory with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_PluralCategory with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_PluralCategory with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_PluralCategory with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_PluralCategory with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_PluralCategory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_PluralCategory with @JavaLang.IsObject::{as_object}

///|
let f_display_options_plural_category__few : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"FEW", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#FEW>
pub fn DisplayOptions_PluralCategory::get_few() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__few.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::few_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__many : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"MANY", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#MANY>
pub fn DisplayOptions_PluralCategory::get_many() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__many.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::many_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__one : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"ONE", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#ONE>
pub fn DisplayOptions_PluralCategory::get_one() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__one.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::one_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__other : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"OTHER", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#OTHER>
pub fn DisplayOptions_PluralCategory::get_other() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__other.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::other_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__two : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"TWO", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#TWO>
pub fn DisplayOptions_PluralCategory::get_two() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__two.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::two_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#UNDEFINED>
pub fn DisplayOptions_PluralCategory::get_undefined() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"VALUES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$PluralCategory;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#VALUES>
pub fn DisplayOptions_PluralCategory::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_PluralCategory::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_plural_category__zero : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"ZERO", b"Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#ZERO>
pub fn DisplayOptions_PluralCategory::get_zero() -> DisplayOptions_PluralCategory raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_plural_category__zero.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_PluralCategory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_PluralCategory::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_PluralCategory::zero_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_plural_category__from_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"fromIdentifier", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#fromIdentifier(java.lang.String)>
pub fn DisplayOptions_PluralCategory::from_identifier(
  identifier : String,
) -> DisplayOptions_PluralCategory? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_plural_category__from_identifier.borrow_args(1)
  args.set_string(0, identifier)
  let value = m_display_options_plural_category__from_identifier.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_plural_category__from_identifier.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_PluralCategory::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_PluralCategory::from_identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_plural_category__identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"getIdentifier", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#getIdentifier()>
pub fn DisplayOptions_PluralCategory::identifier(
  self : DisplayOptions_PluralCategory,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_plural_category__identifier.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DisplayOptions_PluralCategory::identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_plural_category__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#valueOf(java.lang.String)>
pub fn DisplayOptions_PluralCategory::value_of(
  name : String,
) -> DisplayOptions_PluralCategory? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_plural_category__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_plural_category__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_plural_category__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_PluralCategory::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_PluralCategory::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_plural_category__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$PluralCategory", b"values", b"()[Landroid/icu/text/DisplayOptions$PluralCategory;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.PluralCategory#values()>
pub fn DisplayOptions_PluralCategory::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_PluralCategory,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_plural_category__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_PluralCategory::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_PluralCategory::cast(
  obj : T,
) -> DisplayOptions_PluralCategory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_PluralCategory::name(
  self : DisplayOptions_PluralCategory,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_PluralCategory::ordinal(
  self : DisplayOptions_PluralCategory,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_PluralCategory::to_string_(
  self : DisplayOptions_PluralCategory,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_PluralCategory::equals(
  self : DisplayOptions_PluralCategory,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_PluralCategory::hash_code(
  self : DisplayOptions_PluralCategory,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_PluralCategory::clone(
  self : DisplayOptions_PluralCategory,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_PluralCategory] DisplayOptions_PluralCategory::compare_to(
  self : DisplayOptions_PluralCategory,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_plural_category())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_PluralCategory::declaring_class(
  self : DisplayOptions_PluralCategory,
) -> @JavaLang.Class[DisplayOptions_PluralCategory] {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_PluralCategory::finalize(
  self : DisplayOptions_PluralCategory,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_PluralCategory] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
