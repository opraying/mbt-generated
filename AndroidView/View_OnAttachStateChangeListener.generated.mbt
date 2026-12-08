///|
/// Interface definition for a callback to be invoked when this view is attached or detached from its window.
/// Docs: <https://developer.android.com/reference/android/view/View.OnAttachStateChangeListener>
/// java: android.view.View$OnAttachStateChangeListener
pub struct View_OnAttachStateChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnAttachStateChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnAttachStateChangeListener with fn from_jobject(
  obj,
) {
  View_OnAttachStateChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnAttachStateChangeListener with fn static_class_name() {
  Some(b"android/view/View$OnAttachStateChangeListener")
}

///|
pub impl Eq for View_OnAttachStateChangeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnAttachStateChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnAttachStateChangeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnAttachStateChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnAttachStateChangeListener with Eq::{equal, not_equal}

///|
pub extend View_OnAttachStateChangeListener with Hash::{hash_combine, hash}

///|
pub extend View_OnAttachStateChangeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnAttachStateChangeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnAttachStateChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnAttachStateChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnAttachStateChangeListener {
  fn as_view_on_attach_state_change_listener(Self) -> View_OnAttachStateChangeListener
}

///|
pub impl IsView_OnAttachStateChangeListener for View_OnAttachStateChangeListener with fn as_view_on_attach_state_change_listener(
  self,
) {
  self
}

///|
pub extend View_OnAttachStateChangeListener with IsView_OnAttachStateChangeListener::{
  as_view_on_attach_state_change_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnAttachStateChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnAttachStateChangeListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_attach_state_change_listener__on_view_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnAttachStateChangeListener", b"onViewAttachedToWindow", b"(Landroid/view/View;)V",
  false,
)

///|
/// Called when the view is attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View.OnAttachStateChangeListener#onViewAttachedToWindow(android.view.View)>
pub fn[T : IsView] View_OnAttachStateChangeListener::on_view_attached_to_window(
  self : View_OnAttachStateChangeListener,
  v : T,
) -> Unit {
  m_view_on_attach_state_change_listener__on_view_attached_to_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
let m_view_on_attach_state_change_listener__on_view_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnAttachStateChangeListener", b"onViewDetachedFromWindow",
  b"(Landroid/view/View;)V", false,
)

///|
/// Called when the view is detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View.OnAttachStateChangeListener#onViewDetachedFromWindow(android.view.View)>
pub fn[T : IsView] View_OnAttachStateChangeListener::on_view_detached_from_window(
  self : View_OnAttachStateChangeListener,
  v : T,
) -> Unit {
  m_view_on_attach_state_change_listener__on_view_detached_from_window.invoke_void_obj(
    self.0,
    v.as_view().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnAttachStateChangeListener::cast(
  obj : T,
) -> View_OnAttachStateChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnAttachStateChangeListener`.
pub fn View_OnAttachStateChangeListener::implement(
  on_view_attached_to_window? : (View) -> Unit raise?,
  on_view_detached_from_window? : (View) -> Unit raise?,
) -> View_OnAttachStateChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnAttachStateChangeListener"],
    (__sig, __args) => {
      if __sig == "onViewAttachedToWindow(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_view_attached_to_window {
          None => None
          Some(__cb) => {
            let __a0 : View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => View::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onViewDetachedFromWindow(Landroid/view/View;)V" &&
        __args.length() >= 1 {
        match on_view_detached_from_window {
          None => None
          Some(__cb) => {
            let __a0 : View = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                View::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => View::from_jobject(obj)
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
  View_OnAttachStateChangeListener::from_jobject(__proxy)
}
