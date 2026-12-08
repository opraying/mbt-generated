///|
/// signature: Ljava/lang/Enum<Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact>
/// java: androidx.fragment.app.SpecialEffectsController$Operation$LifecycleImpact
pub struct SpecialEffectsController_Operation_LifecycleImpact(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_LifecycleImpact with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_LifecycleImpact with fn from_jobject(
  obj,
) {
  SpecialEffectsController_Operation_LifecycleImpact(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpecialEffectsController_Operation_LifecycleImpact with fn static_class_name() {
  Some(
    b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact",
  )
}

///|
pub impl Eq for SpecialEffectsController_Operation_LifecycleImpact with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SpecialEffectsController_Operation_LifecycleImpact with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpecialEffectsController_Operation_LifecycleImpact with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with Eq::{
  equal,
  not_equal,
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SpecialEffectsController_Operation_LifecycleImpact with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SpecialEffectsController_Operation_LifecycleImpact",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSpecialEffectsController_Operation_LifecycleImpact {
  fn as_special_effects_controller_operation_lifecycle_impact(Self) -> SpecialEffectsController_Operation_LifecycleImpact
}

///|
pub impl IsSpecialEffectsController_Operation_LifecycleImpact for SpecialEffectsController_Operation_LifecycleImpact with fn as_special_effects_controller_operation_lifecycle_impact(
  self,
) {
  self
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with IsSpecialEffectsController_Operation_LifecycleImpact::{
  as_special_effects_controller_operation_lifecycle_impact,
}

///|
pub impl @JavaIo.IsSerializable for SpecialEffectsController_Operation_LifecycleImpact with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for SpecialEffectsController_Operation_LifecycleImpact with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for SpecialEffectsController_Operation_LifecycleImpact with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for SpecialEffectsController_Operation_LifecycleImpact with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpecialEffectsController_Operation_LifecycleImpact with @JavaLang.IsObject::{
  as_object,
}

///|
let f_special_effects_controller_operation_lifecycle_impact__adding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"ADDING",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#ADDING>
pub fn SpecialEffectsController_Operation_LifecycleImpact::get_adding() -> SpecialEffectsController_Operation_LifecycleImpact {
  match
    f_special_effects_controller_operation_lifecycle_impact__adding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_lifecycle_impact__none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"NONE",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#NONE>
pub fn SpecialEffectsController_Operation_LifecycleImpact::get_none() -> SpecialEffectsController_Operation_LifecycleImpact {
  match
    f_special_effects_controller_operation_lifecycle_impact__none.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(obj)
  }
}

///|
let f_special_effects_controller_operation_lifecycle_impact__removing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"REMOVING",
  b"Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#REMOVING>
pub fn SpecialEffectsController_Operation_LifecycleImpact::get_removing() -> SpecialEffectsController_Operation_LifecycleImpact {
  match
    f_special_effects_controller_operation_lifecycle_impact__removing.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      SpecialEffectsController_Operation_LifecycleImpact::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation_lifecycle_impact__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"getEntries",
  b"()Lkotlin/enums/EnumEntries;", true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;>;
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#getEntries()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::entries() -> @KotlinEnums.EnumEntries[
  SpecialEffectsController_Operation_LifecycleImpact,
] {
  let value = m_special_effects_controller_operation_lifecycle_impact__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_special_effects_controller_operation_lifecycle_impact__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#valueOf(java.lang.String)>
pub fn SpecialEffectsController_Operation_LifecycleImpact::value_of(
  name : String,
) -> SpecialEffectsController_Operation_LifecycleImpact? {
  let args = m_special_effects_controller_operation_lifecycle_impact__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_special_effects_controller_operation_lifecycle_impact__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_special_effects_controller_operation_lifecycle_impact__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(
        SpecialEffectsController_Operation_LifecycleImpact::from_jobject(obj),
      )
  }
}

///|
let m_special_effects_controller_operation_lifecycle_impact__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact", b"values",
  b"()[Landroidx/fragment/app/SpecialEffectsController$Operation$LifecycleImpact;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/SpecialEffectsController.Operation.LifecycleImpact#values()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::values() -> @JniRuntime.JObjectArray[
  SpecialEffectsController_Operation_LifecycleImpact,
]? {
  let value = m_special_effects_controller_operation_lifecycle_impact__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpecialEffectsController_Operation_LifecycleImpact::cast(
  obj : T,
) -> SpecialEffectsController_Operation_LifecycleImpact? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::name(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> String {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::ordinal(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::to_string_(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> String {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpecialEffectsController_Operation_LifecycleImpact::equals(
  self : SpecialEffectsController_Operation_LifecycleImpact,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::hash_code(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::clone(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSpecialEffectsController_Operation_LifecycleImpact] SpecialEffectsController_Operation_LifecycleImpact::compare_to(
  self : SpecialEffectsController_Operation_LifecycleImpact,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.compare_to(
    o.as_special_effects_controller_operation_lifecycle_impact(),
  )
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::declaring_class(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> @JavaLang.Class[SpecialEffectsController_Operation_LifecycleImpact] {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SpecialEffectsController_Operation_LifecycleImpact::finalize(
  self : SpecialEffectsController_Operation_LifecycleImpact,
) -> Unit {
  let super_ : @JavaLang.Enum[
    SpecialEffectsController_Operation_LifecycleImpact,
  ] = @JavaLang.Enum::from_jobject(self.0)
  super_.finalize()
}
