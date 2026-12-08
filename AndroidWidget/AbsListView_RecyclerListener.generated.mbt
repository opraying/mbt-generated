///|
/// A RecyclerListener is used to receive a notification whenever a View is placed inside the RecycleBin's scrap heap.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.RecyclerListener>
/// java: android.widget.AbsListView$RecyclerListener
pub struct AbsListView_RecyclerListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsListView_RecyclerListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_RecyclerListener with fn from_jobject(
  obj,
) {
  AbsListView_RecyclerListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_RecyclerListener with fn static_class_name() {
  Some(b"android/widget/AbsListView$RecyclerListener")
}

///|
pub impl Eq for AbsListView_RecyclerListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsListView_RecyclerListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsListView_RecyclerListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsListView_RecyclerListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsListView_RecyclerListener with Eq::{equal, not_equal}

///|
pub extend AbsListView_RecyclerListener with Hash::{hash_combine, hash}

///|
pub extend AbsListView_RecyclerListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsListView_RecyclerListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsListView_RecyclerListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsListView_RecyclerListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsListView_RecyclerListener {
  fn as_abs_list_view_recycler_listener(Self) -> AbsListView_RecyclerListener
}

///|
pub impl IsAbsListView_RecyclerListener for AbsListView_RecyclerListener with fn as_abs_list_view_recycler_listener(
  self,
) {
  self
}

///|
pub extend AbsListView_RecyclerListener with IsAbsListView_RecyclerListener::{
  as_abs_list_view_recycler_listener,
}

///|
pub impl @JavaLang.IsObject for AbsListView_RecyclerListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsListView_RecyclerListener with @JavaLang.IsObject::{as_object}

///|
let m_abs_list_view_recycler_listener__on_moved_to_scrap_heap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsListView$RecyclerListener", b"onMovedToScrapHeap", b"(Landroid/view/View;)V",
  false,
)

///|
/// Indicates that the specified View was moved into the recycler's scrap heap.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.RecyclerListener#onMovedToScrapHeap(android.view.View)>
pub fn[T : @AndroidView.IsView] AbsListView_RecyclerListener::on_moved_to_scrap_heap(
  self : AbsListView_RecyclerListener,
  view : T,
) -> Unit {
  m_abs_list_view_recycler_listener__on_moved_to_scrap_heap.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsListView_RecyclerListener::cast(
  obj : T,
) -> AbsListView_RecyclerListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.AbsListView$RecyclerListener.onMovedToScrapHeap`.
pub fn AbsListView_RecyclerListener::implement(
  on_moved_to_scrap_heap : (@AndroidView.View?) -> Unit raise?,
) -> AbsListView_RecyclerListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AbsListView$RecyclerListener"],
    (__sig, __args) => {
      if __sig == "onMovedToScrapHeap(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.View? = match __args[0] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        on_moved_to_scrap_heap(__a0)
        None
      } else {
        None
      }
    },
  )
  AbsListView_RecyclerListener::from_jobject(__proxy)
}
