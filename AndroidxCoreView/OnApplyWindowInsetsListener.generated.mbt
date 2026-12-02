/// Listener for applying window insets on a view in a custom way.
/// Docs: <https://developer.android.com/reference/androidx/core/view/OnApplyWindowInsetsListener>
/// java: androidx.core.view.OnApplyWindowInsetsListener
pub struct OnApplyWindowInsetsListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for OnApplyWindowInsetsListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for OnApplyWindowInsetsListener with from_jobject(obj) {
  OnApplyWindowInsetsListener(obj)
}

pub impl @JniRuntime.JavaObject for OnApplyWindowInsetsListener with static_class_name() {
  Some(b"androidx/core/view/OnApplyWindowInsetsListener")
}

pub impl Eq for OnApplyWindowInsetsListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for OnApplyWindowInsetsListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for OnApplyWindowInsetsListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend OnApplyWindowInsetsListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend OnApplyWindowInsetsListener with Eq::{equal, not_equal}

pub extend OnApplyWindowInsetsListener with Hash::{hash_combine, hash}

pub extend OnApplyWindowInsetsListener with Show::{output, to_string}

pub impl @debug.Debug for OnApplyWindowInsetsListener with to_repr(self) {
  @debug.Repr::opaque_("OnApplyWindowInsetsListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend OnApplyWindowInsetsListener with @debug.Debug::{to_repr}

pub(open) trait IsOnApplyWindowInsetsListener {
  as_on_apply_window_insets_listener(Self) -> OnApplyWindowInsetsListener
}

pub impl IsOnApplyWindowInsetsListener for OnApplyWindowInsetsListener with as_on_apply_window_insets_listener(self) {
  self
}

pub extend OnApplyWindowInsetsListener with IsOnApplyWindowInsetsListener::{as_on_apply_window_insets_listener}

pub impl @JavaLang.IsObject for OnApplyWindowInsetsListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend OnApplyWindowInsetsListener with @JavaLang.IsObject::{as_object}

let m_on_apply_window_insets_listener__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/OnApplyWindowInsetsListener", b"onApplyWindowInsets", b"(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;", false)
/// When `ViewCompat#setOnApplyWindowInsetsListener(View, OnApplyWindowInsetsListener) set` on a View, this listener method will be called instead of the view's own `onApplyWindowInsets`
/// Docs: <https://developer.android.com/reference/androidx/core/view/OnApplyWindowInsetsListener#onApplyWindowInsets(android.view.View,%20androidx.core.view.WindowInsetsCompat)>
pub fn[T0 : @AndroidView.IsView, T1 : IsWindowInsetsCompat] OnApplyWindowInsetsListener::on_apply_window_insets(self : OnApplyWindowInsetsListener, v : T0, insets : T1) -> WindowInsetsCompat {
  let args = m_on_apply_window_insets_listener__on_apply_window_insets.borrow_args(2)
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = insets.as_window_insets_compat().as_jobject()
  args.set_obj(1, held1)
  let value = m_on_apply_window_insets_listener__on_apply_window_insets.invoke_obj(self.0, args)
  m_on_apply_window_insets_listener__on_apply_window_insets.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsCompat::from_jobject(obj)
  }
}

pub fn[T : @JniRuntime.JavaObject] OnApplyWindowInsetsListener::cast(obj : T) -> OnApplyWindowInsetsListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.OnApplyWindowInsetsListener.onApplyWindowInsets`.
pub fn OnApplyWindowInsetsListener::implement(on_apply_window_insets : (@AndroidView.View, WindowInsetsCompat) -> WindowInsetsCompat raise?) -> OnApplyWindowInsetsListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"androidx/core/view/OnApplyWindowInsetsListener"], (__sig, __args) => {
    if __sig == "onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;" && __args.length() >= 2 {
      let __a0 : @AndroidView.View = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          @AndroidView.View::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => @AndroidView.View::from_jobject(obj)
      }
      let __a1 : WindowInsetsCompat = match __args[1] {
        None => {
          @JniRuntime.abort_null()
          WindowInsetsCompat::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => WindowInsetsCompat::from_jobject(obj)
      }
      Some(on_apply_window_insets(__a0, __a1).as_jobject())
    } else {
      None
    }
  })
  OnApplyWindowInsetsListener::from_jobject(__proxy)
}

