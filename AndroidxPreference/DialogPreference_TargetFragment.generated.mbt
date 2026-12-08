///|
/// Interface for `PreferenceFragmentCompat`s to implement to allow `DialogPreference`s to find the preference that launched the dialog.
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference.TargetFragment>
/// java: androidx.preference.DialogPreference$TargetFragment
pub struct DialogPreference_TargetFragment(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialogPreference_TargetFragment with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialogPreference_TargetFragment with fn from_jobject(
  obj,
) {
  DialogPreference_TargetFragment(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialogPreference_TargetFragment with fn static_class_name() {
  Some(b"androidx/preference/DialogPreference$TargetFragment")
}

///|
pub impl Eq for DialogPreference_TargetFragment with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialogPreference_TargetFragment with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialogPreference_TargetFragment with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialogPreference_TargetFragment with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialogPreference_TargetFragment with Eq::{equal, not_equal}

///|
pub extend DialogPreference_TargetFragment with Hash::{hash_combine, hash}

///|
pub extend DialogPreference_TargetFragment with Show::{output, to_string}

///|
pub impl @debug.Debug for DialogPreference_TargetFragment with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialogPreference_TargetFragment",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialogPreference_TargetFragment with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialogPreference_TargetFragment {
  fn as_dialog_preference_target_fragment(Self) -> DialogPreference_TargetFragment
}

///|
pub impl IsDialogPreference_TargetFragment for DialogPreference_TargetFragment with fn as_dialog_preference_target_fragment(
  self,
) {
  self
}

///|
pub extend DialogPreference_TargetFragment with IsDialogPreference_TargetFragment::{
  as_dialog_preference_target_fragment,
}

///|
pub impl @JavaLang.IsObject for DialogPreference_TargetFragment with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialogPreference_TargetFragment with @JavaLang.IsObject::{as_object}

///|
let m_dialog_preference_target_fragment__find_preference : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/DialogPreference$TargetFragment", b"findPreference", b"(Ljava/lang/CharSequence;)Landroidx/preference/Preference;",
  false,
)

///|
/// Finds a `Preference` with the given key.
/// signature: <T:Landroidx/preference/Preference;>(Ljava/lang/CharSequence;)TT;
/// Docs: <https://developer.android.com/reference/androidx/preference/DialogPreference.TargetFragment#findPreference(java.lang.CharSequence)>
pub fn[W : @JavaLang.ToCharSequence] DialogPreference_TargetFragment::find_preference(
  self : DialogPreference_TargetFragment,
  key : W,
) -> Preference? {
  let value = m_dialog_preference_target_fragment__find_preference.invoke_obj_obj(
    self.0,
    key.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Preference::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DialogPreference_TargetFragment::cast(
  obj : T,
) -> DialogPreference_TargetFragment? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.preference.DialogPreference$TargetFragment.findPreference`.
pub fn DialogPreference_TargetFragment::implement(
  find_preference : (@JavaLang.CharSequence) -> Preference? raise?,
) -> DialogPreference_TargetFragment raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/preference/DialogPreference$TargetFragment"],
    (__sig, __args) => {
      if __sig ==
        "findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;" &&
        __args.length() >= 1 {
        let __a0 : @JavaLang.CharSequence = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
        }
        match find_preference(__a0) {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  DialogPreference_TargetFragment::from_jobject(__proxy)
}
