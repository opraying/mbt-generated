///|
/// Interface definition for a class that will be called when a `Preference` requests to display a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnDisplayPreferenceDialogListener>
/// java: androidx.preference.PreferenceManager$OnDisplayPreferenceDialogListener
pub struct PreferenceManager_OnDisplayPreferenceDialogListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnDisplayPreferenceDialogListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnDisplayPreferenceDialogListener with fn from_jobject(
  obj,
) {
  PreferenceManager_OnDisplayPreferenceDialogListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceManager_OnDisplayPreferenceDialogListener with fn static_class_name() {
  Some(
    b"androidx/preference/PreferenceManager$OnDisplayPreferenceDialogListener",
  )
}

///|
pub impl Eq for PreferenceManager_OnDisplayPreferenceDialogListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceManager_OnDisplayPreferenceDialogListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceManager_OnDisplayPreferenceDialogListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceManager_OnDisplayPreferenceDialogListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceManager_OnDisplayPreferenceDialogListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceManager_OnDisplayPreferenceDialogListener {
  fn as_preference_manager_on_display_preference_dialog_listener(Self) -> PreferenceManager_OnDisplayPreferenceDialogListener
}

///|
pub impl IsPreferenceManager_OnDisplayPreferenceDialogListener for PreferenceManager_OnDisplayPreferenceDialogListener with fn as_preference_manager_on_display_preference_dialog_listener(
  self,
) {
  self
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with IsPreferenceManager_OnDisplayPreferenceDialogListener::{
  as_preference_manager_on_display_preference_dialog_listener,
}

///|
pub impl @JavaLang.IsObject for PreferenceManager_OnDisplayPreferenceDialogListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceManager_OnDisplayPreferenceDialogListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_manager_on_display_preference_dialog_listener__on_display_preference_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceManager$OnDisplayPreferenceDialogListener", b"onDisplayPreferenceDialog",
  b"(Landroidx/preference/Preference;)V", false,
)

///|
/// Called when a preference in the tree requests to display a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceManager.OnDisplayPreferenceDialogListener#onDisplayPreferenceDialog(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceManager_OnDisplayPreferenceDialogListener::on_display_preference_dialog(
  self : PreferenceManager_OnDisplayPreferenceDialogListener,
  preference : T,
) -> Unit {
  m_preference_manager_on_display_preference_dialog_listener__on_display_preference_dialog.invoke_void_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceManager_OnDisplayPreferenceDialogListener::cast(
  obj : T,
) -> PreferenceManager_OnDisplayPreferenceDialogListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceManager$OnDisplayPreferenceDialogListener.onDisplayPreferenceDialog`.
pub fn PreferenceManager_OnDisplayPreferenceDialogListener::implement(
  on_display_preference_dialog : (Preference) -> Unit raise?,
) -> PreferenceManager_OnDisplayPreferenceDialogListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/PreferenceManager$OnDisplayPreferenceDialogListener"],
    (__sig, __args) => {
      if __sig == "onDisplayPreferenceDialog(Landroidx/preference/Preference;)V" &&
        __args.length() >= 1 {
        let __a0 : Preference = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Preference::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Preference::from_jobject(obj)
        }
        on_display_preference_dialog(__a0)
        None
      } else {
        None
      }
    },
  )
  PreferenceManager_OnDisplayPreferenceDialogListener::from_jobject(__proxy)
}
