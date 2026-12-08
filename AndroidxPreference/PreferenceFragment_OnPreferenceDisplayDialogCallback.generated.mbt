///|
/// Interface that the fragment's containing activity should implement to be able to process preference items that wish to display a dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment.OnPreferenceDisplayDialogCallback>
/// java: androidx.preference.PreferenceFragment$OnPreferenceDisplayDialogCallback
pub struct PreferenceFragment_OnPreferenceDisplayDialogCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn from_jobject(
  obj,
) {
  PreferenceFragment_OnPreferenceDisplayDialogCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn static_class_name() {
  Some(
    b"androidx/preference/PreferenceFragment$OnPreferenceDisplayDialogCallback",
  )
}

///|
pub impl Eq for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceFragment_OnPreferenceDisplayDialogCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceFragment_OnPreferenceDisplayDialogCallback {
  fn as_preference_fragment_on_preference_display_dialog_callback(Self) -> PreferenceFragment_OnPreferenceDisplayDialogCallback
}

///|
pub impl IsPreferenceFragment_OnPreferenceDisplayDialogCallback for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn as_preference_fragment_on_preference_display_dialog_callback(
  self,
) {
  self
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with IsPreferenceFragment_OnPreferenceDisplayDialogCallback::{
  as_preference_fragment_on_preference_display_dialog_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceFragment_OnPreferenceDisplayDialogCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceFragment_OnPreferenceDisplayDialogCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_fragment_on_preference_display_dialog_callback__on_preference_display_dialog : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment$OnPreferenceDisplayDialogCallback", b"onPreferenceDisplayDialog",
  b"(Landroidx/preference/PreferenceFragment;Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment.OnPreferenceDisplayDialogCallback#onPreferenceDisplayDialog(androidx.preference.PreferenceFragment,%20androidx.preference.Preference)>
pub fn[T0 : IsPreferenceFragment, T1 : IsPreference] PreferenceFragment_OnPreferenceDisplayDialogCallback::on_preference_display_dialog(
  self : PreferenceFragment_OnPreferenceDisplayDialogCallback,
  caller : T0,
  pref : T1,
) -> Bool {
  let args = m_preference_fragment_on_preference_display_dialog_callback__on_preference_display_dialog.borrow_args(
    2,
  )
  let held0 = caller.as_preference_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = pref.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_fragment_on_preference_display_dialog_callback__on_preference_display_dialog.invoke_bool(
    self.0,
    args,
  )
  m_preference_fragment_on_preference_display_dialog_callback__on_preference_display_dialog.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceFragment_OnPreferenceDisplayDialogCallback::cast(
  obj : T,
) -> PreferenceFragment_OnPreferenceDisplayDialogCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceFragment$OnPreferenceDisplayDialogCallback.onPreferenceDisplayDialog`.
pub fn PreferenceFragment_OnPreferenceDisplayDialogCallback::implement(
  on_preference_display_dialog : (PreferenceFragment, Preference) -> Bool raise?,
) -> PreferenceFragment_OnPreferenceDisplayDialogCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/preference/PreferenceFragment$OnPreferenceDisplayDialogCallback",
    ],
    (__sig, __args) => {
      if __sig ==
        "onPreferenceDisplayDialog(Landroidx/preference/PreferenceFragment;Landroidx/preference/Preference;)Z" &&
        __args.length() >= 2 {
        let __a0 : PreferenceFragment = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            PreferenceFragment::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => PreferenceFragment::from_jobject(obj)
        }
        let __a1 : Preference = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            Preference::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Preference::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_preference_display_dialog(__a0, __a1)))
      } else {
        None
      }
    },
  )
  PreferenceFragment_OnPreferenceDisplayDialogCallback::from_jobject(__proxy)
}
