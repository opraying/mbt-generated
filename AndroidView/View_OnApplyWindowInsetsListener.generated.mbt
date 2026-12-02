/// Listener for applying window insets on a view in a custom way.
/// Docs: <https://developer.android.com/reference/android/view/View.OnApplyWindowInsetsListener>
/// java: android.view.View$OnApplyWindowInsetsListener
pub struct View_OnApplyWindowInsetsListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for View_OnApplyWindowInsetsListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for View_OnApplyWindowInsetsListener with from_jobject(obj) {
  View_OnApplyWindowInsetsListener(obj)
}

pub impl @JniRuntime.JavaObject for View_OnApplyWindowInsetsListener with static_class_name() {
  Some(b"android/view/View$OnApplyWindowInsetsListener")
}

pub impl Eq for View_OnApplyWindowInsetsListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for View_OnApplyWindowInsetsListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for View_OnApplyWindowInsetsListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend View_OnApplyWindowInsetsListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend View_OnApplyWindowInsetsListener with Eq::{equal, not_equal}

pub extend View_OnApplyWindowInsetsListener with Hash::{hash_combine, hash}

pub extend View_OnApplyWindowInsetsListener with Show::{output, to_string}

pub impl @debug.Debug for View_OnApplyWindowInsetsListener with to_repr(self) {
  @debug.Repr::opaque_("View_OnApplyWindowInsetsListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend View_OnApplyWindowInsetsListener with @debug.Debug::{to_repr}

pub(open) trait IsView_OnApplyWindowInsetsListener {
  as_view_on_apply_window_insets_listener(Self) -> View_OnApplyWindowInsetsListener
}

pub impl IsView_OnApplyWindowInsetsListener for View_OnApplyWindowInsetsListener with as_view_on_apply_window_insets_listener(self) {
  self
}

pub extend View_OnApplyWindowInsetsListener with IsView_OnApplyWindowInsetsListener::{as_view_on_apply_window_insets_listener}

pub impl @JavaLang.IsObject for View_OnApplyWindowInsetsListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend View_OnApplyWindowInsetsListener with @JavaLang.IsObject::{as_object}

let m_view_on_apply_window_insets_listener__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/View$OnApplyWindowInsetsListener", b"onApplyWindowInsets", b"(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;", false)
/// When `View#setOnApplyWindowInsetsListener(View.OnApplyWindowInsetsListener) set` on a View, this listener method will be called instead of the view's own `View#onApplyWindowInsets(WindowInsets) onApplyWindowInsets`
/// Docs: <https://developer.android.com/reference/android/view/View.OnApplyWindowInsetsListener#onApplyWindowInsets(android.view.View,%20android.view.WindowInsets)>
pub fn[T0 : IsView, T1 : IsWindowInsets] View_OnApplyWindowInsetsListener::on_apply_window_insets(self : View_OnApplyWindowInsetsListener, v : T0, insets : T1) -> WindowInsets {
  let args = m_view_on_apply_window_insets_listener__on_apply_window_insets.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = insets.as_window_insets().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_apply_window_insets_listener__on_apply_window_insets.invoke_obj(self.0, args)
  m_view_on_apply_window_insets_listener__on_apply_window_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsets::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsets::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] View_OnApplyWindowInsetsListener::cast(obj : T) -> View_OnApplyWindowInsetsListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnApplyWindowInsetsListener.onApplyWindowInsets`.
pub fn View_OnApplyWindowInsetsListener::implement(on_apply_window_insets : (View, WindowInsets) -> WindowInsets raise?) -> View_OnApplyWindowInsetsListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/view/View$OnApplyWindowInsetsListener"], (__sig, __args) => {
    if __sig == "onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;" && __args.length() >= 2 {
      let __a0 : View = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => View::from_jobject(obj)
      }
      let __a1 : WindowInsets = match __args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsets::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsets::from_jobject(obj)
      }
      Some(on_apply_window_insets(__a0, __a1).as_jobject())
    } else {
      None
    }
  })
  View_OnApplyWindowInsetsListener::from_jobject(__proxy)
}

