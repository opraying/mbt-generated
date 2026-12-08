///|
/// Interface definition for a callback to be invoked when the focus state within the view tree changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnGlobalFocusChangeListener>
/// java: android.view.ViewTreeObserver$OnGlobalFocusChangeListener
pub struct ViewTreeObserver_OnGlobalFocusChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalFocusChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalFocusChangeListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnGlobalFocusChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnGlobalFocusChangeListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnGlobalFocusChangeListener")
}

///|
pub impl Eq for ViewTreeObserver_OnGlobalFocusChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnGlobalFocusChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnGlobalFocusChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnGlobalFocusChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnGlobalFocusChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewTreeObserver_OnGlobalFocusChangeListener {
  fn as_view_tree_observer_on_global_focus_change_listener(Self) -> ViewTreeObserver_OnGlobalFocusChangeListener
}

///|
pub impl IsViewTreeObserver_OnGlobalFocusChangeListener for ViewTreeObserver_OnGlobalFocusChangeListener with fn as_view_tree_observer_on_global_focus_change_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with IsViewTreeObserver_OnGlobalFocusChangeListener::{
  as_view_tree_observer_on_global_focus_change_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnGlobalFocusChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnGlobalFocusChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_global_focus_change_listener__on_global_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnGlobalFocusChangeListener", b"onGlobalFocusChanged",
  b"(Landroid/view/View;Landroid/view/View;)V", false,
)

///|
/// Callback method to be invoked when the focus changes in the view tree.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnGlobalFocusChangeListener#onGlobalFocusChanged(android.view.View,%20android.view.View)>
pub fn[T0 : IsView, T1 : IsView] ViewTreeObserver_OnGlobalFocusChangeListener::on_global_focus_changed(
  self : ViewTreeObserver_OnGlobalFocusChangeListener,
  old_focus : T0,
  new_focus : T1,
) -> Unit {
  m_view_tree_observer_on_global_focus_change_listener__on_global_focus_changed.invoke_void_obj_obj(
    self.0,
    old_focus.as_view().as_jobject(),
    new_focus.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnGlobalFocusChangeListener::cast(
  obj : T,
) -> ViewTreeObserver_OnGlobalFocusChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnGlobalFocusChangeListener.onGlobalFocusChanged`.
pub fn ViewTreeObserver_OnGlobalFocusChangeListener::implement(
  on_global_focus_changed : (View?, View?) -> Unit raise?,
) -> ViewTreeObserver_OnGlobalFocusChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnGlobalFocusChangeListener"],
    (__sig, __args) => {
      if __sig ==
        "onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : View? = match __args[1] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        on_global_focus_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnGlobalFocusChangeListener::from_jobject(__proxy)
}
