///|
/// Defines how this Adapter wants to restore its state after a view reconstruction (e.g.
/// signature: Ljava/lang/Enum<Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy>
/// java: androidx.recyclerview.widget.RecyclerView$Adapter$StateRestorationPolicy
pub struct RecyclerView_Adapter_StateRestorationPolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Adapter_StateRestorationPolicy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Adapter_StateRestorationPolicy with fn from_jobject(
  obj,
) {
  RecyclerView_Adapter_StateRestorationPolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_Adapter_StateRestorationPolicy with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy",
  )
}

///|
pub impl Eq for RecyclerView_Adapter_StateRestorationPolicy with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_Adapter_StateRestorationPolicy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_Adapter_StateRestorationPolicy with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_Adapter_StateRestorationPolicy with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_Adapter_StateRestorationPolicy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_Adapter_StateRestorationPolicy {
  fn as_recycler_view_adapter_state_restoration_policy(Self) -> RecyclerView_Adapter_StateRestorationPolicy
}

///|
pub impl IsRecyclerView_Adapter_StateRestorationPolicy for RecyclerView_Adapter_StateRestorationPolicy with fn as_recycler_view_adapter_state_restoration_policy(
  self,
) {
  self
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with IsRecyclerView_Adapter_StateRestorationPolicy::{
  as_recycler_view_adapter_state_restoration_policy,
}

///|
pub impl @JavaIo.IsSerializable for RecyclerView_Adapter_StateRestorationPolicy with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RecyclerView_Adapter_StateRestorationPolicy with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RecyclerView_Adapter_StateRestorationPolicy with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_Adapter_StateRestorationPolicy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_Adapter_StateRestorationPolicy with @JavaLang.IsObject::{
  as_object,
}

///|
let f_recycler_view_adapter_state_restoration_policy__allow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy", b"ALLOW",
  b"Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy#ALLOW>
pub fn RecyclerView_Adapter_StateRestorationPolicy::get_allow() -> RecyclerView_Adapter_StateRestorationPolicy {
  match
    f_recycler_view_adapter_state_restoration_policy__allow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Adapter_StateRestorationPolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_Adapter_StateRestorationPolicy::from_jobject(obj)
  }
}

///|
let f_recycler_view_adapter_state_restoration_policy__prevent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy", b"PREVENT",
  b"Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy#PREVENT>
pub fn RecyclerView_Adapter_StateRestorationPolicy::get_prevent() -> RecyclerView_Adapter_StateRestorationPolicy {
  match
    f_recycler_view_adapter_state_restoration_policy__prevent.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Adapter_StateRestorationPolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_Adapter_StateRestorationPolicy::from_jobject(obj)
  }
}

///|
let f_recycler_view_adapter_state_restoration_policy__prevent_when_empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy", b"PREVENT_WHEN_EMPTY",
  b"Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy#PREVENT_WHEN_EMPTY>
pub fn RecyclerView_Adapter_StateRestorationPolicy::get_prevent_when_empty() -> RecyclerView_Adapter_StateRestorationPolicy {
  match
    f_recycler_view_adapter_state_restoration_policy__prevent_when_empty.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RecyclerView_Adapter_StateRestorationPolicy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RecyclerView_Adapter_StateRestorationPolicy::from_jobject(obj)
  }
}

///|
let m_recycler_view_adapter_state_restoration_policy__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy", b"valueOf",
  b"(Ljava/lang/String;)Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy#valueOf(java.lang.String)>
pub fn RecyclerView_Adapter_StateRestorationPolicy::value_of(
  name : String,
) -> RecyclerView_Adapter_StateRestorationPolicy? {
  let args = m_recycler_view_adapter_state_restoration_policy__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_recycler_view_adapter_state_restoration_policy__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_recycler_view_adapter_state_restoration_policy__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(RecyclerView_Adapter_StateRestorationPolicy::from_jobject(obj))
  }
}

///|
let m_recycler_view_adapter_state_restoration_policy__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy", b"values",
  b"()[Landroidx/recyclerview/widget/RecyclerView$Adapter$StateRestorationPolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.Adapter.StateRestorationPolicy#values()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::values() -> @JniRuntime.JObjectArray[
  RecyclerView_Adapter_StateRestorationPolicy,
]? {
  let value = m_recycler_view_adapter_state_restoration_policy__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_Adapter_StateRestorationPolicy::cast(
  obj : T,
) -> RecyclerView_Adapter_StateRestorationPolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::name(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> String {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::ordinal(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> Int32 {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::to_string_(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> String {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RecyclerView_Adapter_StateRestorationPolicy::equals(
  self : RecyclerView_Adapter_StateRestorationPolicy,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::hash_code(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> Int32 {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::clone(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRecyclerView_Adapter_StateRestorationPolicy] RecyclerView_Adapter_StateRestorationPolicy::compare_to(
  self : RecyclerView_Adapter_StateRestorationPolicy,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_recycler_view_adapter_state_restoration_policy())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::declaring_class(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> @JavaLang.Class[RecyclerView_Adapter_StateRestorationPolicy] {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RecyclerView_Adapter_StateRestorationPolicy::finalize(
  self : RecyclerView_Adapter_StateRestorationPolicy,
) -> Unit {
  let super_ : @JavaLang.Enum[RecyclerView_Adapter_StateRestorationPolicy] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
