///|
/// signature: Ljava/lang/Enum<Landroidx/work/OutOfQuotaPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy>
/// java: androidx.work.OutOfQuotaPolicy
pub struct OutOfQuotaPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutOfQuotaPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutOfQuotaPolicy with fn from_jobject(obj) {
  OutOfQuotaPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutOfQuotaPolicy with fn static_class_name() {
  Some(b"androidx/work/OutOfQuotaPolicy")
}

///|
pub impl Eq for OutOfQuotaPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutOfQuotaPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutOfQuotaPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutOfQuotaPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutOfQuotaPolicy with Eq::{equal, not_equal}

///|
pub extend OutOfQuotaPolicy with Hash::{hash_combine, hash}

///|
pub extend OutOfQuotaPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for OutOfQuotaPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutOfQuotaPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutOfQuotaPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutOfQuotaPolicy {
  fn as_out_of_quota_policy(Self) -> OutOfQuotaPolicy
}

///|
pub impl IsOutOfQuotaPolicy for OutOfQuotaPolicy with fn as_out_of_quota_policy(
  self,
) {
  self
}

///|
pub extend OutOfQuotaPolicy with IsOutOfQuotaPolicy::{as_out_of_quota_policy}

///|
pub impl @JavaIo.IsSerializable for OutOfQuotaPolicy with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend OutOfQuotaPolicy with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for OutOfQuotaPolicy with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend OutOfQuotaPolicy with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for OutOfQuotaPolicy with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend OutOfQuotaPolicy with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for OutOfQuotaPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutOfQuotaPolicy with @JavaLang.IsObject::{as_object}

///|
let f_out_of_quota_policy__drop_work_request : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/OutOfQuotaPolicy", b"DROP_WORK_REQUEST", b"Landroidx/work/OutOfQuotaPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy#DROP_WORK_REQUEST>
pub fn OutOfQuotaPolicy::get_drop_work_request() -> OutOfQuotaPolicy {
  match f_out_of_quota_policy__drop_work_request.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      OutOfQuotaPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OutOfQuotaPolicy::from_jobject(obj)
  }
}

///|
let f_out_of_quota_policy__run_as_non_expedited_work_request : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/OutOfQuotaPolicy", b"RUN_AS_NON_EXPEDITED_WORK_REQUEST", b"Landroidx/work/OutOfQuotaPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy#RUN_AS_NON_EXPEDITED_WORK_REQUEST>
pub fn OutOfQuotaPolicy::get_run_as_non_expedited_work_request() -> OutOfQuotaPolicy {
  match
    f_out_of_quota_policy__run_as_non_expedited_work_request.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      OutOfQuotaPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OutOfQuotaPolicy::from_jobject(obj)
  }
}

///|
let m_out_of_quota_policy__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OutOfQuotaPolicy", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/OutOfQuotaPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy#getEntries()>
pub fn OutOfQuotaPolicy::entries() -> @KotlinEnums.EnumEntries[OutOfQuotaPolicy] {
  let value = m_out_of_quota_policy__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_out_of_quota_policy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OutOfQuotaPolicy", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/OutOfQuotaPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy#valueOf(java.lang.String)>
pub fn OutOfQuotaPolicy::value_of(name : String) -> OutOfQuotaPolicy? {
  let args = m_out_of_quota_policy__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_out_of_quota_policy__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_out_of_quota_policy__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(OutOfQuotaPolicy::from_jobject(obj))
  }
}

///|
let m_out_of_quota_policy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OutOfQuotaPolicy", b"values", b"()[Landroidx/work/OutOfQuotaPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OutOfQuotaPolicy#values()>
pub fn OutOfQuotaPolicy::values() -> @JniRuntime.JObjectArray[OutOfQuotaPolicy]? {
  let value = m_out_of_quota_policy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OutOfQuotaPolicy::cast(
  obj : T,
) -> OutOfQuotaPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn OutOfQuotaPolicy::name(self : OutOfQuotaPolicy) -> String {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn OutOfQuotaPolicy::ordinal(self : OutOfQuotaPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn OutOfQuotaPolicy::to_string_(self : OutOfQuotaPolicy) -> String {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] OutOfQuotaPolicy::equals(
  self : OutOfQuotaPolicy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn OutOfQuotaPolicy::hash_code(self : OutOfQuotaPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn OutOfQuotaPolicy::clone(
  self : OutOfQuotaPolicy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsOutOfQuotaPolicy] OutOfQuotaPolicy::compare_to(
  self : OutOfQuotaPolicy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_out_of_quota_policy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn OutOfQuotaPolicy::declaring_class(
  self : OutOfQuotaPolicy,
) -> @JavaLang.Class[OutOfQuotaPolicy] {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn OutOfQuotaPolicy::finalize(self : OutOfQuotaPolicy) -> Unit {
  let super_ : @JavaLang.Enum[OutOfQuotaPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
