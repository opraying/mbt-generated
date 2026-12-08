///|
/// signature: Ljava/lang/Enum<Landroidx/wear/watchface/complications/data/ComplicationType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType>
/// java: androidx.wear.watchface.complications.data.ComplicationType
pub struct ComplicationType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationType with fn from_jobject(obj) {
  ComplicationType(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationType with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationType")
}

///|
pub impl Eq for ComplicationType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationType with Eq::{equal, not_equal}

///|
pub extend ComplicationType with Hash::{hash_combine, hash}

///|
pub extend ComplicationType with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationType with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationType {
  fn as_complication_type(Self) -> ComplicationType
}

///|
pub impl IsComplicationType for ComplicationType with fn as_complication_type(
  self,
) {
  self
}

///|
pub extend ComplicationType with IsComplicationType::{as_complication_type}

///|
pub impl @JavaIo.IsSerializable for ComplicationType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ComplicationType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ComplicationType with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ComplicationType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ComplicationType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ComplicationType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ComplicationType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationType with @JavaLang.IsObject::{as_object}

///|
let f_complication_type__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"Companion", b"Landroidx/wear/watchface/complications/data/ComplicationType$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#Companion>
pub fn ComplicationType::get_companion() -> ComplicationType_Companion {
  match f_complication_type__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType_Companion::from_jobject(obj)
  }
}

///|
let f_complication_type__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"EMPTY", b"Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#EMPTY>
pub fn ComplicationType::get_empty() -> ComplicationType {
  match f_complication_type__empty.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__goal_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"GOAL_PROGRESS",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#GOAL_PROGRESS>
pub fn ComplicationType::get_goal_progress() -> ComplicationType {
  match f_complication_type__goal_progress.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__long_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"LONG_TEXT", b"Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#LONG_TEXT>
pub fn ComplicationType::get_long_text() -> ComplicationType {
  match f_complication_type__long_text.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__monochromatic_image : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"MONOCHROMATIC_IMAGE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#MONOCHROMATIC_IMAGE>
pub fn ComplicationType::get_monochromatic_image() -> ComplicationType {
  match f_complication_type__monochromatic_image.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__not_configured : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"NOT_CONFIGURED",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#NOT_CONFIGURED>
pub fn ComplicationType::get_not_configured() -> ComplicationType {
  match f_complication_type__not_configured.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__no_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"NO_DATA", b"Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#NO_DATA>
pub fn ComplicationType::get_no_data() -> ComplicationType {
  match f_complication_type__no_data.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__no_permission : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"NO_PERMISSION",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#NO_PERMISSION>
pub fn ComplicationType::get_no_permission() -> ComplicationType {
  match f_complication_type__no_permission.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__photo_image : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"PHOTO_IMAGE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#PHOTO_IMAGE>
pub fn ComplicationType::get_photo_image() -> ComplicationType {
  match f_complication_type__photo_image.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__ranged_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"RANGED_VALUE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#RANGED_VALUE>
pub fn ComplicationType::get_ranged_value() -> ComplicationType {
  match f_complication_type__ranged_value.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__short_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"SHORT_TEXT",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#SHORT_TEXT>
pub fn ComplicationType::get_short_text() -> ComplicationType {
  match f_complication_type__short_text.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__small_image : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"SMALL_IMAGE",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#SMALL_IMAGE>
pub fn ComplicationType::get_small_image() -> ComplicationType {
  match f_complication_type__small_image.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let f_complication_type__weighted_elements : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"WEIGHTED_ELEMENTS",
  b"Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#WEIGHTED_ELEMENTS>
pub fn ComplicationType::get_weighted_elements() -> ComplicationType {
  match f_complication_type__weighted_elements.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_complication_type__from_wire_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"fromWireType",
  b"(I)Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#fromWireType(int)>
pub fn ComplicationType::from_wire_type(wire_type : Int32) -> ComplicationType {
  let value = m_complication_type__from_wire_type.invoke_static_obj_i32(
    wire_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationType::from_jobject(obj)
  }
}

///|
let m_complication_type__from_wire_type_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"fromWireTypeList",
  b"([I)Ljava/util/List;", true,
)

///|
/// signature: ([I)Ljava/util/List<Landroidx/wear/watchface/complications/data/ComplicationType;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#fromWireTypeList(int[])>
pub fn ComplicationType::from_wire_type_list(
  types : @JniRuntime.JIntArray,
) -> @JavaUtil.List[ComplicationType] {
  let value = m_complication_type__from_wire_type_list.invoke_static_obj_obj(
    types.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_complication_type__from_wire_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"fromWireTypes",
  b"([I)[Landroidx/wear/watchface/complications/data/ComplicationType;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#fromWireTypes(int[])>
pub fn ComplicationType::from_wire_types(
  types : @JniRuntime.JIntArray,
) -> @JniRuntime.JObjectArray[ComplicationType] {
  let value = m_complication_type__from_wire_types.invoke_static_obj_obj(
    types.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_complication_type__to_wire_complication_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"toWireComplicationType",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#toWireComplicationType()>
pub fn ComplicationType::to_wire_complication_type(
  self : ComplicationType,
) -> Int32 {
  let value = m_complication_type__to_wire_complication_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_complication_type__to_wire_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"toWireTypes",
  b"(Ljava/util/Collection;)[I", true,
)

///|
/// signature: (Ljava/util/Collection<+Landroidx/wear/watchface/complications/data/ComplicationType;>;)[I
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#toWireTypes(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] ComplicationType::to_wire_types(
  types : T,
) -> @JniRuntime.JIntArray {
  let value = m_complication_type__to_wire_types.invoke_static_obj_obj(
    types.as_collection().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_complication_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"valueOf", b"(Ljava/lang/String;)Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#valueOf(java.lang.String)>
pub fn ComplicationType::value_of(name : String) -> ComplicationType? {
  let args = m_complication_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_complication_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_complication_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ComplicationType::from_jobject(obj))
  }
}

///|
let m_complication_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationType", b"values", b"()[Landroidx/wear/watchface/complications/data/ComplicationType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationType#values()>
pub fn ComplicationType::values() -> @JniRuntime.JObjectArray[ComplicationType]? {
  let value = m_complication_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationType::cast(
  obj : T,
) -> ComplicationType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ComplicationType::name(self : ComplicationType) -> String {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ComplicationType::ordinal(self : ComplicationType) -> Int32 {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ComplicationType::to_string_(self : ComplicationType) -> String {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComplicationType::equals(
  self : ComplicationType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ComplicationType::hash_code(self : ComplicationType) -> Int32 {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ComplicationType::clone(
  self : ComplicationType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsComplicationType] ComplicationType::compare_to(
  self : ComplicationType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_complication_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ComplicationType::declaring_class(
  self : ComplicationType,
) -> @JavaLang.Class[ComplicationType] {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ComplicationType::finalize(self : ComplicationType) -> Unit {
  let super_ : @JavaLang.Enum[ComplicationType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
