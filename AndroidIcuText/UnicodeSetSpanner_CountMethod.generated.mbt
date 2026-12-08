///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/UnicodeSetSpanner$CountMethod;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.CountMethod>
/// java: android.icu.text.UnicodeSetSpanner$CountMethod
pub struct UnicodeSetSpanner_CountMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_CountMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_CountMethod with fn from_jobject(
  obj,
) {
  UnicodeSetSpanner_CountMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetSpanner_CountMethod with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSetSpanner$CountMethod")
}

///|
pub impl Eq for UnicodeSetSpanner_CountMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSetSpanner_CountMethod with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSetSpanner_CountMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSetSpanner_CountMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSetSpanner_CountMethod with Eq::{equal, not_equal}

///|
pub extend UnicodeSetSpanner_CountMethod with Hash::{hash_combine, hash}

///|
pub extend UnicodeSetSpanner_CountMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSetSpanner_CountMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSetSpanner_CountMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSetSpanner_CountMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSetSpanner_CountMethod {
  fn as_unicode_set_spanner_count_method(Self) -> UnicodeSetSpanner_CountMethod
}

///|
pub impl IsUnicodeSetSpanner_CountMethod for UnicodeSetSpanner_CountMethod with fn as_unicode_set_spanner_count_method(
  self,
) {
  self
}

///|
pub extend UnicodeSetSpanner_CountMethod with IsUnicodeSetSpanner_CountMethod::{
  as_unicode_set_spanner_count_method,
}

///|
pub impl @JavaIo.IsSerializable for UnicodeSetSpanner_CountMethod with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_CountMethod with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for UnicodeSetSpanner_CountMethod with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_CountMethod with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for UnicodeSetSpanner_CountMethod with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_CountMethod with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for UnicodeSetSpanner_CountMethod with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSetSpanner_CountMethod with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_spanner_count_method__min_elements : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetSpanner$CountMethod", b"MIN_ELEMENTS", b"Landroid/icu/text/UnicodeSetSpanner$CountMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.CountMethod#MIN_ELEMENTS>
pub fn UnicodeSetSpanner_CountMethod::get_min_elements() -> UnicodeSetSpanner_CountMethod {
  match f_unicode_set_spanner_count_method__min_elements.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner_CountMethod::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSetSpanner_CountMethod::from_jobject(obj)
  }
}

///|
let f_unicode_set_spanner_count_method__whole_span : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetSpanner$CountMethod", b"WHOLE_SPAN", b"Landroid/icu/text/UnicodeSetSpanner$CountMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.CountMethod#WHOLE_SPAN>
pub fn UnicodeSetSpanner_CountMethod::get_whole_span() -> UnicodeSetSpanner_CountMethod {
  match f_unicode_set_spanner_count_method__whole_span.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSetSpanner_CountMethod::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSetSpanner_CountMethod::from_jobject(obj)
  }
}

///|
let m_unicode_set_spanner_count_method__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetSpanner$CountMethod", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/UnicodeSetSpanner$CountMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.CountMethod#valueOf(java.lang.String)>
pub fn UnicodeSetSpanner_CountMethod::value_of(
  name : String,
) -> UnicodeSetSpanner_CountMethod? {
  let args = m_unicode_set_spanner_count_method__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_unicode_set_spanner_count_method__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_unicode_set_spanner_count_method__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSetSpanner_CountMethod::from_jobject(obj))
  }
}

///|
let m_unicode_set_spanner_count_method__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetSpanner$CountMethod", b"values", b"()[Landroid/icu/text/UnicodeSetSpanner$CountMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetSpanner.CountMethod#values()>
pub fn UnicodeSetSpanner_CountMethod::values() -> @JniRuntime.JObjectArray[
  UnicodeSetSpanner_CountMethod,
]? {
  let value = m_unicode_set_spanner_count_method__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSetSpanner_CountMethod::cast(
  obj : T,
) -> UnicodeSetSpanner_CountMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn UnicodeSetSpanner_CountMethod::name(
  self : UnicodeSetSpanner_CountMethod,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn UnicodeSetSpanner_CountMethod::ordinal(
  self : UnicodeSetSpanner_CountMethod,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn UnicodeSetSpanner_CountMethod::to_string_(
  self : UnicodeSetSpanner_CountMethod,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSetSpanner_CountMethod::equals(
  self : UnicodeSetSpanner_CountMethod,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn UnicodeSetSpanner_CountMethod::hash_code(
  self : UnicodeSetSpanner_CountMethod,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn UnicodeSetSpanner_CountMethod::clone(
  self : UnicodeSetSpanner_CountMethod,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsUnicodeSetSpanner_CountMethod] UnicodeSetSpanner_CountMethod::compare_to(
  self : UnicodeSetSpanner_CountMethod,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_unicode_set_spanner_count_method())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn UnicodeSetSpanner_CountMethod::declaring_class(
  self : UnicodeSetSpanner_CountMethod,
) -> @JavaLang.Class[UnicodeSetSpanner_CountMethod] {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn UnicodeSetSpanner_CountMethod::finalize(
  self : UnicodeSetSpanner_CountMethod,
) -> Unit {
  let super_ : @JavaLang.Enum[UnicodeSetSpanner_CountMethod] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
