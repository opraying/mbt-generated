///|
/// Interface definition for a callback to be invoked when a view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View.OnContextClickListener>
/// java: android.view.View$OnContextClickListener
pub struct View_OnContextClickListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnContextClickListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnContextClickListener with fn from_jobject(
  obj,
) {
  View_OnContextClickListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnContextClickListener with fn static_class_name() {
  Some(b"android/view/View$OnContextClickListener")
}

///|
pub impl Eq for View_OnContextClickListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnContextClickListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnContextClickListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnContextClickListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnContextClickListener with Eq::{equal, not_equal}

///|
pub extend View_OnContextClickListener with Hash::{hash_combine, hash}

///|
pub extend View_OnContextClickListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnContextClickListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnContextClickListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnContextClickListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnContextClickListener {
  fn as_view_on_context_click_listener(Self) -> View_OnContextClickListener
}

///|
pub impl IsView_OnContextClickListener for View_OnContextClickListener with fn as_view_on_context_click_listener(
  self,
) {
  self
}

///|
pub extend View_OnContextClickListener with IsView_OnContextClickListener::{
  as_view_on_context_click_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnContextClickListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnContextClickListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_context_click_listener__on_context_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnContextClickListener", b"onContextClick", b"(Landroid/view/View;)Z",
  false,
)

///|
/// Called when a view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View.OnContextClickListener#onContextClick(android.view.View)>
pub fn[T : IsView] View_OnContextClickListener::on_context_click(
  self : View_OnContextClickListener,
  v : T,
) -> Bool {
  let value = m_view_on_context_click_listener__on_context_click.invoke_bool_obj(
    self.0,
    v.as_view().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnContextClickListener::cast(
  obj : T,
) -> View_OnContextClickListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnContextClickListener.onContextClick`.
pub fn View_OnContextClickListener::implement(
  on_context_click : (View?) -> Bool raise?,
) -> View_OnContextClickListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnContextClickListener"],
    (__sig, __args) => {
      if __sig == "onContextClick(Landroid/view/View;)Z" && __args.length() >= 1 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_context_click(__a0)))
      } else {
        None
      }
    },
  )
  View_OnContextClickListener::from_jobject(__proxy)
}
