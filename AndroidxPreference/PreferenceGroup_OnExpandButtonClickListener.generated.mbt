///|
/// Definition for a callback to be invoked when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup.OnExpandButtonClickListener>
/// java: androidx.preference.PreferenceGroup$OnExpandButtonClickListener
pub struct PreferenceGroup_OnExpandButtonClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_OnExpandButtonClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_OnExpandButtonClickListener with fn from_jobject(
  obj,
) {
  PreferenceGroup_OnExpandButtonClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_OnExpandButtonClickListener with fn static_class_name() {
  Some(b"androidx/preference/PreferenceGroup$OnExpandButtonClickListener")
}

///|
pub impl Eq for PreferenceGroup_OnExpandButtonClickListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceGroup_OnExpandButtonClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceGroup_OnExpandButtonClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceGroup_OnExpandButtonClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceGroup_OnExpandButtonClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceGroup_OnExpandButtonClickListener {
  fn as_preference_group_on_expand_button_click_listener(Self) -> PreferenceGroup_OnExpandButtonClickListener
}

///|
pub impl IsPreferenceGroup_OnExpandButtonClickListener for PreferenceGroup_OnExpandButtonClickListener with fn as_preference_group_on_expand_button_click_listener(
  self,
) {
  self
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with IsPreferenceGroup_OnExpandButtonClickListener::{
  as_preference_group_on_expand_button_click_listener,
}

///|
pub impl @JavaLang.IsObject for PreferenceGroup_OnExpandButtonClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceGroup_OnExpandButtonClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_group_on_expand_button_click_listener__on_expand_button_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup$OnExpandButtonClickListener", b"onExpandButtonClick",
  b"()V", false,
)

///|
/// Called when the expand button is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup.OnExpandButtonClickListener#onExpandButtonClick()>
pub fn PreferenceGroup_OnExpandButtonClickListener::on_expand_button_click(
  self : PreferenceGroup_OnExpandButtonClickListener,
) -> Unit {
  m_preference_group_on_expand_button_click_listener__on_expand_button_click.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceGroup_OnExpandButtonClickListener::cast(
  obj : T,
) -> PreferenceGroup_OnExpandButtonClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceGroup$OnExpandButtonClickListener.onExpandButtonClick`.
pub fn PreferenceGroup_OnExpandButtonClickListener::implement(
  on_expand_button_click : () -> Unit raise?,
) -> PreferenceGroup_OnExpandButtonClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/PreferenceGroup$OnExpandButtonClickListener"],
    (__sig, _args) => {
      if __sig == "onExpandButtonClick()V" {
        on_expand_button_click()
        None
      } else {
        None
      }
    },
  )
  PreferenceGroup_OnExpandButtonClickListener::from_jobject(__proxy)
}
