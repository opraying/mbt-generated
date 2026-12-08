///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/SearchIterator$ElementComparisonType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType>
/// java: android.icu.text.SearchIterator$ElementComparisonType
pub struct SearchIterator_ElementComparisonType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchIterator_ElementComparisonType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchIterator_ElementComparisonType with fn from_jobject(
  obj,
) {
  SearchIterator_ElementComparisonType(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchIterator_ElementComparisonType with fn static_class_name() {
  Some(b"android/icu/text/SearchIterator$ElementComparisonType")
}

///|
pub impl Eq for SearchIterator_ElementComparisonType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchIterator_ElementComparisonType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchIterator_ElementComparisonType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchIterator_ElementComparisonType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchIterator_ElementComparisonType with Eq::{equal, not_equal}

///|
pub extend SearchIterator_ElementComparisonType with Hash::{hash_combine, hash}

///|
pub extend SearchIterator_ElementComparisonType with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchIterator_ElementComparisonType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SearchIterator_ElementComparisonType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchIterator_ElementComparisonType with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchIterator_ElementComparisonType {
  fn as_search_iterator_element_comparison_type(Self) -> SearchIterator_ElementComparisonType
}

///|
pub impl IsSearchIterator_ElementComparisonType for SearchIterator_ElementComparisonType with fn as_search_iterator_element_comparison_type(
  self,
) {
  self
}

///|
pub extend SearchIterator_ElementComparisonType with IsSearchIterator_ElementComparisonType::{
  as_search_iterator_element_comparison_type,
}

///|
pub impl @JavaIo.IsSerializable for SearchIterator_ElementComparisonType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SearchIterator_ElementComparisonType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for SearchIterator_ElementComparisonType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SearchIterator_ElementComparisonType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for SearchIterator_ElementComparisonType with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SearchIterator_ElementComparisonType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for SearchIterator_ElementComparisonType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchIterator_ElementComparisonType with @JavaLang.IsObject::{
  as_object,
}

///|
let f_search_iterator_element_comparison_type__any_base_weight_is_wildcard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator$ElementComparisonType", b"ANY_BASE_WEIGHT_IS_WILDCARD",
  b"Landroid/icu/text/SearchIterator$ElementComparisonType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType#ANY_BASE_WEIGHT_IS_WILDCARD>
pub fn SearchIterator_ElementComparisonType::get_any_base_weight_is_wildcard() -> SearchIterator_ElementComparisonType {
  match
    f_search_iterator_element_comparison_type__any_base_weight_is_wildcard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SearchIterator_ElementComparisonType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SearchIterator_ElementComparisonType::from_jobject(obj)
  }
}

///|
let f_search_iterator_element_comparison_type__pattern_base_weight_is_wildcard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator$ElementComparisonType", b"PATTERN_BASE_WEIGHT_IS_WILDCARD",
  b"Landroid/icu/text/SearchIterator$ElementComparisonType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType#PATTERN_BASE_WEIGHT_IS_WILDCARD>
pub fn SearchIterator_ElementComparisonType::get_pattern_base_weight_is_wildcard() -> SearchIterator_ElementComparisonType {
  match
    f_search_iterator_element_comparison_type__pattern_base_weight_is_wildcard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SearchIterator_ElementComparisonType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SearchIterator_ElementComparisonType::from_jobject(obj)
  }
}

///|
let f_search_iterator_element_comparison_type__standard_element_comparison : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/SearchIterator$ElementComparisonType", b"STANDARD_ELEMENT_COMPARISON",
  b"Landroid/icu/text/SearchIterator$ElementComparisonType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType#STANDARD_ELEMENT_COMPARISON>
pub fn SearchIterator_ElementComparisonType::get_standard_element_comparison() -> SearchIterator_ElementComparisonType {
  match
    f_search_iterator_element_comparison_type__standard_element_comparison.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SearchIterator_ElementComparisonType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SearchIterator_ElementComparisonType::from_jobject(obj)
  }
}

///|
let m_search_iterator_element_comparison_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator$ElementComparisonType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/SearchIterator$ElementComparisonType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType#valueOf(java.lang.String)>
pub fn SearchIterator_ElementComparisonType::value_of(
  name : String,
) -> SearchIterator_ElementComparisonType? {
  let args = m_search_iterator_element_comparison_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_search_iterator_element_comparison_type__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_search_iterator_element_comparison_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(SearchIterator_ElementComparisonType::from_jobject(obj))
  }
}

///|
let m_search_iterator_element_comparison_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/SearchIterator$ElementComparisonType", b"values", b"()[Landroid/icu/text/SearchIterator$ElementComparisonType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/SearchIterator.ElementComparisonType#values()>
pub fn SearchIterator_ElementComparisonType::values() -> @JniRuntime.JObjectArray[
  SearchIterator_ElementComparisonType,
]? {
  let value = m_search_iterator_element_comparison_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchIterator_ElementComparisonType::cast(
  obj : T,
) -> SearchIterator_ElementComparisonType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SearchIterator_ElementComparisonType::name(
  self : SearchIterator_ElementComparisonType,
) -> String {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SearchIterator_ElementComparisonType::ordinal(
  self : SearchIterator_ElementComparisonType,
) -> Int32 {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SearchIterator_ElementComparisonType::to_string_(
  self : SearchIterator_ElementComparisonType,
) -> String {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SearchIterator_ElementComparisonType::equals(
  self : SearchIterator_ElementComparisonType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SearchIterator_ElementComparisonType::hash_code(
  self : SearchIterator_ElementComparisonType,
) -> Int32 {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SearchIterator_ElementComparisonType::clone(
  self : SearchIterator_ElementComparisonType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSearchIterator_ElementComparisonType] SearchIterator_ElementComparisonType::compare_to(
  self : SearchIterator_ElementComparisonType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_search_iterator_element_comparison_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SearchIterator_ElementComparisonType::declaring_class(
  self : SearchIterator_ElementComparisonType,
) -> @JavaLang.Class[SearchIterator_ElementComparisonType] {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SearchIterator_ElementComparisonType::finalize(
  self : SearchIterator_ElementComparisonType,
) -> Unit {
  let super_ : @JavaLang.Enum[SearchIterator_ElementComparisonType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
