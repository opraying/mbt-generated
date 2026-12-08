///|
/// signature: Ljava/lang/Enum<Landroidx/work/ExistingPeriodicWorkPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy>
/// java: androidx.work.ExistingPeriodicWorkPolicy
pub struct ExistingPeriodicWorkPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExistingPeriodicWorkPolicy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExistingPeriodicWorkPolicy with fn from_jobject(
  obj,
) {
  ExistingPeriodicWorkPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExistingPeriodicWorkPolicy with fn static_class_name() {
  Some(b"androidx/work/ExistingPeriodicWorkPolicy")
}

///|
pub impl Eq for ExistingPeriodicWorkPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExistingPeriodicWorkPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExistingPeriodicWorkPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExistingPeriodicWorkPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExistingPeriodicWorkPolicy with Eq::{equal, not_equal}

///|
pub extend ExistingPeriodicWorkPolicy with Hash::{hash_combine, hash}

///|
pub extend ExistingPeriodicWorkPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for ExistingPeriodicWorkPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExistingPeriodicWorkPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExistingPeriodicWorkPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsExistingPeriodicWorkPolicy {
  fn as_existing_periodic_work_policy(Self) -> ExistingPeriodicWorkPolicy
}

///|
pub impl IsExistingPeriodicWorkPolicy for ExistingPeriodicWorkPolicy with fn as_existing_periodic_work_policy(
  self,
) {
  self
}

///|
pub extend ExistingPeriodicWorkPolicy with IsExistingPeriodicWorkPolicy::{
  as_existing_periodic_work_policy,
}

///|
pub impl @JavaIo.IsSerializable for ExistingPeriodicWorkPolicy with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ExistingPeriodicWorkPolicy with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for ExistingPeriodicWorkPolicy with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ExistingPeriodicWorkPolicy with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for ExistingPeriodicWorkPolicy with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ExistingPeriodicWorkPolicy with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ExistingPeriodicWorkPolicy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExistingPeriodicWorkPolicy with @JavaLang.IsObject::{as_object}

///|
let f_existing_periodic_work_policy__cancel_and_reenqueue : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"CANCEL_AND_REENQUEUE", b"Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#CANCEL_AND_REENQUEUE>
pub fn ExistingPeriodicWorkPolicy::get_cancel_and_reenqueue() -> ExistingPeriodicWorkPolicy {
  match f_existing_periodic_work_policy__cancel_and_reenqueue.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingPeriodicWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingPeriodicWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_periodic_work_policy__keep : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"KEEP", b"Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#KEEP>
pub fn ExistingPeriodicWorkPolicy::get_keep() -> ExistingPeriodicWorkPolicy {
  match f_existing_periodic_work_policy__keep.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingPeriodicWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingPeriodicWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_periodic_work_policy__replace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"REPLACE", b"Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#REPLACE>
pub fn ExistingPeriodicWorkPolicy::get_replace() -> ExistingPeriodicWorkPolicy {
  match f_existing_periodic_work_policy__replace.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingPeriodicWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingPeriodicWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_periodic_work_policy__update : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"UPDATE", b"Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#UPDATE>
pub fn ExistingPeriodicWorkPolicy::get_update() -> ExistingPeriodicWorkPolicy {
  match f_existing_periodic_work_policy__update.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingPeriodicWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingPeriodicWorkPolicy::from_jobject(obj)
  }
}

///|
let m_existing_periodic_work_policy__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/ExistingPeriodicWorkPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#getEntries()>
pub fn ExistingPeriodicWorkPolicy::entries() -> @KotlinEnums.EnumEntries[
  ExistingPeriodicWorkPolicy,
] {
  let value = m_existing_periodic_work_policy__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_existing_periodic_work_policy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#valueOf(java.lang.String)>
pub fn ExistingPeriodicWorkPolicy::value_of(
  name : String,
) -> ExistingPeriodicWorkPolicy? {
  let args = m_existing_periodic_work_policy__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_existing_periodic_work_policy__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_existing_periodic_work_policy__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ExistingPeriodicWorkPolicy::from_jobject(obj))
  }
}

///|
let m_existing_periodic_work_policy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingPeriodicWorkPolicy", b"values", b"()[Landroidx/work/ExistingPeriodicWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingPeriodicWorkPolicy#values()>
pub fn ExistingPeriodicWorkPolicy::values() -> @JniRuntime.JObjectArray[
  ExistingPeriodicWorkPolicy,
]? {
  let value = m_existing_periodic_work_policy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExistingPeriodicWorkPolicy::cast(
  obj : T,
) -> ExistingPeriodicWorkPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ExistingPeriodicWorkPolicy::name(
  self : ExistingPeriodicWorkPolicy,
) -> String {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ExistingPeriodicWorkPolicy::ordinal(
  self : ExistingPeriodicWorkPolicy,
) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ExistingPeriodicWorkPolicy::to_string_(
  self : ExistingPeriodicWorkPolicy,
) -> String {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ExistingPeriodicWorkPolicy::equals(
  self : ExistingPeriodicWorkPolicy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ExistingPeriodicWorkPolicy::hash_code(
  self : ExistingPeriodicWorkPolicy,
) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ExistingPeriodicWorkPolicy::clone(
  self : ExistingPeriodicWorkPolicy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsExistingPeriodicWorkPolicy] ExistingPeriodicWorkPolicy::compare_to(
  self : ExistingPeriodicWorkPolicy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_existing_periodic_work_policy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ExistingPeriodicWorkPolicy::declaring_class(
  self : ExistingPeriodicWorkPolicy,
) -> @JavaLang.Class[ExistingPeriodicWorkPolicy] {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ExistingPeriodicWorkPolicy::finalize(
  self : ExistingPeriodicWorkPolicy,
) -> Unit {
  let super_ : @JavaLang.Enum[ExistingPeriodicWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
