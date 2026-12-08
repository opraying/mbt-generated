///|
/// Interface definition for a callback to be invoked when the value of this `Preference` has been changed by the user and is about to be set and/or persisted.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.OnPreferenceChangeListener>
/// java: androidx.preference.Preference$OnPreferenceChangeListener
pub struct Preference_OnPreferenceChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceChangeListener with fn from_jobject(
  obj,
) {
  Preference_OnPreferenceChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Preference_OnPreferenceChangeListener with fn static_class_name() {
  Some(b"androidx/preference/Preference$OnPreferenceChangeListener")
}

///|
pub impl Eq for Preference_OnPreferenceChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Preference_OnPreferenceChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Preference_OnPreferenceChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Preference_OnPreferenceChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Preference_OnPreferenceChangeListener with Eq::{equal, not_equal}

///|
pub extend Preference_OnPreferenceChangeListener with Hash::{hash_combine, hash}

///|
pub extend Preference_OnPreferenceChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Preference_OnPreferenceChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Preference_OnPreferenceChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Preference_OnPreferenceChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPreference_OnPreferenceChangeListener {
  fn as_preference_on_preference_change_listener(Self) -> Preference_OnPreferenceChangeListener
}

///|
pub impl IsPreference_OnPreferenceChangeListener for Preference_OnPreferenceChangeListener with fn as_preference_on_preference_change_listener(
  self,
) {
  self
}

///|
pub extend Preference_OnPreferenceChangeListener with IsPreference_OnPreferenceChangeListener::{
  as_preference_on_preference_change_listener,
}

///|
pub impl @JavaLang.IsObject for Preference_OnPreferenceChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Preference_OnPreferenceChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_on_preference_change_listener__on_preference_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/Preference$OnPreferenceChangeListener", b"onPreferenceChange",
  b"(Landroidx/preference/Preference;Ljava/lang/Object;)Z", false,
)

///|
/// Called when a preference has been changed by the user.
/// Docs: <https://developer.android.com/reference/androidx/preference/Preference.OnPreferenceChangeListener#onPreferenceChange(androidx.preference.Preference,%20java.lang.Object)>
pub fn[T0 : IsPreference, T1 : @JavaLang.IsObject] Preference_OnPreferenceChangeListener::on_preference_change(
  self : Preference_OnPreferenceChangeListener,
  preference : T0,
  new_value : T1,
) -> Bool {
  let args = m_preference_on_preference_change_listener__on_preference_change.borrow_args(
    2,
  )
  let held0 = preference.as_preference().as_jobject()
  args.set_obj(0, held0)
  let held1 = new_value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_preference_on_preference_change_listener__on_preference_change.invoke_bool(
    self.0,
    args,
  )
  m_preference_on_preference_change_listener__on_preference_change.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Preference_OnPreferenceChangeListener::cast(
  obj : T,
) -> Preference_OnPreferenceChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.Preference$OnPreferenceChangeListener.onPreferenceChange`.
pub fn Preference_OnPreferenceChangeListener::implement(
  on_preference_change : (Preference, @JavaLang.Object?) -> Bool raise?,
) -> Preference_OnPreferenceChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/Preference$OnPreferenceChangeListener"],
    (__sig, __args) => {
      if __sig ==
        "onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z" &&
        __args.length() >= 2 {
        let __a0 : Preference = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Preference::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Preference::from_jobject(obj)
        }
        let __a1 : @JavaLang.Object? = match __args[1] {
          None => None
          Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_preference_change(__a0, __a1)))
      } else {
        None
      }
    },
  )
  Preference_OnPreferenceChangeListener::from_jobject(__proxy)
}
