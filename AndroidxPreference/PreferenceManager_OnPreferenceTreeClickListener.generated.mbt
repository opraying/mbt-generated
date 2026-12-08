///|
/// Interface definition for a callback to be invoked when a `Preference` in the hierarchy rooted at this `PreferenceScreen` is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnPreferenceTreeClickListener>
/// java: androidx.preference.PreferenceManager$OnPreferenceTreeClickListener
pub struct PreferenceManager_OnPreferenceTreeClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnPreferenceTreeClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnPreferenceTreeClickListener with fn from_jobject(
  obj,
) {
  PreferenceManager_OnPreferenceTreeClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnPreferenceTreeClickListener with fn static_class_name() {
  Some(b"androidx/preference/PreferenceManager$OnPreferenceTreeClickListener")
}

///|
pub impl Eq for PreferenceManager_OnPreferenceTreeClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager_OnPreferenceTreeClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager_OnPreferenceTreeClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceManager_OnPreferenceTreeClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceManager_OnPreferenceTreeClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceManager_OnPreferenceTreeClickListener {
  fn as_preference_manager_on_preference_tree_click_listener(Self) -> PreferenceManager_OnPreferenceTreeClickListener
}

///|
pub impl IsPreferenceManager_OnPreferenceTreeClickListener for PreferenceManager_OnPreferenceTreeClickListener with fn as_preference_manager_on_preference_tree_click_listener(
  self,
) {
  self
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with IsPreferenceManager_OnPreferenceTreeClickListener::{
  as_preference_manager_on_preference_tree_click_listener,
}

///|
pub impl @JavaLang.IsObject for PreferenceManager_OnPreferenceTreeClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager_OnPreferenceTreeClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_manager_on_preference_tree_click_listener__on_preference_tree_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$OnPreferenceTreeClickListener", b"onPreferenceTreeClick",
  b"(Landroidx/preference/Preference;)Z", false,
)

///|
/// Called when a preference in the tree rooted at this `PreferenceScreen` has been clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnPreferenceTreeClickListener#onPreferenceTreeClick(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceManager_OnPreferenceTreeClickListener::on_preference_tree_click(
  self : PreferenceManager_OnPreferenceTreeClickListener,
  preference : T,
) -> Bool {
  let value = m_preference_manager_on_preference_tree_click_listener__on_preference_tree_click.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager_OnPreferenceTreeClickListener::cast(
  obj : T,
) -> PreferenceManager_OnPreferenceTreeClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceManager$OnPreferenceTreeClickListener.onPreferenceTreeClick`.
pub fn PreferenceManager_OnPreferenceTreeClickListener::implement(
  on_preference_tree_click : (Preference) -> Bool raise?,
) -> PreferenceManager_OnPreferenceTreeClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/PreferenceManager$OnPreferenceTreeClickListener"],
    (__sig, __args) => {
      if __sig == "onPreferenceTreeClick(Landroidx/preference/Preference;)Z" &&
        __args.length() >= 1 {
        let __a0 : Preference = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Preference::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Preference::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_preference_tree_click(__a0)))
      } else {
        None
      }
    },
  )
  PreferenceManager_OnPreferenceTreeClickListener::from_jobject(__proxy)
}
