///|
/// Callbacks for changes to the query text.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnQueryTextListener>
/// java: androidx.appcompat.widget.SearchView$OnQueryTextListener
pub struct SearchView_OnQueryTextListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SearchView_OnQueryTextListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnQueryTextListener with fn from_jobject(
  obj,
) {
  SearchView_OnQueryTextListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SearchView_OnQueryTextListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/SearchView$OnQueryTextListener")
}

///|
pub impl Eq for SearchView_OnQueryTextListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SearchView_OnQueryTextListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SearchView_OnQueryTextListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SearchView_OnQueryTextListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SearchView_OnQueryTextListener with Eq::{equal, not_equal}

///|
pub extend SearchView_OnQueryTextListener with Hash::{hash_combine, hash}

///|
pub extend SearchView_OnQueryTextListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SearchView_OnQueryTextListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SearchView_OnQueryTextListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SearchView_OnQueryTextListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSearchView_OnQueryTextListener {
  fn as_search_view_on_query_text_listener(Self) -> SearchView_OnQueryTextListener
}

///|
pub impl IsSearchView_OnQueryTextListener for SearchView_OnQueryTextListener with fn as_search_view_on_query_text_listener(
  self,
) {
  self
}

///|
pub extend SearchView_OnQueryTextListener with IsSearchView_OnQueryTextListener::{
  as_search_view_on_query_text_listener,
}

///|
pub impl @JavaLang.IsObject for SearchView_OnQueryTextListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SearchView_OnQueryTextListener with @JavaLang.IsObject::{as_object}

///|
let m_search_view_on_query_text_listener__on_query_text_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$OnQueryTextListener", b"onQueryTextChange",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Called when the query text is changed by the user.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnQueryTextListener#onQueryTextChange(java.lang.String)>
pub fn SearchView_OnQueryTextListener::on_query_text_change(
  self : SearchView_OnQueryTextListener,
  new_text : String,
) -> Bool {
  let args = m_search_view_on_query_text_listener__on_query_text_change.borrow_args(
    1,
  )
  args.set_string(0, new_text)
  let value = m_search_view_on_query_text_listener__on_query_text_change.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_view_on_query_text_listener__on_query_text_change.release_args()
  value
}

///|
let m_search_view_on_query_text_listener__on_query_text_submit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/SearchView$OnQueryTextListener", b"onQueryTextSubmit",
  b"(Ljava/lang/String;)Z", false,
)

///|
/// Called when the user submits the query.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/SearchView.OnQueryTextListener#onQueryTextSubmit(java.lang.String)>
pub fn SearchView_OnQueryTextListener::on_query_text_submit(
  self : SearchView_OnQueryTextListener,
  query : String,
) -> Bool {
  let args = m_search_view_on_query_text_listener__on_query_text_submit.borrow_args(
    1,
  )
  args.set_string(0, query)
  let value = m_search_view_on_query_text_listener__on_query_text_submit.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_search_view_on_query_text_listener__on_query_text_submit.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SearchView_OnQueryTextListener::cast(
  obj : T,
) -> SearchView_OnQueryTextListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.SearchView$OnQueryTextListener`.
pub fn SearchView_OnQueryTextListener::implement(
  on_query_text_submit? : (String?) -> Bool raise?,
  on_query_text_change? : (String?) -> Bool raise?,
) -> SearchView_OnQueryTextListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/SearchView$OnQueryTextListener"],
    (__sig, __args) => {
      if __sig == "onQueryTextSubmit(Ljava/lang/String;)Z" &&
        __args.length() >= 1 {
        match on_query_text_submit {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onQueryTextChange(Ljava/lang/String;)Z" &&
        __args.length() >= 1 {
        match on_query_text_change {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : String? = match __args[0] {
              None => None
              Some(obj) => Some(obj.as_string())
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else {
        None
      }
    },
  )
  SearchView_OnQueryTextListener::from_jobject(__proxy)
}
