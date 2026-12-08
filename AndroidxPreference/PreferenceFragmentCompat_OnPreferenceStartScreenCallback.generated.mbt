///|
/// Interface that the fragment's containing activity should implement to be able to process preference items that wish to switch to a new screen of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat.OnPreferenceStartScreenCallback>
/// java: androidx.preference.PreferenceFragmentCompat$OnPreferenceStartScreenCallback
pub struct PreferenceFragmentCompat_OnPreferenceStartScreenCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn from_jobject(
  obj,
) {
  PreferenceFragmentCompat_OnPreferenceStartScreenCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn static_class_name() {
  Some(
    b"androidx/preference/PreferenceFragmentCompat$OnPreferenceStartScreenCallback",
  )
}

///|
pub impl Eq for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceFragmentCompat_OnPreferenceStartScreenCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceFragmentCompat_OnPreferenceStartScreenCallback {
  fn as_preference_fragment_compat_on_preference_start_screen_callback(Self) -> PreferenceFragmentCompat_OnPreferenceStartScreenCallback
}

///|
pub impl IsPreferenceFragmentCompat_OnPreferenceStartScreenCallback for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn as_preference_fragment_compat_on_preference_start_screen_callback(
  self,
) {
  self
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with IsPreferenceFragmentCompat_OnPreferenceStartScreenCallback::{
  as_preference_fragment_compat_on_preference_start_screen_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceFragmentCompat_OnPreferenceStartScreenCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceFragmentCompat_OnPreferenceStartScreenCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_fragment_compat_on_preference_start_screen_callback__on_preference_start_screen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragmentCompat$OnPreferenceStartScreenCallback",
  b"onPreferenceStartScreen", b"(Landroidx/preference/PreferenceFragmentCompat;Landroidx/preference/PreferenceScreen;)Z",
  false,
)

///|
/// Called when the user has clicked on a `PreferenceScreen` in order to navigate to a new screen of preferences.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragmentCompat.OnPreferenceStartScreenCallback#onPreferenceStartScreen(androidx.preference.PreferenceFragmentCompat,%20androidx.preference.PreferenceScreen)>
pub fn[T0 : IsPreferenceFragmentCompat, T1 : IsPreferenceScreen] PreferenceFragmentCompat_OnPreferenceStartScreenCallback::on_preference_start_screen(
  self : PreferenceFragmentCompat_OnPreferenceStartScreenCallback,
  caller : T0,
  pref : T1,
) -> Bool {
  let args = m_preference_fragment_compat_on_preference_start_screen_callback__on_preference_start_screen.borrow_args(
    2,
  )
  let held0 = caller.as_preference_fragment_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = pref.as_preference_screen().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_fragment_compat_on_preference_start_screen_callback__on_preference_start_screen.invoke_bool(
    self.0,
    args,
  )
  m_preference_fragment_compat_on_preference_start_screen_callback__on_preference_start_screen.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceFragmentCompat_OnPreferenceStartScreenCallback::cast(
  obj : T,
) -> PreferenceFragmentCompat_OnPreferenceStartScreenCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceFragmentCompat$OnPreferenceStartScreenCallback.onPreferenceStartScreen`.
pub fn PreferenceFragmentCompat_OnPreferenceStartScreenCallback::implement(
  on_preference_start_screen : (PreferenceFragmentCompat, PreferenceScreen) -> Bool raise?,
) -> PreferenceFragmentCompat_OnPreferenceStartScreenCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/preference/PreferenceFragmentCompat$OnPreferenceStartScreenCallback",
    ],
    (__sig, __args) => {
      if __sig ==
        "onPreferenceStartScreen(Landroidx/preference/PreferenceFragmentCompat;Landroidx/preference/PreferenceScreen;)Z" &&
        __args.length() >= 2 {
        let __a0 : PreferenceFragmentCompat = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            PreferenceFragmentCompat::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => PreferenceFragmentCompat::from_jobject(obj)
        }
        let __a1 : PreferenceScreen = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            PreferenceScreen::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => PreferenceScreen::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_preference_start_screen(__a0, __a1)))
      } else {
        None
      }
    },
  )
  PreferenceFragmentCompat_OnPreferenceStartScreenCallback::from_jobject(
    __proxy,
  )
}
