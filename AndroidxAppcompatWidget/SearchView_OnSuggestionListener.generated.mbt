///|
/// Callback interface for selection events on suggestions.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnSuggestionListener>
/// java: androidx.appcompat.widget.SearchView$OnSuggestionListener
pub struct SearchView_OnSuggestionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchView_OnSuggestionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnSuggestionListener with fn from_jobject(
  obj,
) {
  SearchView_OnSuggestionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnSuggestionListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SearchView$OnSuggestionListener")
}

///|
pub impl Eq for SearchView_OnSuggestionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchView_OnSuggestionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchView_OnSuggestionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchView_OnSuggestionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchView_OnSuggestionListener with Eq::{equal, not_equal}

///|
pub extend SearchView_OnSuggestionListener with Hash::{hash_combine, hash}

///|
pub extend SearchView_OnSuggestionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchView_OnSuggestionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchView_OnSuggestionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchView_OnSuggestionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchView_OnSuggestionListener {
  fn as_search_view_on_suggestion_listener(Self) -> SearchView_OnSuggestionListener
}

///|
pub impl IsSearchView_OnSuggestionListener for SearchView_OnSuggestionListener with fn as_search_view_on_suggestion_listener(
  self,
) {
  self
}

///|
pub extend SearchView_OnSuggestionListener with IsSearchView_OnSuggestionListener::{
  as_search_view_on_suggestion_listener,
}

///|
pub impl @JavaLang.IsObject for SearchView_OnSuggestionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchView_OnSuggestionListener with @JavaLang.IsObject::{as_object}

///|
let m_search_view_on_suggestion_listener__on_suggestion_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$OnSuggestionListener", b"onSuggestionClick",
  b"(I)Z", false,
)

///|
/// Called when a suggestion was clicked.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnSuggestionListener#onSuggestionClick(int)>
pub fn SearchView_OnSuggestionListener::on_suggestion_click(
  self : SearchView_OnSuggestionListener,
  position : Int32,
) -> Bool {
  let value = m_search_view_on_suggestion_listener__on_suggestion_click.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
let m_search_view_on_suggestion_listener__on_suggestion_select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$OnSuggestionListener", b"onSuggestionSelect",
  b"(I)Z", false,
)

///|
/// Called when a suggestion was selected by navigating to it.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnSuggestionListener#onSuggestionSelect(int)>
pub fn SearchView_OnSuggestionListener::on_suggestion_select(
  self : SearchView_OnSuggestionListener,
  position : Int32,
) -> Bool {
  let value = m_search_view_on_suggestion_listener__on_suggestion_select.invoke_bool_i32(
    self.0,
    position,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchView_OnSuggestionListener::cast(
  obj : T,
) -> SearchView_OnSuggestionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.SearchView$OnSuggestionListener`.
pub fn SearchView_OnSuggestionListener::implement(
  on_suggestion_select? : (Int32) -> Bool raise?,
  on_suggestion_click? : (Int32) -> Bool raise?,
) -> SearchView_OnSuggestionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/SearchView$OnSuggestionListener"],
    (__sig, __args) => {
      if __sig == "onSuggestionSelect(I)Z" && __args.length() >= 1 {
        match on_suggestion_select {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onSuggestionClick(I)Z" && __args.length() >= 1 {
        match on_suggestion_click {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  SearchView_OnSuggestionListener::from_jobject(__proxy)
}
