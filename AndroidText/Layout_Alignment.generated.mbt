///|
/// signature: Ljava/lang/Enum<Landroid/text/Layout$Alignment;>;
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment>
/// java: android.text.Layout$Alignment
pub struct Layout_Alignment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Layout_Alignment with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Layout_Alignment with fn from_jobject(obj) {
  Layout_Alignment(obj)
}

///|
pub impl @JniRuntime.JavaObject for Layout_Alignment with fn static_class_name() {
  Some(b"android/text/Layout$Alignment")
}

///|
pub impl Eq for Layout_Alignment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Layout_Alignment with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Layout_Alignment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Layout_Alignment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Layout_Alignment with Eq::{equal, not_equal}

///|
pub extend Layout_Alignment with Hash::{hash_combine, hash}

///|
pub extend Layout_Alignment with Show::{output, to_string}

///|
pub impl @debug.Debug for Layout_Alignment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Layout_Alignment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Layout_Alignment with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayout_Alignment {
  fn as_layout_alignment(Self) -> Layout_Alignment
}

///|
pub impl IsLayout_Alignment for Layout_Alignment with fn as_layout_alignment(
  self,
) {
  self
}

///|
pub extend Layout_Alignment with IsLayout_Alignment::{as_layout_alignment}

///|
pub impl @JavaIo.IsSerializable for Layout_Alignment with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Layout_Alignment with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for Layout_Alignment with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Layout_Alignment with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for Layout_Alignment with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend Layout_Alignment with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for Layout_Alignment with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Layout_Alignment with @JavaLang.IsObject::{as_object}

///|
let f_layout_alignment__align_center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout$Alignment", b"ALIGN_CENTER", b"Landroid/text/Layout$Alignment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment#ALIGN_CENTER>
pub fn Layout_Alignment::get_align_center() -> Layout_Alignment {
  match f_layout_alignment__align_center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_Alignment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Alignment::from_jobject(obj)
  }
}

///|
let f_layout_alignment__align_normal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout$Alignment", b"ALIGN_NORMAL", b"Landroid/text/Layout$Alignment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment#ALIGN_NORMAL>
pub fn Layout_Alignment::get_align_normal() -> Layout_Alignment {
  match f_layout_alignment__align_normal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_Alignment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Alignment::from_jobject(obj)
  }
}

///|
let f_layout_alignment__align_opposite : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout$Alignment", b"ALIGN_OPPOSITE", b"Landroid/text/Layout$Alignment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment#ALIGN_OPPOSITE>
pub fn Layout_Alignment::get_align_opposite() -> Layout_Alignment {
  match f_layout_alignment__align_opposite.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_Alignment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Alignment::from_jobject(obj)
  }
}

///|
let m_layout_alignment__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Alignment", b"valueOf", b"(Ljava/lang/String;)Landroid/text/Layout$Alignment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment#valueOf(java.lang.String)>
pub fn Layout_Alignment::value_of(name : String) -> Layout_Alignment? {
  let args = m_layout_alignment__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_layout_alignment__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_layout_alignment__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(Layout_Alignment::from_jobject(obj))
  }
}

///|
let m_layout_alignment__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Alignment", b"values", b"()[Landroid/text/Layout$Alignment;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout.Alignment#values()>
pub fn Layout_Alignment::values() -> @JniRuntime.JObjectArray[Layout_Alignment]? {
  let value = m_layout_alignment__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Layout_Alignment::cast(
  obj : T,
) -> Layout_Alignment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn Layout_Alignment::name(self : Layout_Alignment) -> String {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn Layout_Alignment::ordinal(self : Layout_Alignment) -> Int32 {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn Layout_Alignment::to_string_(self : Layout_Alignment) -> String {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Layout_Alignment::equals(
  self : Layout_Alignment,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn Layout_Alignment::hash_code(self : Layout_Alignment) -> Int32 {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn Layout_Alignment::clone(
  self : Layout_Alignment,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsLayout_Alignment] Layout_Alignment::compare_to(
  self : Layout_Alignment,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_layout_alignment())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn Layout_Alignment::declaring_class(
  self : Layout_Alignment,
) -> @JavaLang.Class[Layout_Alignment] {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn Layout_Alignment::finalize(self : Layout_Alignment) -> Unit {
  let super_ : @JavaLang.Enum[Layout_Alignment] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
