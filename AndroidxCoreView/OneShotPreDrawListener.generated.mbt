///|
/// An OnPreDrawListener that will remove itself after one OnPreDraw call.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener>
/// java: androidx.core.view.OneShotPreDrawListener
pub struct OneShotPreDrawListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OneShotPreDrawListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OneShotPreDrawListener with fn from_jobject(
  obj,
) {
  OneShotPreDrawListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for OneShotPreDrawListener with fn static_class_name() {
  Some(b"androidx/core/view/OneShotPreDrawListener")
}

///|
pub impl Eq for OneShotPreDrawListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OneShotPreDrawListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OneShotPreDrawListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OneShotPreDrawListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OneShotPreDrawListener with Eq::{equal, not_equal}

///|
pub extend OneShotPreDrawListener with Hash::{hash_combine, hash}

///|
pub extend OneShotPreDrawListener with Show::{output, to_string}

///|
pub impl @debug.Debug for OneShotPreDrawListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OneShotPreDrawListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OneShotPreDrawListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsOneShotPreDrawListener {
  fn as_one_shot_pre_draw_listener(Self) -> OneShotPreDrawListener
}

///|
pub impl IsOneShotPreDrawListener for OneShotPreDrawListener with fn as_one_shot_pre_draw_listener(
  self,
) {
  self
}

///|
pub extend OneShotPreDrawListener with IsOneShotPreDrawListener::{
  as_one_shot_pre_draw_listener,
}

///|
pub impl @AndroidView.IsView_OnAttachStateChangeListener for OneShotPreDrawListener with fn as_view_on_attach_state_change_listener(
  self,
) {
  @AndroidView.View_OnAttachStateChangeListener::from_jobject(self.0)
}

///|
pub extend OneShotPreDrawListener with @AndroidView.IsView_OnAttachStateChangeListener::{
  as_view_on_attach_state_change_listener,
}

///|
pub impl @AndroidView.IsViewTreeObserver_OnPreDrawListener for OneShotPreDrawListener with fn as_view_tree_observer_on_pre_draw_listener(
  self,
) {
  @AndroidView.ViewTreeObserver_OnPreDrawListener::from_jobject(self.0)
}

///|
pub extend OneShotPreDrawListener with @AndroidView.IsViewTreeObserver_OnPreDrawListener::{
  as_view_tree_observer_on_pre_draw_listener,
}

///|
pub impl @JavaLang.IsObject for OneShotPreDrawListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OneShotPreDrawListener with @JavaLang.IsObject::{as_object}

///|
let m_one_shot_pre_draw_listener__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OneShotPreDrawListener", b"add", b"(Landroid/view/View;Ljava/lang/Runnable;)Landroidx/core/view/OneShotPreDrawListener;",
  true,
)

///|
/// Creates a OneShotPreDrawListener and adds it to view's ViewTreeObserver.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener#add(android.view.View,%20java.lang.Runnable)>
pub fn[T0 : @AndroidView.IsView, T1 : @JavaLang.IsRunnable] OneShotPreDrawListener::add(
  view : T0,
  runnable : T1,
) -> OneShotPreDrawListener? {
  let args = m_one_shot_pre_draw_listener__add.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = runnable.as_runnable().as_jobject()
  args.set_obj(1, held1)
  let value = m_one_shot_pre_draw_listener__add.invoke_static_obj(args)
  m_one_shot_pre_draw_listener__add.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(OneShotPreDrawListener::from_jobject(obj))
  }
}

///|
let m_one_shot_pre_draw_listener__on_pre_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OneShotPreDrawListener", b"onPreDraw", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener#onPreDraw()>
pub fn OneShotPreDrawListener::on_pre_draw(
  self : OneShotPreDrawListener,
) -> Bool {
  let value = m_one_shot_pre_draw_listener__on_pre_draw.invoke_bool_0(self.0)
  value
}

///|
let m_one_shot_pre_draw_listener__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OneShotPreDrawListener", b"onViewAttachedToWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener#onViewAttachedToWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] OneShotPreDrawListener::on_view_attached_to_window(
  self : OneShotPreDrawListener,
  v : T,
) -> Unit {
  m_one_shot_pre_draw_listener__on_view_attached_to_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_one_shot_pre_draw_listener__on_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OneShotPreDrawListener", b"onViewDetachedFromWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener#onViewDetachedFromWindow(android.view.View)>
pub fn[T : @AndroidView.IsView] OneShotPreDrawListener::on_view_detached_from_window(
  self : OneShotPreDrawListener,
  v : T,
) -> Unit {
  m_one_shot_pre_draw_listener__on_view_detached_from_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_one_shot_pre_draw_listener__remove_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/OneShotPreDrawListener", b"removeListener", b"()V", false,
)

///|
/// Removes the listener from the ViewTreeObserver.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OneShotPreDrawListener#removeListener()>
pub fn OneShotPreDrawListener::remove_listener(
  self : OneShotPreDrawListener,
) -> Unit {
  m_one_shot_pre_draw_listener__remove_listener.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] OneShotPreDrawListener::cast(
  obj : T,
) -> OneShotPreDrawListener? {
  @JniRuntime.cast(obj.as_jobject())
}
