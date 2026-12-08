///|
/// A Listener interface that can be attached to a RecylcerView to get notified whenever a ViewHolder is attached to or detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnChildAttachStateChangeListener>
/// java: androidx.recyclerview.widget.RecyclerView$OnChildAttachStateChangeListener
pub struct RecyclerView_OnChildAttachStateChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnChildAttachStateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnChildAttachStateChangeListener with fn from_jobject(
  obj,
) {
  RecyclerView_OnChildAttachStateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_OnChildAttachStateChangeListener with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener",
  )
}

///|
pub impl Eq for RecyclerView_OnChildAttachStateChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_OnChildAttachStateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_OnChildAttachStateChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_OnChildAttachStateChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_OnChildAttachStateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_OnChildAttachStateChangeListener {
  fn as_recycler_view_on_child_attach_state_change_listener(Self) -> RecyclerView_OnChildAttachStateChangeListener
}

///|
pub impl IsRecyclerView_OnChildAttachStateChangeListener for RecyclerView_OnChildAttachStateChangeListener with fn as_recycler_view_on_child_attach_state_change_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with IsRecyclerView_OnChildAttachStateChangeListener::{
  as_recycler_view_on_child_attach_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_OnChildAttachStateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_OnChildAttachStateChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recycler_view_on_child_attach_state_change_listener__on_child_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener",
  b"onChildViewAttachedToWindow", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a view is attached to the RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnChildAttachStateChangeListener#onChildViewAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_OnChildAttachStateChangeListener::on_child_view_attached_to_window(
  self : RecyclerView_OnChildAttachStateChangeListener,
  view : T,
) -> Unit {
  m_recycler_view_on_child_attach_state_change_listener__on_child_view_attached_to_window.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_recycler_view_on_child_attach_state_change_listener__on_child_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener",
  b"onChildViewDetachedFromWindow", b"(Landroid/view/View;)V", false,
)

///|
/// Called when a view is detached from RecyclerView.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.OnChildAttachStateChangeListener#onChildViewDetachedFromWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] RecyclerView_OnChildAttachStateChangeListener::on_child_view_detached_from_window(
  self : RecyclerView_OnChildAttachStateChangeListener,
  view : T,
) -> Unit {
  m_recycler_view_on_child_attach_state_change_listener__on_child_view_detached_from_window.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_OnChildAttachStateChangeListener::cast(
  obj : T,
) -> RecyclerView_OnChildAttachStateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$OnChildAttachStateChangeListener`.
pub fn RecyclerView_OnChildAttachStateChangeListener::implement(
  on_child_view_attached_to_window? : (@AndroidView.View) -> Unit raise?,
  on_child_view_detached_from_window? : (@AndroidView.View) -> Unit raise?,
) -> RecyclerView_OnChildAttachStateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener",
    ],
    (__sig, __args) => {
      if __sig == "onChildViewAttachedToWindow(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_child_view_attached_to_window {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onChildViewDetachedFromWindow(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_child_view_detached_from_window {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidView.View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidView.View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  RecyclerView_OnChildAttachStateChangeListener::from_jobject(__proxy)
}
