///|
/// Interface for PreferenceGroup adapters to implement so that `PreferenceFragmentCompat#scrollToPreference(String)` and `PreferenceFragmentCompat#scrollToPreference(Preference)` can determine
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup.PreferencePositionCallback>
/// java: androidx.preference.PreferenceGroup$PreferencePositionCallback
pub struct PreferenceGroup_PreferencePositionCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_PreferencePositionCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_PreferencePositionCallback with fn from_jobject(
  obj,
) {
  PreferenceGroup_PreferencePositionCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for PreferenceGroup_PreferencePositionCallback with fn static_class_name() {
  Some(b"androidx/preference/PreferenceGroup$PreferencePositionCallback")
}

///|
pub impl Eq for PreferenceGroup_PreferencePositionCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PreferenceGroup_PreferencePositionCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PreferenceGroup_PreferencePositionCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PreferenceGroup_PreferencePositionCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PreferenceGroup_PreferencePositionCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPreferenceGroup_PreferencePositionCallback {
  fn as_preference_group_preference_position_callback(Self) -> PreferenceGroup_PreferencePositionCallback
}

///|
pub impl IsPreferenceGroup_PreferencePositionCallback for PreferenceGroup_PreferencePositionCallback with fn as_preference_group_preference_position_callback(
  self,
) {
  self
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with IsPreferenceGroup_PreferencePositionCallback::{
  as_preference_group_preference_position_callback,
}

///|
pub impl @JavaLang.IsObject for PreferenceGroup_PreferencePositionCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PreferenceGroup_PreferencePositionCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_preference_group_preference_position_callback__get_preference_adapter_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup$PreferencePositionCallback", b"getPreferenceAdapterPosition",
  b"(Landroidx/preference/Preference;)I", false,
)

///|
/// Returns the adapter position of the specified `Preference` object
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup.PreferencePositionCallback#getPreferenceAdapterPosition(androidx.preference.Preference)>
pub fn[T : IsPreference] PreferenceGroup_PreferencePositionCallback::get_preference_adapter_position(
  self : PreferenceGroup_PreferencePositionCallback,
  preference : T,
) -> Int32 {
  let value = m_preference_group_preference_position_callback__get_preference_adapter_position.invoke_i32_obj(
    self.0,
    preference.as_preference().as_jobject(),
  )
  value
}

///|
let m_preference_group_preference_position_callback__get_preference_adapter_position_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/PreferenceGroup$PreferencePositionCallback", b"getPreferenceAdapterPosition",
  b"(Ljava/lang/String;)I", false,
)

///|
/// Returns the adapter position of the first `Preference` with the specified key.
/// Docs: <https://developer.android.com/reference/androidx/preference/PreferenceGroup.PreferencePositionCallback#getPreferenceAdapterPosition(java.lang.String)>
pub fn PreferenceGroup_PreferencePositionCallback::get_preference_adapter_position_string(
  self : PreferenceGroup_PreferencePositionCallback,
  key : String,
) -> Int32 {
  let args = m_preference_group_preference_position_callback__get_preference_adapter_position_string.borrow_args(
    1,
  )
  args.set_string(0, key)
  let value = m_preference_group_preference_position_callback__get_preference_adapter_position_string.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_preference_group_preference_position_callback__get_preference_adapter_position_string.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PreferenceGroup_PreferencePositionCallback::cast(
  obj : T,
) -> PreferenceGroup_PreferencePositionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.PreferenceGroup$PreferencePositionCallback`.
pub fn PreferenceGroup_PreferencePositionCallback::implement(
  get_preference_adapter_position_string? : (String) -> Int32 raise?,
  get_preference_adapter_position? : (Preference) -> Int32 raise?,
) -> PreferenceGroup_PreferencePositionCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/PreferenceGroup$PreferencePositionCallback"],
    (__sig, __args) => {
      if __sig == "getPreferenceAdapterPosition(Ljava/lang/String;)I" &&
        __args.length() >= 1 {
        match get_preference_adapter_position_string {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : String = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                ""
              }
              Some(obj) => obj.as_string()
            }
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else if __sig ==
        "getPreferenceAdapterPosition(Landroidx/preference/Preference;)I" &&
        __args.length() >= 1 {
        match get_preference_adapter_position {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => {
            let __a0 : Preference = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                Preference::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => Preference::from_jobject(obj)
            }
            Some(@JniRuntime.box_int(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  PreferenceGroup_PreferencePositionCallback::from_jobject(__proxy)
}
