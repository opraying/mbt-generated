///|
/// Callback class to be used by the `androidx.recyclerview.widget.RecyclerView.Adapter` associated with the `PreferenceScreen`, used to determine when two `Preference` objects are semantically
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.PreferenceComparisonCallback>
/// java: androidx.preference.PreferenceManager$PreferenceComparisonCallback
pub struct PreferenceManager_PreferenceComparisonCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_PreferenceComparisonCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_PreferenceComparisonCallback with fn from_jobject(
  obj,
) {
  PreferenceManager_PreferenceComparisonCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_PreferenceComparisonCallback with fn static_class_name() {
  Some(b"androidx/preference/PreferenceManager$PreferenceComparisonCallback")
}

///|
pub impl Eq for PreferenceManager_PreferenceComparisonCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager_PreferenceComparisonCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager_PreferenceComparisonCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceManager_PreferenceComparisonCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceManager_PreferenceComparisonCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceManager_PreferenceComparisonCallback {
  fn as_preference_manager_preference_comparison_callback(Self) -> PreferenceManager_PreferenceComparisonCallback
}

///|
pub impl IsPreferenceManager_PreferenceComparisonCallback for PreferenceManager_PreferenceComparisonCallback with fn as_preference_manager_preference_comparison_callback(
  self,
) {
  self
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with IsPreferenceManager_PreferenceComparisonCallback::{
  as_preference_manager_preference_comparison_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceManager_PreferenceComparisonCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager_PreferenceComparisonCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_manager_preference_comparison_callback__are_preference_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$PreferenceComparisonCallback", b"arePreferenceContentsTheSame",
  b"(Landroidx/preference/Preference;Landroidx/preference/Preference;)Z", false,
)

///|
/// Called to determine if two `Preference` objects will display the same data
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.PreferenceComparisonCallback#arePreferenceContentsTheSame(androidx.preference.Preference,%20androidx.preference.Preference)>
pub fn[T0 : IsPreference, T1 : IsPreference] PreferenceManager_PreferenceComparisonCallback::are_preference_contents_the_same(
  self : PreferenceManager_PreferenceComparisonCallback,
  p1 : T0,
  p2 : T1,
) -> Bool {
  let args = m_preference_manager_preference_comparison_callback__are_preference_contents_the_same.borrow_args(
    2,
  )
  let held0 = p1.as_preference().as_jobject()
  args.set_obj(0, held0)
  let held1 = p2.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_manager_preference_comparison_callback__are_preference_contents_the_same.invoke_bool(
    self.0,
    args,
  )
  m_preference_manager_preference_comparison_callback__are_preference_contents_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_preference_manager_preference_comparison_callback__are_preference_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$PreferenceComparisonCallback", b"arePreferenceItemsTheSame",
  b"(Landroidx/preference/Preference;Landroidx/preference/Preference;)Z", false,
)

///|
/// Called to determine if two `Preference` objects represent the same item
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.PreferenceComparisonCallback#arePreferenceItemsTheSame(androidx.preference.Preference,%20androidx.preference.Preference)>
pub fn[T0 : IsPreference, T1 : IsPreference] PreferenceManager_PreferenceComparisonCallback::are_preference_items_the_same(
  self : PreferenceManager_PreferenceComparisonCallback,
  p1 : T0,
  p2 : T1,
) -> Bool {
  let args = m_preference_manager_preference_comparison_callback__are_preference_items_the_same.borrow_args(
    2,
  )
  let held0 = p1.as_preference().as_jobject()
  args.set_obj(0, held0)
  let held1 = p2.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_manager_preference_comparison_callback__are_preference_items_the_same.invoke_bool(
    self.0,
    args,
  )
  m_preference_manager_preference_comparison_callback__are_preference_items_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_preference_manager_preference_comparison_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$PreferenceComparisonCallback", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.PreferenceComparisonCallback#PreferenceComparisonCallback()>
pub fn PreferenceManager_PreferenceComparisonCallback::new() -> PreferenceManager_PreferenceComparisonCallback {
  let made = m_preference_manager_preference_comparison_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      PreferenceManager_PreferenceComparisonCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceManager_PreferenceComparisonCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager_PreferenceComparisonCallback::cast(
  obj : T,
) -> PreferenceManager_PreferenceComparisonCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
