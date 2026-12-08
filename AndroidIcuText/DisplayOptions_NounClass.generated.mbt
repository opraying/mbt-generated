///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayOptions$NounClass;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass>
/// java: android.icu.text.DisplayOptions$NounClass
pub struct DisplayOptions_NounClass(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NounClass with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NounClass with fn from_jobject(
  obj,
) {
  DisplayOptions_NounClass(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayOptions_NounClass with fn static_class_name() {
  Some(b"android/icu/text/DisplayOptions$NounClass")
}

///|
pub impl Eq for DisplayOptions_NounClass with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayOptions_NounClass with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayOptions_NounClass with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayOptions_NounClass with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayOptions_NounClass with Eq::{equal, not_equal}

///|
pub extend DisplayOptions_NounClass with Hash::{hash_combine, hash}

///|
pub extend DisplayOptions_NounClass with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayOptions_NounClass with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayOptions_NounClass",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayOptions_NounClass with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayOptions_NounClass {
  fn as_display_options_noun_class(Self) -> DisplayOptions_NounClass
}

///|
pub impl IsDisplayOptions_NounClass for DisplayOptions_NounClass with fn as_display_options_noun_class(
  self,
) {
  self
}

///|
pub extend DisplayOptions_NounClass with IsDisplayOptions_NounClass::{
  as_display_options_noun_class,
}

///|
pub impl @JavaIo.IsSerializable for DisplayOptions_NounClass with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NounClass with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DisplayOptions_NounClass with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NounClass with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DisplayOptions_NounClass with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NounClass with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayOptions_NounClass with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayOptions_NounClass with @JavaLang.IsObject::{as_object}

///|
let f_display_options_noun_class__animate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"ANIMATE", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#ANIMATE>
pub fn DisplayOptions_NounClass::get_animate() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__animate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::animate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__common : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"COMMON", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#COMMON>
pub fn DisplayOptions_NounClass::get_common() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__common.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::common_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__feminine : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"FEMININE", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#FEMININE>
pub fn DisplayOptions_NounClass::get_feminine() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__feminine.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::feminine_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__inanimate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"INANIMATE", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#INANIMATE>
pub fn DisplayOptions_NounClass::get_inanimate() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__inanimate.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::inanimate_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__masculine : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"MASCULINE", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#MASCULINE>
pub fn DisplayOptions_NounClass::get_masculine() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__masculine.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::masculine_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__neuter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"NEUTER", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#NEUTER>
pub fn DisplayOptions_NounClass::get_neuter() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__neuter.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::neuter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__other : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"OTHER", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#OTHER>
pub fn DisplayOptions_NounClass::get_other() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__other.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::other_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__personal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"PERSONAL", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#PERSONAL>
pub fn DisplayOptions_NounClass::get_personal() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__personal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::personal_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__undefined : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"UNDEFINED", b"Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#UNDEFINED>
pub fn DisplayOptions_NounClass::get_undefined() -> DisplayOptions_NounClass raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__undefined.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayOptions_NounClass::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayOptions_NounClass::from_jobject(obj)
  }
}

///|
pub fn DisplayOptions_NounClass::undefined_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let f_display_options_noun_class__values : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"VALUES", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Landroid/icu/text/DisplayOptions$NounClass;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#VALUES>
pub fn DisplayOptions_NounClass::get_values() -> @JavaUtil.List[
  @JniRuntime.JObject,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_display_options_noun_class__values.get_static_obj() {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NounClass::values_field_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_noun_class__from_identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"fromIdentifier", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#fromIdentifier(java.lang.String)>
pub fn DisplayOptions_NounClass::from_identifier(
  identifier : String,
) -> DisplayOptions_NounClass? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_noun_class__from_identifier.borrow_args(1)
  args.set_string(0, identifier)
  let value = m_display_options_noun_class__from_identifier.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_display_options_noun_class__from_identifier.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_NounClass::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NounClass::from_identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_noun_class__identifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"getIdentifier", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#getIdentifier()>
pub fn DisplayOptions_NounClass::identifier(
  self : DisplayOptions_NounClass,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_noun_class__identifier.invoke_string_0(self.0)
  value
}

///|
pub fn DisplayOptions_NounClass::identifier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_noun_class__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#valueOf(java.lang.String)>
pub fn DisplayOptions_NounClass::value_of(
  name : String,
) -> DisplayOptions_NounClass? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_display_options_noun_class__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_options_noun_class__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_options_noun_class__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayOptions_NounClass::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NounClass::value_of_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display_options_noun_class__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayOptions$NounClass", b"values", b"()[Landroid/icu/text/DisplayOptions$NounClass;",
  true,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayOptions.NounClass#values()>
pub fn DisplayOptions_NounClass::values() -> @JniRuntime.JObjectArray[
  DisplayOptions_NounClass,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display_options_noun_class__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DisplayOptions_NounClass::values_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayOptions_NounClass::cast(
  obj : T,
) -> DisplayOptions_NounClass? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayOptions_NounClass::name(
  self : DisplayOptions_NounClass,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayOptions_NounClass::ordinal(
  self : DisplayOptions_NounClass,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayOptions_NounClass::to_string_(
  self : DisplayOptions_NounClass,
) -> String {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayOptions_NounClass::equals(
  self : DisplayOptions_NounClass,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayOptions_NounClass::hash_code(
  self : DisplayOptions_NounClass,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayOptions_NounClass::clone(
  self : DisplayOptions_NounClass,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayOptions_NounClass] DisplayOptions_NounClass::compare_to(
  self : DisplayOptions_NounClass,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_options_noun_class())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayOptions_NounClass::declaring_class(
  self : DisplayOptions_NounClass,
) -> @JavaLang.Class[DisplayOptions_NounClass] {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayOptions_NounClass::finalize(
  self : DisplayOptions_NounClass,
) -> Unit {
  let super_ : @JavaLang.Enum[DisplayOptions_NounClass] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
