///|
/// Enum for locale categories.
/// signature: Ljava/lang/Enum<Ljava/util/Locale$Category;>;
/// Docs: <https://developer.android.com/reference/java/util/Locale.Category>
/// java: java.util.Locale$Category
pub struct Locale_Category(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Locale_Category with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Locale_Category with fn from_jobject(obj) {
  Locale_Category(obj)
}

///|
pub impl @JniRuntime.JavaObject for Locale_Category with fn static_class_name() {
  Some(b"java/util/Locale$Category")
}

///|
pub impl Eq for Locale_Category with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Locale_Category with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Locale_Category with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Locale_Category with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Locale_Category with Eq::{equal, not_equal}

///|
pub extend Locale_Category with Hash::{hash_combine, hash}

///|
pub extend Locale_Category with Show::{output, to_string}

///|
pub impl @debug.Debug for Locale_Category with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Locale_Category",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Locale_Category with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocale_Category {
  fn as_locale_category(Self) -> Locale_Category
}

///|
pub impl IsLocale_Category for Locale_Category with fn as_locale_category(self) {
  self
}

///|
pub extend Locale_Category with IsLocale_Category::{as_locale_category}

///|
pub impl @JavaIo.IsSerializable for Locale_Category with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Locale_Category with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Locale_Category with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Locale_Category with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Locale_Category with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Locale_Category with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Locale_Category with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Locale_Category with @JavaLang.IsObject::{as_object}

///|
let f_locale_category__display : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$Category", b"DISPLAY", b"Ljava/util/Locale$Category;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.Category#DISPLAY>
pub fn Locale_Category::get_display() -> Locale_Category {
  match f_locale_category__display.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_Category::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Category::from_jobject(obj)
  }
}

///|
let f_locale_category__format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Locale$Category", b"FORMAT", b"Ljava/util/Locale$Category;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.Category#FORMAT>
pub fn Locale_Category::get_format() -> Locale_Category {
  match f_locale_category__format.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Locale_Category::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Locale_Category::from_jobject(obj)
  }
}

///|
let m_locale_category__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Category", b"valueOf", b"(Ljava/lang/String;)Ljava/util/Locale$Category;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.Category#valueOf(java.lang.String)>
pub fn Locale_Category::value_of(name : String) -> Locale_Category? {
  let args = m_locale_category__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_locale_category__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_locale_category__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Locale_Category::from_jobject(obj))
  }
}

///|
let m_locale_category__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Locale$Category", b"values", b"()[Ljava/util/Locale$Category;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Locale.Category#values()>
pub fn Locale_Category::values() -> @JniRuntime.JObjectArray[Locale_Category]? {
  let value = m_locale_category__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Locale_Category::cast(
  obj : T,
) -> Locale_Category? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Locale_Category::name(self : Locale_Category) -> String {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Locale_Category::ordinal(self : Locale_Category) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Locale_Category::to_string_(self : Locale_Category) -> String {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Locale_Category::equals(
  self : Locale_Category,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Locale_Category::hash_code(self : Locale_Category) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Locale_Category::clone(
  self : Locale_Category,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLocale_Category] Locale_Category::compare_to(
  self : Locale_Category,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_locale_category())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Locale_Category::declaring_class(
  self : Locale_Category,
) -> @JavaLang.Class[Locale_Category] {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Locale_Category::finalize(self : Locale_Category) -> Unit {
  let super_ : @JavaLang.Enum[Locale_Category] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
