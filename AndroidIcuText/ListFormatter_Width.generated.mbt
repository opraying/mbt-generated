///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/ListFormatter$Width;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width>
/// java: android.icu.text.ListFormatter$Width
pub struct ListFormatter_Width(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Width with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Width with fn from_jobject(
  obj,
) {
  ListFormatter_Width(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_Width with fn static_class_name() {
  Some(b"android/icu/text/ListFormatter$Width")
}

///|
pub impl Eq for ListFormatter_Width with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListFormatter_Width with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListFormatter_Width with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListFormatter_Width with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListFormatter_Width with Eq::{equal, not_equal}

///|
pub extend ListFormatter_Width with Hash::{hash_combine, hash}

///|
pub extend ListFormatter_Width with Show::{output, to_string}

///|
pub impl @debug.Debug for ListFormatter_Width with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListFormatter_Width",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListFormatter_Width with @debug.Debug::{to_repr}

///|
pub(open) trait IsListFormatter_Width {
  fn as_list_formatter_width(Self) -> ListFormatter_Width
}

///|
pub impl IsListFormatter_Width for ListFormatter_Width with fn as_list_formatter_width(
  self,
) {
  self
}

///|
pub extend ListFormatter_Width with IsListFormatter_Width::{
  as_list_formatter_width,
}

///|
pub impl @JavaIo.IsSerializable for ListFormatter_Width with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ListFormatter_Width with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ListFormatter_Width with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ListFormatter_Width with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ListFormatter_Width with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ListFormatter_Width with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ListFormatter_Width with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFormatter_Width with @JavaLang.IsObject::{as_object}

///|
let f_list_formatter_width__narrow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Width", b"NARROW", b"Landroid/icu/text/ListFormatter$Width;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width#NARROW>
pub fn ListFormatter_Width::get_narrow() -> ListFormatter_Width raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_width__narrow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Width::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Width::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Width::narrow_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_list_formatter_width__short : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Width", b"SHORT", b"Landroid/icu/text/ListFormatter$Width;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width#SHORT>
pub fn ListFormatter_Width::get_short() -> ListFormatter_Width raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_width__short.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Width::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Width::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Width::short_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_list_formatter_width__wide : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/ListFormatter$Width", b"WIDE", b"Landroid/icu/text/ListFormatter$Width;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width#WIDE>
pub fn ListFormatter_Width::get_wide() -> ListFormatter_Width raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_list_formatter_width__wide.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ListFormatter_Width::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListFormatter_Width::from_jobject(obj)
  }
}

///|
pub fn ListFormatter_Width::wide_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_width__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$Width", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/ListFormatter$Width;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width#valueOf(java.lang.String)>
pub fn ListFormatter_Width::value_of(
  name : String,
) -> ListFormatter_Width? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_list_formatter_width__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_list_formatter_width__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_list_formatter_width__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ListFormatter_Width::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_Width::value_of_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_width__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$Width", b"values", b"()[Landroid/icu/text/ListFormatter$Width;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.Width#values()>
pub fn ListFormatter_Width::values() -> @JniRuntime.JObjectArray[
  ListFormatter_Width,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_width__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_Width::values_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListFormatter_Width::cast(
  obj : T,
) -> ListFormatter_Width? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ListFormatter_Width::name(self : ListFormatter_Width) -> String {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ListFormatter_Width::ordinal(self : ListFormatter_Width) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ListFormatter_Width::to_string_(self : ListFormatter_Width) -> String {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListFormatter_Width::equals(
  self : ListFormatter_Width,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ListFormatter_Width::hash_code(self : ListFormatter_Width) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ListFormatter_Width::clone(
  self : ListFormatter_Width,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsListFormatter_Width] ListFormatter_Width::compare_to(
  self : ListFormatter_Width,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_list_formatter_width())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ListFormatter_Width::declaring_class(
  self : ListFormatter_Width,
) -> @JavaLang.Class[ListFormatter_Width] {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ListFormatter_Width::finalize(self : ListFormatter_Width) -> Unit {
  let super_ : @JavaLang.Enum[ListFormatter_Width] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
