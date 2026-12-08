///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/complications/data/SmallImageType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageType>
/// java: androidx.wear.watchface.complications.data.SmallImageType
pub struct SmallImageType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SmallImageType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SmallImageType with fn from_jobject(obj) {
  SmallImageType(obj)
}

///|
pub impl @JniRuntime.JavaObject for SmallImageType with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/SmallImageType")
}

///|
pub impl Eq for SmallImageType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SmallImageType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SmallImageType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SmallImageType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SmallImageType with Eq::{equal, not_equal}

///|
pub extend SmallImageType with Hash::{hash_combine, hash}

///|
pub extend SmallImageType with Show::{output, to_string}

///|
pub impl @debug.Debug for SmallImageType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SmallImageType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SmallImageType with @debug.Debug::{to_repr}

///|
pub(open) trait IsSmallImageType {
  fn as_small_image_type(Self) -> SmallImageType
}

///|
pub impl IsSmallImageType for SmallImageType with fn as_small_image_type(self) {
  self
}

///|
pub extend SmallImageType with IsSmallImageType::{as_small_image_type}

///|
pub impl @JavaIo.IsSerializable for SmallImageType with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SmallImageType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for SmallImageType with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SmallImageType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for SmallImageType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SmallImageType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for SmallImageType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SmallImageType with @JavaLang.IsObject::{as_object}

///|
let f_small_image_type__icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageType", b"ICON", b"Landroidx/wear/watchface/complications/data/SmallImageType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageType#ICON>
pub fn SmallImageType::get_icon() -> SmallImageType {
  match f_small_image_type__icon.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SmallImageType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImageType::from_jobject(obj)
  }
}

///|
let f_small_image_type__photo : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageType", b"PHOTO", b"Landroidx/wear/watchface/complications/data/SmallImageType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageType#PHOTO>
pub fn SmallImageType::get_photo() -> SmallImageType {
  match f_small_image_type__photo.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SmallImageType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SmallImageType::from_jobject(obj)
  }
}

///|
let m_small_image_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageType", b"valueOf", b"(Ljava/lang/String;)Landroidx/wear/watchface/complications/data/SmallImageType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageType#valueOf(java.lang.String)>
pub fn SmallImageType::value_of(name : String) -> SmallImageType? {
  let args = m_small_image_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_small_image_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_small_image_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(SmallImageType::from_jobject(obj))
  }
}

///|
let m_small_image_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/SmallImageType", b"values", b"()[Landroidx/wear/watchface/complications/data/SmallImageType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/SmallImageType#values()>
pub fn SmallImageType::values() -> @JniRuntime.JObjectArray[SmallImageType]? {
  let value = m_small_image_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SmallImageType::cast(
  obj : T,
) -> SmallImageType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SmallImageType::name(self : SmallImageType) -> String {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SmallImageType::ordinal(self : SmallImageType) -> Int32 {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SmallImageType::to_string_(self : SmallImageType) -> String {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SmallImageType::equals(
  self : SmallImageType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SmallImageType::hash_code(self : SmallImageType) -> Int32 {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SmallImageType::clone(
  self : SmallImageType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSmallImageType] SmallImageType::compare_to(
  self : SmallImageType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_small_image_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SmallImageType::declaring_class(
  self : SmallImageType,
) -> @JavaLang.Class[SmallImageType] {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SmallImageType::finalize(self : SmallImageType) -> Unit {
  let super_ : @JavaLang.Enum[SmallImageType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
