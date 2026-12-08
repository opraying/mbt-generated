///|
/// An OnScrollListener can be added to a RecyclerView to receive messages when a scrolling event has occurred on that RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnScrollListener>
/// java: androidx.recyclerview.widget.RecyclerView$OnScrollListener
pub struct RecyclerView_OnScrollListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnScrollListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnScrollListener with fn from_jobject(
  obj,
) {
  RecyclerView_OnScrollListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnScrollListener with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$OnScrollListener")
}

///|
pub impl Eq for RecyclerView_OnScrollListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_OnScrollListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_OnScrollListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_OnScrollListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_OnScrollListener with Eq::{equal, not_equal}

///|
pub extend RecyclerView_OnScrollListener with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_OnScrollListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_OnScrollListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_OnScrollListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_OnScrollListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_OnScrollListener {
  fn as_recycler_view_on_scroll_listener(Self) -> RecyclerView_OnScrollListener
}

///|
pub impl IsRecyclerView_OnScrollListener for RecyclerView_OnScrollListener with fn as_recycler_view_on_scroll_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_OnScrollListener with IsRecyclerView_OnScrollListener::{
  as_recycler_view_on_scroll_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_OnScrollListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_OnScrollListener with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_on_scroll_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnScrollListener", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnScrollListener#OnScrollListener()>
pub fn RecyclerView_OnScrollListener::new() -> RecyclerView_OnScrollListener {
  let made = m_recycler_view_on_scroll_listener__new.invoke_new_0()
  match made {
    Some(obj) => RecyclerView_OnScrollListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RecyclerView_OnScrollListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_recycler_view_on_scroll_listener__on_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnScrollListener", b"onScrollStateChanged",
  b"(Landroidx/recyclerview/widget/RecyclerView;I)V", false,
)

///|
/// Callback method to be invoked when RecyclerView's scroll state changes.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnScrollListener#onScrollStateChanged(androidx.recyclerview.widget.RecyclerView,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_OnScrollListener::on_scroll_state_changed(
  self : RecyclerView_OnScrollListener,
  recycler_view : T,
  new_state : Int32,
) -> Unit {
  m_recycler_view_on_scroll_listener__on_scroll_state_changed.invoke_void_obj_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    new_state,
  )
}

///|
let m_recycler_view_on_scroll_listener__on_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnScrollListener", b"onScrolled", b"(Landroidx/recyclerview/widget/RecyclerView;II)V",
  false,
)

///|
/// Callback method to be invoked when the RecyclerView has been scrolled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnScrollListener#onScrolled(androidx.recyclerview.widget.RecyclerView,%20int,%20int)>
pub fn[T : IsRecyclerView] RecyclerView_OnScrollListener::on_scrolled(
  self : RecyclerView_OnScrollListener,
  recycler_view : T,
  dx : Int32,
  dy : Int32,
) -> Unit {
  m_recycler_view_on_scroll_listener__on_scrolled.invoke_void_obj_i32_i32(
    self.0,
    recycler_view.as_recycler_view().as_jobject(),
    dx,
    dy,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_OnScrollListener::cast(
  obj : T,
) -> RecyclerView_OnScrollListener? {
  @JniRuntime.cast(obj.as_jobject())
}
