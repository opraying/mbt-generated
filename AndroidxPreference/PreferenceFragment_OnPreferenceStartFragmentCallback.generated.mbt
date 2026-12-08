///|
/// Interface that the fragment's containing activity should implement to be able to process preference items that wish to switch to a specified fragment.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment.OnPreferenceStartFragmentCallback>
/// java: androidx.preference.PreferenceFragment$OnPreferenceStartFragmentCallback
pub struct PreferenceFragment_OnPreferenceStartFragmentCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceStartFragmentCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceStartFragmentCallback with fn from_jobject(
  obj,
) {
  PreferenceFragment_OnPreferenceStartFragmentCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceFragment_OnPreferenceStartFragmentCallback with fn static_class_name() {
  Some(
    b"androidx/preference/PreferenceFragment$OnPreferenceStartFragmentCallback",
  )
}

///|
pub impl Eq for PreferenceFragment_OnPreferenceStartFragmentCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceFragment_OnPreferenceStartFragmentCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceFragment_OnPreferenceStartFragmentCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceFragment_OnPreferenceStartFragmentCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceFragment_OnPreferenceStartFragmentCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceFragment_OnPreferenceStartFragmentCallback {
  fn as_preference_fragment_on_preference_start_fragment_callback(Self) -> PreferenceFragment_OnPreferenceStartFragmentCallback
}

///|
pub impl IsPreferenceFragment_OnPreferenceStartFragmentCallback for PreferenceFragment_OnPreferenceStartFragmentCallback with fn as_preference_fragment_on_preference_start_fragment_callback(
  self,
) {
  self
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with IsPreferenceFragment_OnPreferenceStartFragmentCallback::{
  as_preference_fragment_on_preference_start_fragment_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceFragment_OnPreferenceStartFragmentCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceFragment_OnPreferenceStartFragmentCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_fragment_on_preference_start_fragment_callback__on_preference_start_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceFragment$OnPreferenceStartFragmentCallback", b"onPreferenceStartFragment",
  b"(Landroidx/preference/PreferenceFragment;Landroidx/preference/Preference;)Z",
  false,
)

///|
/// Called when the user has clicked on a Preference that has a fragment class name associated with it.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceFragment.OnPreferenceStartFragmentCallback#onPreferenceStartFragment(androidx.preference.PreferenceFragment,%20androidx.preference.Preference)>
pub fn[T0 : IsPreferenceFragment, T1 : IsPreference] PreferenceFragment_OnPreferenceStartFragmentCallback::on_preference_start_fragment(
  self : PreferenceFragment_OnPreferenceStartFragmentCallback,
  caller : T0,
  pref : T1,
) -> Bool {
  let args = m_preference_fragment_on_preference_start_fragment_callback__on_preference_start_fragment.borrow_args(
    2,
  )
  let held0 = caller.as_preference_fragment().as_jobject()
  args.set_obj(0, held0)
  let held1 = pref.as_preference().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_fragment_on_preference_start_fragment_callback__on_preference_start_fragment.invoke_bool(
    self.0,
    args,
  )
  m_preference_fragment_on_preference_start_fragment_callback__on_preference_start_fragment.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceFragment_OnPreferenceStartFragmentCallback::cast(
  obj : T,
) -> PreferenceFragment_OnPreferenceStartFragmentCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceFragment$OnPreferenceStartFragmentCallback.onPreferenceStartFragment`.
pub fn PreferenceFragment_OnPreferenceStartFragmentCallback::implement(
  on_preference_start_fragment : (PreferenceFragment, Preference) -> Bool raise?,
) -> PreferenceFragment_OnPreferenceStartFragmentCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/preference/PreferenceFragment$OnPreferenceStartFragmentCallback",
    ],
    (__sig, __args) => {
      if __sig ==
        "onPreferenceStartFragment(Landroidx/preference/PreferenceFragment;Landroidx/preference/Preference;)Z" &&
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
        Some(@JniRuntime.box_bool(on_preference_start_fragment(__a0, __a1)))
      } else {
        None
      }
    },
  )
  PreferenceFragment_OnPreferenceStartFragmentCallback::from_jobject(__proxy)
}
