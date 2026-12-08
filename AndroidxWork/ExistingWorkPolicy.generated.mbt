///|
/// signature: Ljava/lang/Enum<Landroidx/work/ExistingWorkPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy>
/// java: androidx.work.ExistingWorkPolicy
pub struct ExistingWorkPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExistingWorkPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExistingWorkPolicy with fn from_jobject(obj) {
  ExistingWorkPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExistingWorkPolicy with fn static_class_name() {
  Some(b"androidx/work/ExistingWorkPolicy")
}

///|
pub impl Eq for ExistingWorkPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExistingWorkPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExistingWorkPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExistingWorkPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExistingWorkPolicy with Eq::{equal, not_equal}

///|
pub extend ExistingWorkPolicy with Hash::{hash_combine, hash}

///|
pub extend ExistingWorkPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for ExistingWorkPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExistingWorkPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExistingWorkPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsExistingWorkPolicy {
  fn as_existing_work_policy(Self) -> ExistingWorkPolicy
}

///|
pub impl IsExistingWorkPolicy for ExistingWorkPolicy with fn as_existing_work_policy(
  self,
) {
  self
}

///|
pub extend ExistingWorkPolicy with IsExistingWorkPolicy::{
  as_existing_work_policy,
}

///|
pub impl @JavaIo.IsSerializable for ExistingWorkPolicy with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ExistingWorkPolicy with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for ExistingWorkPolicy with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend ExistingWorkPolicy with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for ExistingWorkPolicy with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend ExistingWorkPolicy with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for ExistingWorkPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExistingWorkPolicy with @JavaLang.IsObject::{as_object}

///|
let f_existing_work_policy__append : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingWorkPolicy", b"APPEND", b"Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#APPEND>
pub fn ExistingWorkPolicy::get_append() -> ExistingWorkPolicy {
  match f_existing_work_policy__append.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_work_policy__append_or_replace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingWorkPolicy", b"APPEND_OR_REPLACE", b"Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#APPEND_OR_REPLACE>
pub fn ExistingWorkPolicy::get_append_or_replace() -> ExistingWorkPolicy {
  match f_existing_work_policy__append_or_replace.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_work_policy__keep : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingWorkPolicy", b"KEEP", b"Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#KEEP>
pub fn ExistingWorkPolicy::get_keep() -> ExistingWorkPolicy {
  match f_existing_work_policy__keep.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingWorkPolicy::from_jobject(obj)
  }
}

///|
let f_existing_work_policy__replace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/ExistingWorkPolicy", b"REPLACE", b"Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#REPLACE>
pub fn ExistingWorkPolicy::get_replace() -> ExistingWorkPolicy {
  match f_existing_work_policy__replace.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ExistingWorkPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ExistingWorkPolicy::from_jobject(obj)
  }
}

///|
let m_existing_work_policy__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingWorkPolicy", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/ExistingWorkPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#getEntries()>
pub fn ExistingWorkPolicy::entries() -> @KotlinEnums.EnumEntries[
  ExistingWorkPolicy,
] {
  let value = m_existing_work_policy__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_existing_work_policy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingWorkPolicy", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#valueOf(java.lang.String)>
pub fn ExistingWorkPolicy::value_of(name : String) -> ExistingWorkPolicy? {
  let args = m_existing_work_policy__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_existing_work_policy__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_existing_work_policy__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(ExistingWorkPolicy::from_jobject(obj))
  }
}

///|
let m_existing_work_policy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ExistingWorkPolicy", b"values", b"()[Landroidx/work/ExistingWorkPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExistingWorkPolicy#values()>
pub fn ExistingWorkPolicy::values() -> @JniRuntime.JObjectArray[
  ExistingWorkPolicy,
]? {
  let value = m_existing_work_policy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExistingWorkPolicy::cast(
  obj : T,
) -> ExistingWorkPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn ExistingWorkPolicy::name(self : ExistingWorkPolicy) -> String {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn ExistingWorkPolicy::ordinal(self : ExistingWorkPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn ExistingWorkPolicy::to_string_(self : ExistingWorkPolicy) -> String {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ExistingWorkPolicy::equals(
  self : ExistingWorkPolicy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn ExistingWorkPolicy::hash_code(self : ExistingWorkPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn ExistingWorkPolicy::clone(
  self : ExistingWorkPolicy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsExistingWorkPolicy] ExistingWorkPolicy::compare_to(
  self : ExistingWorkPolicy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_existing_work_policy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn ExistingWorkPolicy::declaring_class(
  self : ExistingWorkPolicy,
) -> @JavaLang.Class[ExistingWorkPolicy] {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn ExistingWorkPolicy::finalize(self : ExistingWorkPolicy) -> Unit {
  let super_ : @JavaLang.Enum[ExistingWorkPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
