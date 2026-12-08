///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/ListFormatter$Type;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type>
/// java: android.icu.text.ListFormatter$Type
pub struct ListFormatter_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Type with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Type with fn from_jobject(obj) {
  ListFormatter_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Type with fn static_class_name() {
  Some(b"android/icu/text/ListFormatter$Type")
}

///|
pub impl Eq for ListFormatter_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListFormatter_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListFormatter_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListFormatter_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListFormatter_Type with Eq::{equal, not_equal}

///|
pub extend ListFormatter_Type with Hash::{hash_combine, hash}

///|
pub extend ListFormatter_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for ListFormatter_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListFormatter_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListFormatter_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsListFormatter_Type {
  fn as_list_formatter_type(Self) -> ListFormatter_Type
}

///|
pub impl IsListFormatter_Type for ListFormatter_Type with fn as_list_formatter_type(
  self,
) {
  self
}

///|
pub extend ListFormatter_Type with IsListFormatter_Type::{
  as_list_formatter_type,
}

///|
pub impl @JavaIo.IsSerializable for ListFormatter_Type with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ListFormatter_Type with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ListFormatter_Type with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ListFormatter_Type with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ListFormatter_Type with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ListFormatter_Type with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ListFormatter_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFormatter_Type with @JavaLang.IsObject::{as_object}

///|
let f_list_formatter_type__and : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Type", b"AND", b"Landroid/icu/text/ListFormatter$Type;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type#AND>
pub fn ListFormatter_Type::get_and() -> ListFormatter_Type raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_type__and.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Type::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Type::and_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_list_formatter_type__or : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Type", b"OR", b"Landroid/icu/text/ListFormatter$Type;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type#OR>
pub fn ListFormatter_Type::get_or() -> ListFormatter_Type raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_type__or.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Type::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Type::or_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_list_formatter_type__units : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Type", b"UNITS", b"Landroid/icu/text/ListFormatter$Type;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type#UNITS>
pub fn ListFormatter_Type::get_units() -> ListFormatter_Type raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_type__units.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Type::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Type::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Type::units_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$Type", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/ListFormatter$Type;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type#valueOf(java.lang.String)>
pub fn ListFormatter_Type::value_of(
  name : String,
) -> ListFormatter_Type? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_list_formatter_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_list_formatter_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_list_formatter_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ListFormatter_Type::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_Type::value_of_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$Type", b"values", b"()[Landroid/icu/text/ListFormatter$Type;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Type#values()>
pub fn ListFormatter_Type::values() -> @JniRuntime.JObjectArray[
  ListFormatter_Type,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_Type::values_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListFormatter_Type::cast(
  obj : T,
) -> ListFormatter_Type? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ListFormatter_Type::name(self : ListFormatter_Type) -> String {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ListFormatter_Type::ordinal(self : ListFormatter_Type) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ListFormatter_Type::to_string_(self : ListFormatter_Type) -> String {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFormatter_Type::equals(
  self : ListFormatter_Type,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ListFormatter_Type::hash_code(self : ListFormatter_Type) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ListFormatter_Type::clone(
  self : ListFormatter_Type,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsListFormatter_Type] ListFormatter_Type::compare_to(
  self : ListFormatter_Type,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_list_formatter_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ListFormatter_Type::declaring_class(
  self : ListFormatter_Type,
) -> @JavaLang.Class[ListFormatter_Type] {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ListFormatter_Type::finalize(self : ListFormatter_Type) -> Unit {
  let super_ : @JavaLang.Enum[ListFormatter_Type] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
