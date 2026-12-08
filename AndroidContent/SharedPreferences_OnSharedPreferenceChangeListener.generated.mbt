///|
/// Interface definition for a callback to be invoked when a shared preference is changed.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.OnSharedPreferenceChangeListener>
/// java: android.content.SharedPreferences$OnSharedPreferenceChangeListener
pub struct SharedPreferences_OnSharedPreferenceChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_OnSharedPreferenceChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_OnSharedPreferenceChangeListener with fn from_jobject(
  obj,
) {
  SharedPreferences_OnSharedPreferenceChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferences_OnSharedPreferenceChangeListener with fn static_class_name() {
  Some(b"android/content/SharedPreferences$OnSharedPreferenceChangeListener")
}

///|
pub impl Eq for SharedPreferences_OnSharedPreferenceChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferences_OnSharedPreferenceChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferences_OnSharedPreferenceChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SharedPreferences_OnSharedPreferenceChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SharedPreferences_OnSharedPreferenceChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSharedPreferences_OnSharedPreferenceChangeListener {
  fn as_shared_preferences_on_shared_preference_change_listener(Self) -> SharedPreferences_OnSharedPreferenceChangeListener
}

///|
pub impl IsSharedPreferences_OnSharedPreferenceChangeListener for SharedPreferences_OnSharedPreferenceChangeListener with fn as_shared_preferences_on_shared_preference_change_listener(
  self,
) {
  self
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with IsSharedPreferences_OnSharedPreferenceChangeListener::{
  as_shared_preferences_on_shared_preference_change_listener,
}

///|
pub impl @JavaLang.IsObject for SharedPreferences_OnSharedPreferenceChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferences_OnSharedPreferenceChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_shared_preferences_on_shared_preference_change_listener__on_shared_preference_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SharedPreferences$OnSharedPreferenceChangeListener", b"onSharedPreferenceChanged",
  b"(Landroid/content/SharedPreferences;Ljava/lang/String;)V", false,
)

///|
/// Called when a shared preference is changed, added, or removed.
/// Docs: <https://developer.android.com/reference/android/content/SharedPreferences.OnSharedPreferenceChangeListener#onSharedPreferenceChanged(android.content.SharedPreferences,%20java.lang.String)>
pub fn[T : IsSharedPreferences] SharedPreferences_OnSharedPreferenceChangeListener::on_shared_preference_changed(
  self : SharedPreferences_OnSharedPreferenceChangeListener,
  shared_preferences : T,
  key : String?,
) -> Unit {
  let args = m_shared_preferences_on_shared_preference_change_listener__on_shared_preference_changed.borrow_args(
    2,
  )
  let held0 = shared_preferences.as_shared_preferences().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, key)
  m_shared_preferences_on_shared_preference_change_listener__on_shared_preference_changed.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_shared_preferences_on_shared_preference_change_listener__on_shared_preference_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferences_OnSharedPreferenceChangeListener::cast(
  obj : T,
) -> SharedPreferences_OnSharedPreferenceChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.SharedPreferences$OnSharedPreferenceChangeListener.onSharedPreferenceChanged`.
pub fn SharedPreferences_OnSharedPreferenceChangeListener::implement(
  on_shared_preference_changed : (SharedPreferences?, String?) -> Unit raise?,
) -> SharedPreferences_OnSharedPreferenceChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/SharedPreferences$OnSharedPreferenceChangeListener"],
    (__sig, __args) => {
      if __sig ==
        "onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V" &&
        __args.length() >= 2 {
        let __a0 : SharedPreferences? = match __args[0] {
          None => None
          Some(obj) => Some(SharedPreferences::from_jobject(obj))
        }
        let __a1 : String? = match __args[1] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        on_shared_preference_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  SharedPreferences_OnSharedPreferenceChangeListener::from_jobject(__proxy)
}
