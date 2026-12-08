///|
/// This interface is used to inform listeners when all pending or running animations in an ItemAnimator are finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemAnimatorFinishedListener>
/// java: androidx.recyclerview.widget.RecyclerView$ItemAnimator$ItemAnimatorFinishedListener
pub struct RecyclerView_ItemAnimator_ItemAnimatorFinishedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn from_jobject(
  obj,
) {
  RecyclerView_ItemAnimator_ItemAnimatorFinishedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn static_class_name() {
  Some(
    b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener",
  )
}

///|
pub impl Eq for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecyclerView_ItemAnimator_ItemAnimatorFinishedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener {
  fn as_recycler_view_item_animator_item_animator_finished_listener(Self) -> RecyclerView_ItemAnimator_ItemAnimatorFinishedListener
}

///|
pub impl IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn as_recycler_view_item_animator_item_animator_finished_listener(
  self,
) {
  self
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with IsRecyclerView_ItemAnimator_ItemAnimatorFinishedListener::{
  as_recycler_view_item_animator_item_animator_finished_listener,
}

///|
pub impl @JavaLang.IsObject for RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecyclerView_ItemAnimator_ItemAnimatorFinishedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_recycler_view_item_animator_item_animator_finished_listener__on_animations_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener",
  b"onAnimationsFinished", b"()V", false,
)

///|
/// Notifies when all pending or running animations in an ItemAnimator are finished.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/RecyclerView.ItemAnimator.ItemAnimatorFinishedListener#onAnimationsFinished()>
pub fn RecyclerView_ItemAnimator_ItemAnimatorFinishedListener::on_animations_finished(
  self : RecyclerView_ItemAnimator_ItemAnimatorFinishedListener,
) -> Unit {
  m_recycler_view_item_animator_item_animator_finished_listener__on_animations_finished.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RecyclerView_ItemAnimator_ItemAnimatorFinishedListener::cast(
  obj : T,
) -> RecyclerView_ItemAnimator_ItemAnimatorFinishedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.recyclerview.widget.RecyclerView$ItemAnimator$ItemAnimatorFinishedListener.onAnimationsFinished`.
pub fn RecyclerView_ItemAnimator_ItemAnimatorFinishedListener::implement(
  on_animations_finished : () -> Unit raise?,
) -> RecyclerView_ItemAnimator_ItemAnimatorFinishedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorFinishedListener",
    ],
    (__sig, _args) => {
      if __sig == "onAnimationsFinished()V" {
        on_animations_finished()
        None
      } else {
        None
      }
    },
  )
  RecyclerView_ItemAnimator_ItemAnimatorFinishedListener::from_jobject(__proxy)
}
