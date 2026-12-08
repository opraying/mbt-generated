///|
/// signature: Ljava/lang/Enum<Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;>;
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType>
/// java: androidx.constraintlayout.widget.ConstraintAttribute$AttributeType
pub struct ConstraintAttribute_AttributeType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute_AttributeType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute_AttributeType with fn from_jobject(
  obj,
) {
  ConstraintAttribute_AttributeType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintAttribute_AttributeType with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType")
}

///|
pub impl Eq for ConstraintAttribute_AttributeType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintAttribute_AttributeType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintAttribute_AttributeType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintAttribute_AttributeType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintAttribute_AttributeType with Eq::{equal, not_equal}

///|
pub extend ConstraintAttribute_AttributeType with Hash::{hash_combine, hash}

///|
pub extend ConstraintAttribute_AttributeType with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintAttribute_AttributeType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConstraintAttribute_AttributeType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintAttribute_AttributeType with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintAttribute_AttributeType {
  fn as_constraint_attribute_attribute_type(Self) -> ConstraintAttribute_AttributeType
}

///|
pub impl IsConstraintAttribute_AttributeType for ConstraintAttribute_AttributeType with fn as_constraint_attribute_attribute_type(
  self,
) {
  self
}

///|
pub extend ConstraintAttribute_AttributeType with IsConstraintAttribute_AttributeType::{
  as_constraint_attribute_attribute_type,
}

///|
pub impl @JavaIo.IsSerializable for ConstraintAttribute_AttributeType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ConstraintAttribute_AttributeType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ConstraintAttribute_AttributeType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ConstraintAttribute_AttributeType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ConstraintAttribute_AttributeType with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ConstraintAttribute_AttributeType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ConstraintAttribute_AttributeType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintAttribute_AttributeType with @JavaLang.IsObject::{
  as_object,
}

///|
let f_constraint_attribute_attribute_type__boolean_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"BOOLEAN_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#BOOLEAN_TYPE>
pub fn ConstraintAttribute_AttributeType::get_boolean_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__boolean_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__color_drawable_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"COLOR_DRAWABLE_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#COLOR_DRAWABLE_TYPE>
pub fn ConstraintAttribute_AttributeType::get_color_drawable_type() -> ConstraintAttribute_AttributeType {
  match
    f_constraint_attribute_attribute_type__color_drawable_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__color_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"COLOR_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#COLOR_TYPE>
pub fn ConstraintAttribute_AttributeType::get_color_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__color_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__dimension_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"DIMENSION_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#DIMENSION_TYPE>
pub fn ConstraintAttribute_AttributeType::get_dimension_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__dimension_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__float_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"FLOAT_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#FLOAT_TYPE>
pub fn ConstraintAttribute_AttributeType::get_float_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__float_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__int_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"INT_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#INT_TYPE>
pub fn ConstraintAttribute_AttributeType::get_int_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__int_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__reference_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"REFERENCE_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#REFERENCE_TYPE>
pub fn ConstraintAttribute_AttributeType::get_reference_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__reference_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let f_constraint_attribute_attribute_type__string_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"STRING_TYPE",
  b"Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#STRING_TYPE>
pub fn ConstraintAttribute_AttributeType::get_string_type() -> ConstraintAttribute_AttributeType {
  match f_constraint_attribute_attribute_type__string_type.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConstraintAttribute_AttributeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConstraintAttribute_AttributeType::from_jobject(obj)
  }
}

///|
let m_constraint_attribute_attribute_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#valueOf(java.lang.String)>
pub fn ConstraintAttribute_AttributeType::value_of(
  name : String,
) -> ConstraintAttribute_AttributeType? {
  let args = m_constraint_attribute_attribute_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_constraint_attribute_attribute_type__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_constraint_attribute_attribute_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ConstraintAttribute_AttributeType::from_jobject(obj))
  }
}

///|
let m_constraint_attribute_attribute_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintAttribute$AttributeType", b"values",
  b"()[Landroidx/constraintlayout/widget/ConstraintAttribute$AttributeType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintAttribute.AttributeType#values()>
pub fn ConstraintAttribute_AttributeType::values() -> @JniRuntime.JObjectArray[
  ConstraintAttribute_AttributeType,
]? {
  let value = m_constraint_attribute_attribute_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintAttribute_AttributeType::cast(
  obj : T,
) -> ConstraintAttribute_AttributeType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ConstraintAttribute_AttributeType::name(
  self : ConstraintAttribute_AttributeType,
) -> String {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ConstraintAttribute_AttributeType::ordinal(
  self : ConstraintAttribute_AttributeType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ConstraintAttribute_AttributeType::to_string_(
  self : ConstraintAttribute_AttributeType,
) -> String {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConstraintAttribute_AttributeType::equals(
  self : ConstraintAttribute_AttributeType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ConstraintAttribute_AttributeType::hash_code(
  self : ConstraintAttribute_AttributeType,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ConstraintAttribute_AttributeType::clone(
  self : ConstraintAttribute_AttributeType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsConstraintAttribute_AttributeType] ConstraintAttribute_AttributeType::compare_to(
  self : ConstraintAttribute_AttributeType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_constraint_attribute_attribute_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ConstraintAttribute_AttributeType::declaring_class(
  self : ConstraintAttribute_AttributeType,
) -> @JavaLang.Class[ConstraintAttribute_AttributeType] {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ConstraintAttribute_AttributeType::finalize(
  self : ConstraintAttribute_AttributeType,
) -> Unit {
  let super_ : @JavaLang.Enum[ConstraintAttribute_AttributeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
