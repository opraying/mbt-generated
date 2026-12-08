///|
/// A basic implementation of `PreferenceComparisonCallback` suitable for use with the default `Preference` classes.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.SimplePreferenceComparisonCallback>
/// java: androidx.preference.PreferenceManager$SimplePreferenceComparisonCallback
pub struct PreferenceManager_SimplePreferenceComparisonCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_SimplePreferenceComparisonCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_SimplePreferenceComparisonCallback with fn from_jobject(
  obj,
) {
  PreferenceManager_SimplePreferenceComparisonCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_SimplePreferenceComparisonCallback with fn static_class_name() {
  Some(
    b"androidx/preference/PreferenceManager$SimplePreferenceComparisonCallback",
  )
}

///|
pub impl Eq for PreferenceManager_SimplePreferenceComparisonCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager_SimplePreferenceComparisonCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager_SimplePreferenceComparisonCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceManager_SimplePreferenceComparisonCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceManager_SimplePreferenceComparisonCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceManager_SimplePreferenceComparisonCallback {
  fn as_preference_manager_simple_preference_comparison_callback(Self) -> PreferenceManager_SimplePreferenceComparisonCallback
}

///|
pub impl IsPreferenceManager_SimplePreferenceComparisonCallback for PreferenceManager_SimplePreferenceComparisonCallback with fn as_preference_manager_simple_preference_comparison_callback(
  self,
) {
  self
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with IsPreferenceManager_SimplePreferenceComparisonCallback::{
  as_preference_manager_simple_preference_comparison_callback,
}

///|
pub impl IsPreferenceManager_PreferenceComparisonCallback for PreferenceManager_SimplePreferenceComparisonCallback with fn as_preference_manager_preference_comparison_callback(
  self,
) {
  PreferenceManager_PreferenceComparisonCallback::from_jobject(self.0)
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with IsPreferenceManager_PreferenceComparisonCallback::{
  as_preference_manager_preference_comparison_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceManager_SimplePreferenceComparisonCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager_SimplePreferenceComparisonCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_manager_simple_preference_comparison_callback__are_preference_contents_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$SimplePreferenceComparisonCallback", b"arePreferenceContentsTheSame",
  b"(Landroidx/preference/Preference;Landroidx/preference/Preference;)Z", false,
)

///|
/// The result of this method is only valid for the default `Preference` objects, and custom subclasses which do not override `Preference#onBindViewHolder(PreferenceViewHolder)`.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.SimplePreferenceComparisonCallback#arePreferenceContentsTheSame(androidx.preference.Preference,%20androidx.preference.Preference)>
pub fn[T0 : IsPreference, T1 : IsPreference] PreferenceManager_SimplePreferenceComparisonCallback::are_preference_contents_the_same(
  self : PreferenceManager_SimplePreferenceComparisonCallback,
  p1 : T0,
  p2 : T1,
) -> Bool {
  let args = m_preference_manager_simple_preference_comparison_callback__are_preference_contents_the_same.borrow_args(
    2,
  )
  let held0 = p1.as_preference().as_jobject()
  args.set_obj(0, held0)
  let held1 = p2.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_manager_simple_preference_comparison_callback__are_preference_contents_the_same.invoke_bool(
    self.0,
    args,
  )
  m_preference_manager_simple_preference_comparison_callback__are_preference_contents_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_preference_manager_simple_preference_comparison_callback__are_preference_items_the_same : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$SimplePreferenceComparisonCallback", b"arePreferenceItemsTheSame",
  b"(Landroidx/preference/Preference;Landroidx/preference/Preference;)Z", false,
)

///|
/// This method will not be able to track replaced `Preference` objects if they do not have a unique key.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.SimplePreferenceComparisonCallback#arePreferenceItemsTheSame(androidx.preference.Preference,%20androidx.preference.Preference)>
pub fn[T0 : IsPreference, T1 : IsPreference] PreferenceManager_SimplePreferenceComparisonCallback::are_preference_items_the_same(
  self : PreferenceManager_SimplePreferenceComparisonCallback,
  p1 : T0,
  p2 : T1,
) -> Bool {
  let args = m_preference_manager_simple_preference_comparison_callback__are_preference_items_the_same.borrow_args(
    2,
  )
  let held0 = p1.as_preference().as_jobject()
  args.set_obj(0, held0)
  let held1 = p2.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_manager_simple_preference_comparison_callback__are_preference_items_the_same.invoke_bool(
    self.0,
    args,
  )
  m_preference_manager_simple_preference_comparison_callback__are_preference_items_the_same.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_preference_manager_simple_preference_comparison_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$SimplePreferenceComparisonCallback", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.SimplePreferenceComparisonCallback#SimplePreferenceComparisonCallback()>
pub fn PreferenceManager_SimplePreferenceComparisonCallback::new() -> PreferenceManager_SimplePreferenceComparisonCallback {
  let made = m_preference_manager_simple_preference_comparison_callback__new.invoke_new_0()
  match made {
    Some(obj) =>
      PreferenceManager_SimplePreferenceComparisonCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PreferenceManager_SimplePreferenceComparisonCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager_SimplePreferenceComparisonCallback::cast(
  obj : T,
) -> PreferenceManager_SimplePreferenceComparisonCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
