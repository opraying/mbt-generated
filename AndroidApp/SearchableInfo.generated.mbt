///|
/// Searchability meta-data for an activity.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo>
/// java: android.app.SearchableInfo
pub struct SearchableInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchableInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchableInfo with fn from_jobject(obj) {
  SearchableInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchableInfo with fn static_class_name() {
  Some(b"android/app/SearchableInfo")
}

///|
pub impl Eq for SearchableInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchableInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchableInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchableInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchableInfo with Eq::{equal, not_equal}

///|
pub extend SearchableInfo with Hash::{hash_combine, hash}

///|
pub extend SearchableInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchableInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchableInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchableInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchableInfo {
  fn as_searchable_info(Self) -> SearchableInfo
}

///|
pub impl IsSearchableInfo for SearchableInfo with fn as_searchable_info(self) {
  self
}

///|
pub extend SearchableInfo with IsSearchableInfo::{as_searchable_info}

///|
pub impl @AndroidOs.IsParcelable for SearchableInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SearchableInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SearchableInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchableInfo with @JavaLang.IsObject::{as_object}

///|
let f_searchable_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/SearchableInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/SearchableInfo;>;
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#CREATOR>
pub fn SearchableInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_searchable_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_searchable_info__auto_url_detect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"autoUrlDetect", b"()Z", false,
)

///|
/// Checks whether this searchable activity has auto URL detection turned on.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#autoUrlDetect()>
pub fn SearchableInfo::auto_url_detect(self : SearchableInfo) -> Bool {
  let value = m_searchable_info__auto_url_detect.invoke_bool_0(self.0)
  value
}

///|
let m_searchable_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#describeContents()>
pub fn SearchableInfo::describe_contents(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__hint_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getHintId", b"()I", false,
)

///|
/// Gets the resource id of the hint text.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getHintId()>
pub fn SearchableInfo::hint_id(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__hint_id.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__ime_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getImeOptions", b"()I", false,
)

///|
/// Gets the input method options specified in the searchable attributes.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getImeOptions()>
pub fn SearchableInfo::ime_options(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__ime_options.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getInputType", b"()I", false,
)

///|
/// Gets the input type as specified in the searchable attributes.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getInputType()>
pub fn SearchableInfo::input_type(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__query_after_zero_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"queryAfterZeroResults", b"()Z", false,
)

///|
/// Checks whether this searchable activity should be queried for suggestions if a prefix of the query has returned no results.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#queryAfterZeroResults()>
pub fn SearchableInfo::query_after_zero_results(self : SearchableInfo) -> Bool {
  let value = m_searchable_info__query_after_zero_results.invoke_bool_0(self.0)
  value
}

///|
let m_searchable_info__search_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSearchActivity", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Gets the component name of the searchable activity.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSearchActivity()>
pub fn SearchableInfo::search_activity(
  self : SearchableInfo,
) -> @AndroidContent.ComponentName? {
  let value = m_searchable_info__search_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ComponentName::from_jobject(obj))
  }
}

///|
let m_searchable_info__settings_description_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSettingsDescriptionId", b"()I", false,
)

///|
/// Gets the resource id of the description string to use for this source in system search settings, or `0` if none has been specified.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSettingsDescriptionId()>
pub fn SearchableInfo::settings_description_id(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__settings_description_id.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__should_include_in_global_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"shouldIncludeInGlobalSearch", b"()Z", false,
)

///|
/// Checks whether the searchable should be included in global search.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#shouldIncludeInGlobalSearch()>
pub fn SearchableInfo::should_include_in_global_search(
  self : SearchableInfo,
) -> Bool {
  let value = m_searchable_info__should_include_in_global_search.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_searchable_info__should_rewrite_query_from_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"shouldRewriteQueryFromData", b"()Z", false,
)

///|
/// Checks whether the text in the query field should come from the suggestion intent data.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#shouldRewriteQueryFromData()>
pub fn SearchableInfo::should_rewrite_query_from_data(
  self : SearchableInfo,
) -> Bool {
  let value = m_searchable_info__should_rewrite_query_from_data.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_searchable_info__should_rewrite_query_from_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"shouldRewriteQueryFromText", b"()Z", false,
)

