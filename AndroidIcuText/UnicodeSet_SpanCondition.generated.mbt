///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/UnicodeSet$SpanCondition;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition>
/// java: android.icu.text.UnicodeSet$SpanCondition
pub struct UnicodeSet_SpanCondition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_SpanCondition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_SpanCondition with fn from_jobject(
  obj,
) {
  UnicodeSet_SpanCondition(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_SpanCondition with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSet$SpanCondition")
}

///|
pub impl Eq for UnicodeSet_SpanCondition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSet_SpanCondition with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSet_SpanCondition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSet_SpanCondition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSet_SpanCondition with Eq::{equal, not_equal}

///|
pub extend UnicodeSet_SpanCondition with Hash::{hash_combine, hash}

///|
pub extend UnicodeSet_SpanCondition with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSet_SpanCondition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSet_SpanCondition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSet_SpanCondition with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSet_SpanCondition {
  fn as_unicode_set_span_condition(Self) -> UnicodeSet_SpanCondition
}

///|
pub impl IsUnicodeSet_SpanCondition for UnicodeSet_SpanCondition with fn as_unicode_set_span_condition(
  self,
) {
  self
}

///|
pub extend UnicodeSet_SpanCondition with IsUnicodeSet_SpanCondition::{
  as_unicode_set_span_condition,
}

///|
pub impl @JavaIo.IsSerializable for UnicodeSet_SpanCondition with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnicodeSet_SpanCondition with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for UnicodeSet_SpanCondition with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend UnicodeSet_SpanCondition with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for UnicodeSet_SpanCondition with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend UnicodeSet_SpanCondition with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for UnicodeSet_SpanCondition with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSet_SpanCondition with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_span_condition__condition_count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"CONDITION_COUNT", b"Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#CONDITION_COUNT>
pub fn UnicodeSet_SpanCondition::get_condition_count() -> UnicodeSet_SpanCondition {
  match f_unicode_set_span_condition__condition_count.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_SpanCondition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_SpanCondition::from_jobject(obj)
  }
}

///|
let f_unicode_set_span_condition__contained : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"CONTAINED", b"Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#CONTAINED>
pub fn UnicodeSet_SpanCondition::get_contained() -> UnicodeSet_SpanCondition {
  match f_unicode_set_span_condition__contained.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_SpanCondition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_SpanCondition::from_jobject(obj)
  }
}

///|
let f_unicode_set_span_condition__not_contained : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"NOT_CONTAINED", b"Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#NOT_CONTAINED>
pub fn UnicodeSet_SpanCondition::get_not_contained() -> UnicodeSet_SpanCondition {
  match f_unicode_set_span_condition__not_contained.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_SpanCondition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_SpanCondition::from_jobject(obj)
  }
}

///|
let f_unicode_set_span_condition__simple : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"SIMPLE", b"Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#SIMPLE>
pub fn UnicodeSet_SpanCondition::get_simple() -> UnicodeSet_SpanCondition {
  match f_unicode_set_span_condition__simple.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UnicodeSet_SpanCondition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UnicodeSet_SpanCondition::from_jobject(obj)
  }
}

///|
let m_unicode_set_span_condition__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#valueOf(java.lang.String)>
pub fn UnicodeSet_SpanCondition::value_of(
  name : String,
) -> UnicodeSet_SpanCondition? {
  let args = m_unicode_set_span_condition__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_unicode_set_span_condition__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_unicode_set_span_condition__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(UnicodeSet_SpanCondition::from_jobject(obj))
  }
}

///|
let m_unicode_set_span_condition__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet$SpanCondition", b"values", b"()[Landroid/icu/text/UnicodeSet$SpanCondition;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.SpanCondition#values()>
pub fn UnicodeSet_SpanCondition::values() -> @JniRuntime.JObjectArray[
  UnicodeSet_SpanCondition,
]? {
  let value = m_unicode_set_span_condition__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSet_SpanCondition::cast(
  obj : T,
) -> UnicodeSet_SpanCondition? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn UnicodeSet_SpanCondition::name(
  self : UnicodeSet_SpanCondition,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn UnicodeSet_SpanCondition::ordinal(
  self : UnicodeSet_SpanCondition,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn UnicodeSet_SpanCondition::to_string_(
  self : UnicodeSet_SpanCondition,
) -> String {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnicodeSet_SpanCondition::equals(
  self : UnicodeSet_SpanCondition,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn UnicodeSet_SpanCondition::hash_code(
  self : UnicodeSet_SpanCondition,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn UnicodeSet_SpanCondition::clone(
  self : UnicodeSet_SpanCondition,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsUnicodeSet_SpanCondition] UnicodeSet_SpanCondition::compare_to(
  self : UnicodeSet_SpanCondition,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_unicode_set_span_condition())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn UnicodeSet_SpanCondition::declaring_class(
  self : UnicodeSet_SpanCondition,
) -> @JavaLang.Class[UnicodeSet_SpanCondition] {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn UnicodeSet_SpanCondition::finalize(
  self : UnicodeSet_SpanCondition,
) -> Unit {
  let super_ : @JavaLang.Enum[UnicodeSet_SpanCondition] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
