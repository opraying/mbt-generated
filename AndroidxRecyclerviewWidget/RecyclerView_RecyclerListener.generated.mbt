///|
/// A RecyclerListener can be set on a RecyclerView to receive messages whenever a view is recycled.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecyclerListener>
/// java: androidx.recyclerview.widget.RecyclerView$RecyclerListener
pub struct RecyclerView_RecyclerListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecyclerListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecyclerListener with fn from_jobject(
  obj,
) {
  RecyclerView_RecyclerListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_RecyclerListener with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/RecyclerView$RecyclerListener")
}

///|
pub impl Eq for RecyclerView_RecyclerListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_RecyclerListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_RecyclerListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_RecyclerListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_RecyclerListener with Eq::{equal, not_equal}

///|
pub extend RecyclerView_RecyclerListener with Hash::{hash_combine, hash}

///|
pub extend RecyclerView_RecyclerListener with Show::{output, to_string}

///|
pub impl @debug.Debug for RecyclerView_RecyclerListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RecyclerView_RecyclerListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_RecyclerListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecyclerView_RecyclerListener {
  fn as_recycler_view_recycler_listener(Self) -> RecyclerView_RecyclerListener
}

///|
pub impl IsRecyclerView_RecyclerListener for RecyclerView_RecyclerListener with fn as_recycler_view_recycler_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_RecyclerListener with IsRecyclerView_RecyclerListener::{
  as_recycler_view_recycler_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_RecyclerListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_RecyclerListener with @JavaLang.IsObject::{as_object}

///|
let m_recycler_view_recycler_listener__on_view_recycled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$RecyclerListener", b"onViewRecycled",
  b"(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.RecyclerListener#onViewRecycled(androidx.recyclerview.widget.RecyclerView.ViewHolder)>
pub fn[T : IsRecyclerView_ViewHolder] RecyclerView_RecyclerListener::on_view_recycled(
  self : RecyclerView_RecyclerListener,
  holder : T,
) -> Unit {
  m_recycler_view_recycler_listener__on_view_recycled.invoke_void_obj(
    self.0,
    holder.as_recycler_view_view_holder().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_RecyclerListener::cast(
  obj : T,
) -> RecyclerView_RecyclerListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$RecyclerListener.onViewRecycled`.
pub fn RecyclerView_RecyclerListener::implement(
  on_view_recycled : (RecyclerView_ViewHolder) -> Unit raise?,
) -> RecyclerView_RecyclerListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/recyclerview/widget/RecyclerView$RecyclerListener"],
    (__sig, __args) => {
      if __sig ==
        "onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V" &&
        __args.length() >= 1 {
        let __a0 : RecyclerView_ViewHolder = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            RecyclerView_ViewHolder::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => RecyclerView_ViewHolder::from_jobject(obj)
        }
        on_view_recycled(__a0)
        None
      } else {
        None
      }
    },
  )
  RecyclerView_RecyclerListener::from_jobject(__proxy)
}
