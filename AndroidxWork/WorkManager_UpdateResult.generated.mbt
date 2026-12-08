///|
/// signature: Ljava/lang/Enum<Landroidx/work/WorkManager$UpdateResult;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult>
/// java: androidx.work.WorkManager$UpdateResult
pub struct WorkManager_UpdateResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkManager_UpdateResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkManager_UpdateResult with fn from_jobject(
  obj,
) {
  WorkManager_UpdateResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkManager_UpdateResult with fn static_class_name() {
  Some(b"androidx/work/WorkManager$UpdateResult")
}

///|
pub impl Eq for WorkManager_UpdateResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkManager_UpdateResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkManager_UpdateResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkManager_UpdateResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkManager_UpdateResult with Eq::{equal, not_equal}

///|
pub extend WorkManager_UpdateResult with Hash::{hash_combine, hash}

///|
pub extend WorkManager_UpdateResult with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkManager_UpdateResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkManager_UpdateResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkManager_UpdateResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkManager_UpdateResult {
  fn as_work_manager_update_result(Self) -> WorkManager_UpdateResult
}

///|
pub impl IsWorkManager_UpdateResult for WorkManager_UpdateResult with fn as_work_manager_update_result(
  self,
) {
  self
}

///|
pub extend WorkManager_UpdateResult with IsWorkManager_UpdateResult::{
  as_work_manager_update_result,
}

///|
pub impl @JavaIo.IsSerializable for WorkManager_UpdateResult with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WorkManager_UpdateResult with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for WorkManager_UpdateResult with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend WorkManager_UpdateResult with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for WorkManager_UpdateResult with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend WorkManager_UpdateResult with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for WorkManager_UpdateResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkManager_UpdateResult with @JavaLang.IsObject::{as_object}

///|
let f_work_manager_update_result__applied_for_next_run : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"APPLIED_FOR_NEXT_RUN", b"Landroidx/work/WorkManager$UpdateResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#APPLIED_FOR_NEXT_RUN>
pub fn WorkManager_UpdateResult::get_applied_for_next_run() -> WorkManager_UpdateResult {
  match f_work_manager_update_result__applied_for_next_run.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkManager_UpdateResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager_UpdateResult::from_jobject(obj)
  }
}

///|
let f_work_manager_update_result__applied_immediately : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"APPLIED_IMMEDIATELY", b"Landroidx/work/WorkManager$UpdateResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#APPLIED_IMMEDIATELY>
pub fn WorkManager_UpdateResult::get_applied_immediately() -> WorkManager_UpdateResult {
  match f_work_manager_update_result__applied_immediately.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkManager_UpdateResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager_UpdateResult::from_jobject(obj)
  }
}

///|
let f_work_manager_update_result__not_applied : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"NOT_APPLIED", b"Landroidx/work/WorkManager$UpdateResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#NOT_APPLIED>
pub fn WorkManager_UpdateResult::get_not_applied() -> WorkManager_UpdateResult {
  match f_work_manager_update_result__not_applied.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkManager_UpdateResult::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkManager_UpdateResult::from_jobject(obj)
  }
}

///|
let m_work_manager_update_result__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/WorkManager$UpdateResult;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#getEntries()>
pub fn WorkManager_UpdateResult::entries() -> @KotlinEnums.EnumEntries[
  WorkManager_UpdateResult,
] {
  let value = m_work_manager_update_result__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_work_manager_update_result__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/WorkManager$UpdateResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#valueOf(java.lang.String)>
pub fn WorkManager_UpdateResult::value_of(
  name : String,
) -> WorkManager_UpdateResult? {
  let args = m_work_manager_update_result__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_work_manager_update_result__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_work_manager_update_result__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(WorkManager_UpdateResult::from_jobject(obj))
  }
}

///|
let m_work_manager_update_result__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkManager$UpdateResult", b"values", b"()[Landroidx/work/WorkManager$UpdateResult;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkManager.UpdateResult#values()>
pub fn WorkManager_UpdateResult::values() -> @JniRuntime.JObjectArray[
  WorkManager_UpdateResult,
]? {
  let value = m_work_manager_update_result__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkManager_UpdateResult::cast(
  obj : T,
) -> WorkManager_UpdateResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn WorkManager_UpdateResult::name(
  self : WorkManager_UpdateResult,
) -> String {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn WorkManager_UpdateResult::ordinal(
  self : WorkManager_UpdateResult,
) -> Int32 {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn WorkManager_UpdateResult::to_string_(
  self : WorkManager_UpdateResult,
) -> String {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] WorkManager_UpdateResult::equals(
  self : WorkManager_UpdateResult,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn WorkManager_UpdateResult::hash_code(
  self : WorkManager_UpdateResult,
) -> Int32 {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn WorkManager_UpdateResult::clone(
  self : WorkManager_UpdateResult,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsWorkManager_UpdateResult] WorkManager_UpdateResult::compare_to(
  self : WorkManager_UpdateResult,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_work_manager_update_result())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn WorkManager_UpdateResult::declaring_class(
  self : WorkManager_UpdateResult,
) -> @JavaLang.Class[WorkManager_UpdateResult] {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn WorkManager_UpdateResult::finalize(
  self : WorkManager_UpdateResult,
) -> Unit {
  let super_ : @JavaLang.Enum[WorkManager_UpdateResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
