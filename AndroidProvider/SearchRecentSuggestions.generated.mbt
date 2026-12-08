///|
/// This is a utility class providing access to `android.content.SearchRecentSuggestionsProvider`.
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions>
/// java: android.provider.SearchRecentSuggestions
pub struct SearchRecentSuggestions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestions with fn from_jobject(
  obj,
) {
  SearchRecentSuggestions(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchRecentSuggestions with fn static_class_name() {
  Some(b"android/provider/SearchRecentSuggestions")
}

///|
pub impl Eq for SearchRecentSuggestions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchRecentSuggestions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchRecentSuggestions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchRecentSuggestions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchRecentSuggestions with Eq::{equal, not_equal}

///|
pub extend SearchRecentSuggestions with Hash::{hash_combine, hash}

///|
pub extend SearchRecentSuggestions with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchRecentSuggestions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchRecentSuggestions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchRecentSuggestions with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchRecentSuggestions {
  fn as_search_recent_suggestions(Self) -> SearchRecentSuggestions
}

///|
pub impl IsSearchRecentSuggestions for SearchRecentSuggestions with fn as_search_recent_suggestions(
  self,
) {
  self
}

///|
pub extend SearchRecentSuggestions with IsSearchRecentSuggestions::{
  as_search_recent_suggestions,
}

///|
pub impl @JavaLang.IsObject for SearchRecentSuggestions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchRecentSuggestions with @JavaLang.IsObject::{as_object}

///|
let f_search_recent_suggestions__queries_projection_1line : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/SearchRecentSuggestions", b"QUERIES_PROJECTION_1LINE", b"[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_1LINE>
pub fn SearchRecentSuggestions::get_queries_projection_1line() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  match f_search_recent_suggestions__queries_projection_1line.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let f_search_recent_suggestions__queries_projection_2line : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/SearchRecentSuggestions", b"QUERIES_PROJECTION_2LINE", b"[Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_2LINE>
pub fn SearchRecentSuggestions::get_queries_projection_2line() -> @JniRuntime.JObjectArray[
  @JavaLang.JString,
]? {
  match f_search_recent_suggestions__queries_projection_2line.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_DATE_INDEX>
pub const SearchRecentSuggestions_QUERIES_PROJECTION_DATE_INDEX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_DISPLAY1_INDEX>
pub const SearchRecentSuggestions_QUERIES_PROJECTION_DISPLAY1_INDEX : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_DISPLAY2_INDEX>
pub const SearchRecentSuggestions_QUERIES_PROJECTION_DISPLAY2_INDEX : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#QUERIES_PROJECTION_QUERY_INDEX>
pub const SearchRecentSuggestions_QUERIES_PROJECTION_QUERY_INDEX : Int32 = 2

///|
let m_search_recent_suggestions__clear_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SearchRecentSuggestions", b"clearHistory", b"()V", false,
)

///|
/// Completely delete the history.
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#clearHistory()>
pub fn SearchRecentSuggestions::clear_history(
  self : SearchRecentSuggestions,
) -> Unit {
  m_search_recent_suggestions__clear_history.invoke_void_0(self.0)
}

///|
let m_search_recent_suggestions__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SearchRecentSuggestions", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;I)V",
  false,
)

///|
/// Although provider utility classes are typically static, this one must be constructed because it needs to be initialized using the same values that you provided in your `android.content.SearchRecentSuggestionsProvider`.
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#SearchRecentSuggestions(android.content.Context,%20java.lang.String,%20int)>
pub fn[T : @AndroidContent.IsContext] SearchRecentSuggestions::new(
  context : T,
  authority : String,
  mode : Int32,
) -> SearchRecentSuggestions {
  let args = m_search_recent_suggestions__new.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  args.set_i32(2, mode)
  let made = m_search_recent_suggestions__new.invoke_new(args)
  args.drop_locals()
  m_search_recent_suggestions__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SearchRecentSuggestions::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SearchRecentSuggestions::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_search_recent_suggestions__save_recent_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SearchRecentSuggestions", b"saveRecentQuery", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Add a query to the recent queries list.
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#saveRecentQuery(java.lang.String,%20java.lang.String)>
pub fn SearchRecentSuggestions::save_recent_query(
  self : SearchRecentSuggestions,
  query_string : String,
  line2 : String,
) -> Unit {
  let args = m_search_recent_suggestions__save_recent_query.borrow_args(2)
  args.set_string(0, query_string)
  args.set_string(1, line2)
  m_search_recent_suggestions__save_recent_query.invoke_void(self.0, args)
  args.drop_locals()
  m_search_recent_suggestions__save_recent_query.release_args()
}

///|
let m_search_recent_suggestions__truncate_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/SearchRecentSuggestions", b"truncateHistory", b"(Landroid/content/ContentResolver;I)V",
  false,
)

///|
/// Reduces the length of the history table, to prevent it from growing too large.
/// Docs: <https://developer.android.com/reference/android/provider/SearchRecentSuggestions#truncateHistory(android.content.ContentResolver,%20int)>
pub fn[T : @AndroidContent.IsContentResolver] SearchRecentSuggestions::truncate_history(
  self : SearchRecentSuggestions,
  cr : T,
  max_entries : Int32,
) -> Unit {
  m_search_recent_suggestions__truncate_history.invoke_void_obj_i32(
    self.0,
    cr.as_content_resolver().as_jobject(),
    max_entries,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchRecentSuggestions::cast(
  obj : T,
) -> SearchRecentSuggestions? {
  @JniRuntime.cast(obj.as_jobject())
}
