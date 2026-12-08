///|
/// When a `View` implements this interface it will receive callbacks when expanded or collapsed as an action view alongside the optional, app-specified callbacks to `OnActionExpandListener`.
/// Docs: <https://developer.android.com/reference/android/view/CollapsibleActionView>
/// java: android.view.CollapsibleActionView
pub struct CollapsibleActionView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollapsibleActionView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsibleActionView with fn from_jobject(
  obj,
) {
  CollapsibleActionView(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsibleActionView with fn static_class_name() {
  Some(b"android/view/CollapsibleActionView")
}

///|
pub impl Eq for CollapsibleActionView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsibleActionView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsibleActionView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsibleActionView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsibleActionView with Eq::{equal, not_equal}

///|
pub extend CollapsibleActionView with Hash::{hash_combine, hash}

///|
pub extend CollapsibleActionView with Show::{output, to_string}

///|
pub impl @debug.Debug for CollapsibleActionView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CollapsibleActionView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsibleActionView with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollapsibleActionView {
  fn as_collapsible_action_view(Self) -> CollapsibleActionView
}

///|
pub impl IsCollapsibleActionView for CollapsibleActionView with fn as_collapsible_action_view(
  self,
) {
  self
}

///|
pub extend CollapsibleActionView with IsCollapsibleActionView::{
  as_collapsible_action_view,
}

///|
pub impl @JavaLang.IsObject for CollapsibleActionView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsibleActionView with @JavaLang.IsObject::{as_object}

///|
let m_collapsible_action_view__on_action_view_collapsed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/CollapsibleActionView", b"onActionViewCollapsed", b"()V", false,
)

///|
/// Called when this view is collapsed as an action view.
/// Docs: <https://developer.android.com/reference/android/view/CollapsibleActionView#onActionViewCollapsed()>
pub fn CollapsibleActionView::on_action_view_collapsed(
  self : CollapsibleActionView,
) -> Unit {
  m_collapsible_action_view__on_action_view_collapsed.invoke_void_0(self.0)
}

///|
let m_collapsible_action_view__on_action_view_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/CollapsibleActionView", b"onActionViewExpanded", b"()V", false,
)

///|
/// Called when this view is expanded as an action view.
/// Docs: <https://developer.android.com/reference/android/view/CollapsibleActionView#onActionViewExpanded()>
pub fn CollapsibleActionView::on_action_view_expanded(
  self : CollapsibleActionView,
) -> Unit {
  m_collapsible_action_view__on_action_view_expanded.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsibleActionView::cast(
  obj : T,
) -> CollapsibleActionView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.CollapsibleActionView`.
pub fn CollapsibleActionView::implement(
  on_action_view_expanded? : () -> Unit raise?,
  on_action_view_collapsed? : () -> Unit raise?,
) -> CollapsibleActionView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/CollapsibleActionView"],
    (__sig, _args) => {
      if __sig == "onActionViewExpanded()V" {
        match on_action_view_expanded {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onActionViewCollapsed()V" {
        match on_action_view_collapsed {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  CollapsibleActionView::from_jobject(__proxy)
}
