///|
/// A simple `androidx.preference.Preference.SummaryProvider` implementation for a `ListPreference`.
/// signature: Ljava/lang/Object;Landroidx/preference/Preference$SummaryProvider<Landroidx/preference/ListPreference;>;
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference.SimpleSummaryProvider>
/// java: androidx.preference.ListPreference$SimpleSummaryProvider
pub struct ListPreference_SimpleSummaryProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListPreference_SimpleSummaryProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListPreference_SimpleSummaryProvider with fn from_jobject(
  obj,
) {
  ListPreference_SimpleSummaryProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListPreference_SimpleSummaryProvider with fn static_class_name() {
  Some(b"androidx/preference/ListPreference$SimpleSummaryProvider")
}

///|
pub impl Eq for ListPreference_SimpleSummaryProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListPreference_SimpleSummaryProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListPreference_SimpleSummaryProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListPreference_SimpleSummaryProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListPreference_SimpleSummaryProvider with Eq::{equal, not_equal}

///|
pub extend ListPreference_SimpleSummaryProvider with Hash::{hash_combine, hash}

///|
pub extend ListPreference_SimpleSummaryProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for ListPreference_SimpleSummaryProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ListPreference_SimpleSummaryProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListPreference_SimpleSummaryProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsListPreference_SimpleSummaryProvider {
  fn as_list_preference_simple_summary_provider(Self) -> ListPreference_SimpleSummaryProvider
}

///|
pub impl IsListPreference_SimpleSummaryProvider for ListPreference_SimpleSummaryProvider with fn as_list_preference_simple_summary_provider(
  self,
) {
  self
}

///|
pub extend ListPreference_SimpleSummaryProvider with IsListPreference_SimpleSummaryProvider::{
  as_list_preference_simple_summary_provider,
}

///|
pub impl IsPreference_SummaryProvider for ListPreference_SimpleSummaryProvider with fn as_preference_summary_provider(
  self,
) {
  Preference_SummaryProvider::from_jobject(self.0)
}

///|
pub extend ListPreference_SimpleSummaryProvider with IsPreference_SummaryProvider::{
  as_preference_summary_provider,
}

///|
pub impl @JavaLang.IsObject for ListPreference_SimpleSummaryProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListPreference_SimpleSummaryProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_list_preference_simple_summary_provider__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/ListPreference$SimpleSummaryProvider", b"getInstance", b"()Landroidx/preference/ListPreference$SimpleSummaryProvider;",
  true,
)

///|
/// Retrieve a singleton instance of this simple `androidx.preference.Preference.SummaryProvider` implementation.
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference.SimpleSummaryProvider#getInstance()>
pub fn ListPreference_SimpleSummaryProvider::instance() -> ListPreference_SimpleSummaryProvider {
  let value = m_list_preference_simple_summary_provider__instance.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ListPreference_SimpleSummaryProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ListPreference_SimpleSummaryProvider::from_jobject(obj)
  }
}

///|
let m_list_preference_simple_summary_provider__provide_summary : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/preference/ListPreference$SimpleSummaryProvider", b"provideSummary",
  b"(Landroidx/preference/ListPreference;)Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/ListPreference.SimpleSummaryProvider#provideSummary(androidx.preference.ListPreference)>
pub fn[T : IsListPreference] ListPreference_SimpleSummaryProvider::provide_summary(
  self : ListPreference_SimpleSummaryProvider,
  preference : T,
) -> @JavaLang.CharSequence? {
  let value = m_list_preference_simple_summary_provider__provide_summary.invoke_obj_obj(
    self.0,
    preference.as_list_preference().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListPreference_SimpleSummaryProvider::cast(
  obj : T,
) -> ListPreference_SimpleSummaryProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
