///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DisplayContext;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext>
/// java: android.icu.text.DisplayContext
pub struct DisplayContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayContext with fn from_jobject(obj) {
  DisplayContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayContext with fn static_class_name() {
  Some(b"android/icu/text/DisplayContext")
}

///|
pub impl Eq for DisplayContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayContext with Eq::{equal, not_equal}

///|
pub extend DisplayContext with Hash::{hash_combine, hash}

///|
pub extend DisplayContext with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayContext with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayContext",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayContext {
  fn as_display_context(Self) -> DisplayContext
}

///|
pub impl IsDisplayContext for DisplayContext with fn as_display_context(self) {
  self
}

///|
pub extend DisplayContext with IsDisplayContext::{as_display_context}

///|
pub impl @JavaIo.IsSerializable for DisplayContext with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DisplayContext with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for DisplayContext with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DisplayContext with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DisplayContext with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DisplayContext with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DisplayContext with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DisplayContext with @JavaLang.IsObject::{as_object}

///|
let f_display_context__capitalization_for_beginning_of_sentence : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE",
  b"Landroid/icu/text/DisplayContext;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#CAPITALIZATION_FOR_BEGINNING_OF_SENTENCE>
pub fn DisplayContext::get_capitalization_for_beginning_of_sentence() -> DisplayContext {
  match
    f_display_context__capitalization_for_beginning_of_sentence.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__capitalization_for_middle_of_sentence : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"CAPITALIZATION_FOR_MIDDLE_OF_SENTENCE", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#CAPITALIZATION_FOR_MIDDLE_OF_SENTENCE>
pub fn DisplayContext::get_capitalization_for_middle_of_sentence() -> DisplayContext {
  match
    f_display_context__capitalization_for_middle_of_sentence.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__capitalization_for_standalone : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"CAPITALIZATION_FOR_STANDALONE", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#CAPITALIZATION_FOR_STANDALONE>
pub fn DisplayContext::get_capitalization_for_standalone() -> DisplayContext {
  match f_display_context__capitalization_for_standalone.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__capitalization_for_ui_list_or_menu : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"CAPITALIZATION_FOR_UI_LIST_OR_MENU", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#CAPITALIZATION_FOR_UI_LIST_OR_MENU>
pub fn DisplayContext::get_capitalization_for_ui_list_or_menu() -> DisplayContext {
  match f_display_context__capitalization_for_ui_list_or_menu.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__capitalization_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"CAPITALIZATION_NONE", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#CAPITALIZATION_NONE>
pub fn DisplayContext::get_capitalization_none() -> DisplayContext {
  match f_display_context__capitalization_none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__dialect_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"DIALECT_NAMES", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#DIALECT_NAMES>
pub fn DisplayContext::get_dialect_names() -> DisplayContext {
  match f_display_context__dialect_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__length_full : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"LENGTH_FULL", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#LENGTH_FULL>
pub fn DisplayContext::get_length_full() -> DisplayContext {
  match f_display_context__length_full.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__length_short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"LENGTH_SHORT", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#LENGTH_SHORT>
pub fn DisplayContext::get_length_short() -> DisplayContext {
  match f_display_context__length_short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__no_substitute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"NO_SUBSTITUTE", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#NO_SUBSTITUTE>
pub fn DisplayContext::get_no_substitute() -> DisplayContext raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_display_context__no_substitute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
pub fn DisplayContext::no_substitute_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_display_context__standard_names : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"STANDARD_NAMES", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#STANDARD_NAMES>
pub fn DisplayContext::get_standard_names() -> DisplayContext {
  match f_display_context__standard_names.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
let f_display_context__substitute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DisplayContext", b"SUBSTITUTE", b"Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#SUBSTITUTE>
pub fn DisplayContext::get_substitute() -> DisplayContext raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_display_context__substitute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DisplayContext::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayContext::from_jobject(obj)
  }
}

///|
pub fn DisplayContext::substitute_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_display_context__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext", b"type", b"()Landroid/icu/text/DisplayContext$Type;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#type()>
pub fn DisplayContext::type_(self : DisplayContext) -> DisplayContext_Type? {
  let value = m_display_context__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayContext_Type::from_jobject(obj))
  }
}

///|
let m_display_context__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext", b"value", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#value()>
pub fn DisplayContext::value(self : DisplayContext) -> Int32 {
  let value = m_display_context__value.invoke_i32_0(self.0)
  value
}

///|
let m_display_context__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#valueOf(java.lang.String)>
pub fn DisplayContext::value_of(name : String) -> DisplayContext? {
  let args = m_display_context__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_display_context__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_display_context__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
let m_display_context__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DisplayContext", b"values", b"()[Landroid/icu/text/DisplayContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DisplayContext#values()>
pub fn DisplayContext::values() -> @JniRuntime.JObjectArray[DisplayContext]? {
  let value = m_display_context__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DisplayContext::cast(
  obj : T,
) -> DisplayContext? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DisplayContext::name(self : DisplayContext) -> String {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DisplayContext::ordinal(self : DisplayContext) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DisplayContext::to_string_(self : DisplayContext) -> String {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DisplayContext::equals(
  self : DisplayContext,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DisplayContext::hash_code(self : DisplayContext) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DisplayContext::clone(
  self : DisplayContext,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDisplayContext] DisplayContext::compare_to(
  self : DisplayContext,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_display_context())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DisplayContext::declaring_class(
  self : DisplayContext,
) -> @JavaLang.Class[DisplayContext] {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DisplayContext::finalize(self : DisplayContext) -> Unit {
  let super_ : @JavaLang.Enum[DisplayContext] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
