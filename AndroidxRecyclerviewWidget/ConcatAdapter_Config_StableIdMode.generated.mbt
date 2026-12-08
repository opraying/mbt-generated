///|
/// Defines how `ConcatAdapter` handle stable ids (`Adapter#hasStableIds()`).
/// signature: Ljava/lang/Enum<Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode>
/// java: androidx.recyclerview.widget.ConcatAdapter$Config$StableIdMode
pub struct ConcatAdapter_Config_StableIdMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_StableIdMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_StableIdMode with fn from_jobject(
  obj,
) {
  ConcatAdapter_Config_StableIdMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_StableIdMode with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode")
}

///|
pub impl Eq for ConcatAdapter_Config_StableIdMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConcatAdapter_Config_StableIdMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConcatAdapter_Config_StableIdMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConcatAdapter_Config_StableIdMode with Eq::{equal, not_equal}

///|
pub extend ConcatAdapter_Config_StableIdMode with Hash::{hash_combine, hash}

///|
pub extend ConcatAdapter_Config_StableIdMode with Show::{output, to_string}

///|
pub impl @debug.Debug for ConcatAdapter_Config_StableIdMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConcatAdapter_Config_StableIdMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsConcatAdapter_Config_StableIdMode {
  fn as_concat_adapter_config_stable_id_mode(Self) -> ConcatAdapter_Config_StableIdMode
}

///|
pub impl IsConcatAdapter_Config_StableIdMode for ConcatAdapter_Config_StableIdMode with fn as_concat_adapter_config_stable_id_mode(
  self,
) {
  self
}

///|
pub extend ConcatAdapter_Config_StableIdMode with IsConcatAdapter_Config_StableIdMode::{
  as_concat_adapter_config_stable_id_mode,
}

///|
pub impl @JavaIo.IsSerializable for ConcatAdapter_Config_StableIdMode with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ConcatAdapter_Config_StableIdMode with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ConcatAdapter_Config_StableIdMode with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ConcatAdapter_Config_StableIdMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config_StableIdMode with @JavaLang.IsObject::{
  as_object,
}

///|
let f_concat_adapter_config_stable_id_mode__isolated_stable_ids : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode", b"ISOLATED_STABLE_IDS",
  b"Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode#ISOLATED_STABLE_IDS>
pub fn ConcatAdapter_Config_StableIdMode::get_isolated_stable_ids() -> ConcatAdapter_Config_StableIdMode {
  match
    f_concat_adapter_config_stable_id_mode__isolated_stable_ids.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_StableIdMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_StableIdMode::from_jobject(obj)
  }
}

///|
let f_concat_adapter_config_stable_id_mode__no_stable_ids : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode", b"NO_STABLE_IDS",
  b"Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode#NO_STABLE_IDS>
pub fn ConcatAdapter_Config_StableIdMode::get_no_stable_ids() -> ConcatAdapter_Config_StableIdMode {
  match f_concat_adapter_config_stable_id_mode__no_stable_ids.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_StableIdMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_StableIdMode::from_jobject(obj)
  }
}

///|
let f_concat_adapter_config_stable_id_mode__shared_stable_ids : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode", b"SHARED_STABLE_IDS",
  b"Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode#SHARED_STABLE_IDS>
pub fn ConcatAdapter_Config_StableIdMode::get_shared_stable_ids() -> ConcatAdapter_Config_StableIdMode {
  match
    f_concat_adapter_config_stable_id_mode__shared_stable_ids.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_StableIdMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_StableIdMode::from_jobject(obj)
  }
}

///|
let m_concat_adapter_config_stable_id_mode__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode#valueOf(java.lang.String)>
pub fn ConcatAdapter_Config_StableIdMode::value_of(
  name : String,
) -> ConcatAdapter_Config_StableIdMode? {
  let args = m_concat_adapter_config_stable_id_mode__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_concat_adapter_config_stable_id_mode__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_concat_adapter_config_stable_id_mode__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ConcatAdapter_Config_StableIdMode::from_jobject(obj))
  }
}

///|
let m_concat_adapter_config_stable_id_mode__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode", b"values", b"()[Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.StableIdMode#values()>
pub fn ConcatAdapter_Config_StableIdMode::values() -> @JniRuntime.JObjectArray[
  ConcatAdapter_Config_StableIdMode,
]? {
  let value = m_concat_adapter_config_stable_id_mode__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConcatAdapter_Config_StableIdMode::cast(
  obj : T,
) -> ConcatAdapter_Config_StableIdMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ConcatAdapter_Config_StableIdMode::name(
  self : ConcatAdapter_Config_StableIdMode,
) -> String {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ConcatAdapter_Config_StableIdMode::ordinal(
  self : ConcatAdapter_Config_StableIdMode,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ConcatAdapter_Config_StableIdMode::to_string_(
  self : ConcatAdapter_Config_StableIdMode,
) -> String {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ConcatAdapter_Config_StableIdMode::equals(
  self : ConcatAdapter_Config_StableIdMode,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ConcatAdapter_Config_StableIdMode::hash_code(
  self : ConcatAdapter_Config_StableIdMode,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ConcatAdapter_Config_StableIdMode::clone(
  self : ConcatAdapter_Config_StableIdMode,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsConcatAdapter_Config_StableIdMode] ConcatAdapter_Config_StableIdMode::compare_to(
  self : ConcatAdapter_Config_StableIdMode,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_concat_adapter_config_stable_id_mode())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ConcatAdapter_Config_StableIdMode::declaring_class(
  self : ConcatAdapter_Config_StableIdMode,
) -> @JavaLang.Class[ConcatAdapter_Config_StableIdMode] {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ConcatAdapter_Config_StableIdMode::finalize(
  self : ConcatAdapter_Config_StableIdMode,
) -> Unit {
  let super_ : @JavaLang.Enum[ConcatAdapter_Config_StableIdMode] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
