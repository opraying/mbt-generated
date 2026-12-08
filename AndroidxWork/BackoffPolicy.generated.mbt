///|
/// signature: Ljava/lang/Enum<Landroidx/work/BackoffPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy>
/// java: androidx.work.BackoffPolicy
pub struct BackoffPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackoffPolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackoffPolicy with fn from_jobject(obj) {
  BackoffPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackoffPolicy with fn static_class_name() {
  Some(b"androidx/work/BackoffPolicy")
}

///|
pub impl Eq for BackoffPolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackoffPolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackoffPolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackoffPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackoffPolicy with Eq::{equal, not_equal}

///|
pub extend BackoffPolicy with Hash::{hash_combine, hash}

///|
pub extend BackoffPolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for BackoffPolicy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackoffPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackoffPolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackoffPolicy {
  fn as_backoff_policy(Self) -> BackoffPolicy
}

///|
pub impl IsBackoffPolicy for BackoffPolicy with fn as_backoff_policy(self) {
  self
}

///|
pub extend BackoffPolicy with IsBackoffPolicy::{as_backoff_policy}

///|
pub impl @JavaIo.IsSerializable for BackoffPolicy with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BackoffPolicy with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for BackoffPolicy with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend BackoffPolicy with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for BackoffPolicy with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend BackoffPolicy with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for BackoffPolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackoffPolicy with @JavaLang.IsObject::{as_object}

///|
let f_backoff_policy__exponential : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/BackoffPolicy", b"EXPONENTIAL", b"Landroidx/work/BackoffPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy#EXPONENTIAL>
pub fn BackoffPolicy::get_exponential() -> BackoffPolicy {
  match f_backoff_policy__exponential.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BackoffPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BackoffPolicy::from_jobject(obj)
  }
}

///|
let f_backoff_policy__linear : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/BackoffPolicy", b"LINEAR", b"Landroidx/work/BackoffPolicy;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy#LINEAR>
pub fn BackoffPolicy::get_linear() -> BackoffPolicy {
  match f_backoff_policy__linear.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BackoffPolicy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BackoffPolicy::from_jobject(obj)
  }
}

///|
let m_backoff_policy__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/BackoffPolicy", b"getEntries", b"()Lkotlin/enums/EnumEntries;",
  true,
)

///|
/// signature: ()Lkotlin/enums/EnumEntries<Landroidx/work/BackoffPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy#getEntries()>
pub fn BackoffPolicy::entries() -> @KotlinEnums.EnumEntries[BackoffPolicy] {
  let value = m_backoff_policy__entries.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinEnums.EnumEntries::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinEnums.EnumEntries::from_jobject(obj)
  }
}

///|
let m_backoff_policy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/BackoffPolicy", b"valueOf", b"(Ljava/lang/String;)Landroidx/work/BackoffPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy#valueOf(java.lang.String)>
pub fn BackoffPolicy::value_of(name : String) -> BackoffPolicy? {
  let args = m_backoff_policy__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_backoff_policy__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_backoff_policy__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(BackoffPolicy::from_jobject(obj))
  }
}

///|
let m_backoff_policy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/BackoffPolicy", b"values", b"()[Landroidx/work/BackoffPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/BackoffPolicy#values()>
pub fn BackoffPolicy::values() -> @JniRuntime.JObjectArray[BackoffPolicy]? {
  let value = m_backoff_policy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BackoffPolicy::cast(
  obj : T,
) -> BackoffPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn BackoffPolicy::name(self : BackoffPolicy) -> String {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn BackoffPolicy::ordinal(self : BackoffPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn BackoffPolicy::to_string_(self : BackoffPolicy) -> String {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BackoffPolicy::equals(
  self : BackoffPolicy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn BackoffPolicy::hash_code(self : BackoffPolicy) -> Int32 {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn BackoffPolicy::clone(
  self : BackoffPolicy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsBackoffPolicy] BackoffPolicy::compare_to(
  self : BackoffPolicy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_backoff_policy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn BackoffPolicy::declaring_class(
  self : BackoffPolicy,
) -> @JavaLang.Class[BackoffPolicy] {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn BackoffPolicy::finalize(self : BackoffPolicy) -> Unit {
  let super_ : @JavaLang.Enum[BackoffPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
