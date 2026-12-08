///|
/// Interface definition for a callback to be invoked when a `Preference` is clicked.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.OnPreferenceClickListener>
/// java: androidx.preference.Preference$OnPreferenceClickListener
pub struct Preference_OnPreferenceClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceClickListener with fn from_jobject(
  obj,
) {
  Preference_OnPreferenceClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceClickListener with fn static_class_name() {
  Some(b"androidx/preference/Preference$OnPreferenceClickListener")
}

///|
pub impl Eq for Preference_OnPreferenceClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Preference_OnPreferenceClickListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Preference_OnPreferenceClickListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preference_OnPreferenceClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preference_OnPreferenceClickListener with Eq::{equal, not_equal}

///|
pub extend Preference_OnPreferenceClickListener with Hash::{hash_combine, hash}

///|
pub extend Preference_OnPreferenceClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Preference_OnPreferenceClickListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Preference_OnPreferenceClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Preference_OnPreferenceClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreference_OnPreferenceClickListener {
  fn as_preference_on_preference_click_listener(Self) -> Preference_OnPreferenceClickListener
}

///|
pub impl IsPreference_OnPreferenceClickListener for Preference_OnPreferenceClickListener with fn as_preference_on_preference_click_listener(
  self,
) {
  self
}

///|
pub extend Preference_OnPreferenceClickListener with IsPreference_OnPreferenceClickListener::{
  as_preference_on_preference_click_listener,
}

///|
pub impl @JavaLang.IsObject for Preference_OnPreferenceClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preference_OnPreferenceClickListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_on_preference_click_listener__on_preference_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference$OnPreferenceClickListener", b"onPreferenceClick",
  b"(Landroidx/preference/Preference;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.OnPreferenceClickListener#onPreferenceClick(androidx.preference.Preference)>
pub fn[T : IsPreference] Preference_OnPreferenceClickListener::on_preference_click(
  self : Preference_OnPreferenceClickListener,
  preference : T,
) -> Bool {
  let value = m_preference_on_preference_click_listener__on_preference_click.invoke_bool_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Preference_OnPreferenceClickListener::cast(
  obj : T,
) -> Preference_OnPreferenceClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.Preference$OnPreferenceClickListener.onPreferenceClick`.
pub fn Preference_OnPreferenceClickListener::implement(
  on_preference_click : (Preference) -> Bool raise?,
) -> Preference_OnPreferenceClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/Preference$OnPreferenceClickListener"],
    (__sig, __args) => {
      if __sig == "onPreferenceClick(Landroidx/preference/Preference;)Z" &&
        __args.length() >= 1 {
        let __a0 : Preference = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Preference::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Preference::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_preference_click(__a0)))
      } else {
        None
      }
    },
  )
  Preference_OnPreferenceClickListener::from_jobject(__proxy)
}
