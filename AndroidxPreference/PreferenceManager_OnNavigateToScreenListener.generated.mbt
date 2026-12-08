///|
/// Interface definition for a class that will be called when a `PreferenceScreen` requests navigation.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnNavigateToScreenListener>
/// java: androidx.preference.PreferenceManager$OnNavigateToScreenListener
pub struct PreferenceManager_OnNavigateToScreenListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnNavigateToScreenListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnNavigateToScreenListener with fn from_jobject(
  obj,
) {
  PreferenceManager_OnNavigateToScreenListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnNavigateToScreenListener with fn static_class_name() {
  Some(b"androidx/preference/PreferenceManager$OnNavigateToScreenListener")
}

///|
pub impl Eq for PreferenceManager_OnNavigateToScreenListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager_OnNavigateToScreenListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager_OnNavigateToScreenListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceManager_OnNavigateToScreenListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceManager_OnNavigateToScreenListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceManager_OnNavigateToScreenListener {
  fn as_preference_manager_on_navigate_to_screen_listener(Self) -> PreferenceManager_OnNavigateToScreenListener
}

///|
pub impl IsPreferenceManager_OnNavigateToScreenListener for PreferenceManager_OnNavigateToScreenListener with fn as_preference_manager_on_navigate_to_screen_listener(
  self,
) {
  self
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with IsPreferenceManager_OnNavigateToScreenListener::{
  as_preference_manager_on_navigate_to_screen_listener,
}

///|
pub impl @JavaLang.IsObject for PreferenceManager_OnNavigateToScreenListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager_OnNavigateToScreenListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_manager_on_navigate_to_screen_listener__on_navigate_to_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$OnNavigateToScreenListener", b"onNavigateToScreen",
  b"(Landroidx/preference/PreferenceScreen;)V", false,
)

///|
/// Called when a PreferenceScreen in the tree requests to navigate to its contents.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnNavigateToScreenListener#onNavigateToScreen(androidx.preference.PreferenceScreen)>
pub fn[T : IsPreferenceScreen] PreferenceManager_OnNavigateToScreenListener::on_navigate_to_screen(
  self : PreferenceManager_OnNavigateToScreenListener,
  preference_screen : T,
) -> Unit {
  m_preference_manager_on_navigate_to_screen_listener__on_navigate_to_screen.invoke_void_obj(
    self.0,
    preference_screen.as_preference_screen().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager_OnNavigateToScreenListener::cast(
  obj : T,
) -> PreferenceManager_OnNavigateToScreenListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceManager$OnNavigateToScreenListener.onNavigateToScreen`.
pub fn PreferenceManager_OnNavigateToScreenListener::implement(
  on_navigate_to_screen : (PreferenceScreen) -> Unit raise?,
) -> PreferenceManager_OnNavigateToScreenListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/PreferenceManager$OnNavigateToScreenListener"],
    (__sig, __args) => {
      if __sig == "onNavigateToScreen(Landroidx/preference/PreferenceScreen;)V" &&
        __args.length() >= 1 {
        let __a0 : PreferenceScreen = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            PreferenceScreen::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => PreferenceScreen::from_jobject(obj)
        }
        on_navigate_to_screen(__a0)
        None
      } else {
        None
      }
    },
  )
  PreferenceManager_OnNavigateToScreenListener::from_jobject(__proxy)
}
