///|
/// A simple `androidx.preference.Preference.SummaryProvider` implementation for an `EditTextPreference`.
/// signature: Ljava/lang/Object;Landroidx/preference/Preference$SummaryProvider<Landroidx/preference/EditTextPreference;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference.SimpleSummaryProvider>
/// java: androidx.preference.EditTextPreference$SimpleSummaryProvider
pub struct EditTextPreference_SimpleSummaryProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_SimpleSummaryProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_SimpleSummaryProvider with fn from_jobject(
  obj,
) {
  EditTextPreference_SimpleSummaryProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditTextPreference_SimpleSummaryProvider with fn static_class_name() {
  Some(b"androidx/preference/EditTextPreference$SimpleSummaryProvider")
}

///|
pub impl Eq for EditTextPreference_SimpleSummaryProvider with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EditTextPreference_SimpleSummaryProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditTextPreference_SimpleSummaryProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with Eq::{equal, not_equal}

///|
pub extend EditTextPreference_SimpleSummaryProvider with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EditTextPreference_SimpleSummaryProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EditTextPreference_SimpleSummaryProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditTextPreference_SimpleSummaryProvider {
  fn as_edit_text_preference_simple_summary_provider(Self) -> EditTextPreference_SimpleSummaryProvider
}

///|
pub impl IsEditTextPreference_SimpleSummaryProvider for EditTextPreference_SimpleSummaryProvider with fn as_edit_text_preference_simple_summary_provider(
  self,
) {
  self
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with IsEditTextPreference_SimpleSummaryProvider::{
  as_edit_text_preference_simple_summary_provider,
}

///|
pub impl IsPreference_SummaryProvider for EditTextPreference_SimpleSummaryProvider with fn as_preference_summary_provider(
  self,
) {
  Preference_SummaryProvider::from_jobject(self.0)
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with IsPreference_SummaryProvider::{
  as_preference_summary_provider,
}

///|
pub impl @JavaLang.IsObject for EditTextPreference_SimpleSummaryProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditTextPreference_SimpleSummaryProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_edit_text_preference_simple_summary_provider__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference$SimpleSummaryProvider", b"getInstance",
  b"()Landroidx/preference/EditTextPreference$SimpleSummaryProvider;", true,
)

///|
/// Retrieve a singleton instance of this simple `androidx.preference.Preference.SummaryProvider` implementation.
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference.SimpleSummaryProvider#getInstance()>
pub fn EditTextPreference_SimpleSummaryProvider::instance() -> EditTextPreference_SimpleSummaryProvider {
  let value = m_edit_text_preference_simple_summary_provider__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      EditTextPreference_SimpleSummaryProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EditTextPreference_SimpleSummaryProvider::from_jobject(obj)
  }
}

///|
let m_edit_text_preference_simple_summary_provider__provide_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/EditTextPreference$SimpleSummaryProvider", b"provideSummary",
  b"(Landroidx/preference/EditTextPreference;)Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/EditTextPreference.SimpleSummaryProvider#provideSummary(androidx.preference.EditTextPreference)>
pub fn[T : IsEditTextPreference] EditTextPreference_SimpleSummaryProvider::provide_summary(
  self : EditTextPreference_SimpleSummaryProvider,
  preference : T,
) -> @JavaLang.CharSequence? {
  let value = m_edit_text_preference_simple_summary_provider__provide_summary.invoke_obj_obj(
    self.0,
    preference.as_edit_text_preference().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EditTextPreference_SimpleSummaryProvider::cast(
  obj : T,
) -> EditTextPreference_SimpleSummaryProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