///|
/// Checks whether the text in the query field should come from the suggestion title.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#shouldRewriteQueryFromText()>
pub fn SearchableInfo::should_rewrite_query_from_text(
  self : SearchableInfo,
) -> Bool {
  let value = m_searchable_info__should_rewrite_query_from_text.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_searchable_info__suggest_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestAuthority", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the search suggestion content provider authority.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestAuthority()>
pub fn SearchableInfo::suggest_authority(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_authority.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_intent_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestIntentAction", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the optional intent action for use with these suggestions.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestIntentAction()>
pub fn SearchableInfo::suggest_intent_action(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_intent_action.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_intent_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestIntentData", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the optional intent data for use with these suggestions.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestIntentData()>
pub fn SearchableInfo::suggest_intent_data(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_intent_data.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestPackage", b"()Ljava/lang/String;", false,
)

///|
/// Gets the name of the package where the suggestion provider lives, or `null`.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestPackage()>
pub fn SearchableInfo::suggest_package(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_package.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestPath", b"()Ljava/lang/String;", false,
)

///|
/// Gets the content provider path for obtaining search suggestions.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestPath()>
pub fn SearchableInfo::suggest_path(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_path.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_selection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestSelection", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the selection for obtaining search suggestions.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestSelection()>
pub fn SearchableInfo::suggest_selection(self : SearchableInfo) -> String? {
  let value = m_searchable_info__suggest_selection.invoke_string_0(self.0)
  value
}

///|
let m_searchable_info__suggest_threshold : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getSuggestThreshold", b"()I", false,
)

///|
/// Gets the suggestion threshold.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getSuggestThreshold()>
pub fn SearchableInfo::suggest_threshold(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__suggest_threshold.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__voice_language_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceLanguageId", b"()I", false,
)

///|
/// Gets the resource id of the spoken language to recognize in voice search.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceLanguageId()>
pub fn SearchableInfo::voice_language_id(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__voice_language_id.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__voice_language_mode_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceLanguageModeId", b"()I", false,
)

///|
/// Gets the resource id of the voice search language model string.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceLanguageModeId()>
pub fn SearchableInfo::voice_language_mode_id(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__voice_language_mode_id.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__voice_max_results : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceMaxResults", b"()I", false,
)

///|
/// The maximum number of voice recognition results to return.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceMaxResults()>
pub fn SearchableInfo::voice_max_results(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__voice_max_results.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__voice_prompt_text_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoicePromptTextId", b"()I", false,
)

///|
/// Gets the resource id of the voice prompt text string.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoicePromptTextId()>
pub fn SearchableInfo::voice_prompt_text_id(self : SearchableInfo) -> Int32 {
  let value = m_searchable_info__voice_prompt_text_id.invoke_i32_0(self.0)
  value
}

///|
let m_searchable_info__voice_search_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceSearchEnabled", b"()Z", false,
)

///|
/// Checks if the searchable activity wants the voice search button to be shown.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceSearchEnabled()>
pub fn SearchableInfo::voice_search_enabled(self : SearchableInfo) -> Bool {
  let value = m_searchable_info__voice_search_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_searchable_info__voice_search_launch_recognizer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceSearchLaunchRecognizer", b"()Z", false,
)

///|
/// Checks if voice search should start in-app search.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceSearchLaunchRecognizer()>
pub fn SearchableInfo::voice_search_launch_recognizer(
  self : SearchableInfo,
) -> Bool {
  let value = m_searchable_info__voice_search_launch_recognizer.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_searchable_info__voice_search_launch_web_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"getVoiceSearchLaunchWebSearch", b"()Z", false,
)

///|
/// Checks if voice search should start web search.
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#getVoiceSearchLaunchWebSearch()>
pub fn SearchableInfo::voice_search_launch_web_search(
  self : SearchableInfo,
) -> Bool {
  let value = m_searchable_info__voice_search_launch_web_search.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_searchable_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SearchableInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/SearchableInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SearchableInfo::write_to_parcel(
  self : SearchableInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_searchable_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchableInfo::cast(
  obj : T,
) -> SearchableInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
