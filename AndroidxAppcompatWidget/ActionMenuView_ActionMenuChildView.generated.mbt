///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.ActionMenuChildView>
/// java: androidx.appcompat.widget.ActionMenuView$ActionMenuChildView
pub struct ActionMenuView_ActionMenuChildView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_ActionMenuChildView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_ActionMenuChildView with fn from_jobject(
  obj,
) {
  ActionMenuView_ActionMenuChildView(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_ActionMenuChildView with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActionMenuView$ActionMenuChildView")
}

///|
pub impl Eq for ActionMenuView_ActionMenuChildView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMenuView_ActionMenuChildView with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMenuView_ActionMenuChildView with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMenuView_ActionMenuChildView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMenuView_ActionMenuChildView with Eq::{equal, not_equal}

///|
pub extend ActionMenuView_ActionMenuChildView with Hash::{hash_combine, hash}

///|
pub extend ActionMenuView_ActionMenuChildView with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMenuView_ActionMenuChildView with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionMenuView_ActionMenuChildView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionMenuView_ActionMenuChildView with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMenuView_ActionMenuChildView {
  fn as_action_menu_view_action_menu_child_view(Self) -> ActionMenuView_ActionMenuChildView
}

///|
pub impl IsActionMenuView_ActionMenuChildView for ActionMenuView_ActionMenuChildView with fn as_action_menu_view_action_menu_child_view(
  self,
) {
  self
}

///|
pub extend ActionMenuView_ActionMenuChildView with IsActionMenuView_ActionMenuChildView::{
  as_action_menu_view_action_menu_child_view,
}

///|
pub impl @JavaLang.IsObject for ActionMenuView_ActionMenuChildView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionMenuView_ActionMenuChildView with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_menu_view_action_menu_child_view__needs_divider_after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$ActionMenuChildView", b"needsDividerAfter",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.ActionMenuChildView#needsDividerAfter()>
pub fn ActionMenuView_ActionMenuChildView::needs_divider_after(
  self : ActionMenuView_ActionMenuChildView,
) -> Bool {
  let value = m_action_menu_view_action_menu_child_view__needs_divider_after.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_action_menu_view_action_menu_child_view__needs_divider_before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$ActionMenuChildView", b"needsDividerBefore",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.ActionMenuChildView#needsDividerBefore()>
pub fn ActionMenuView_ActionMenuChildView::needs_divider_before(
  self : ActionMenuView_ActionMenuChildView,
) -> Bool {
  let value = m_action_menu_view_action_menu_child_view__needs_divider_before.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionMenuView_ActionMenuChildView::cast(
  obj : T,
) -> ActionMenuView_ActionMenuChildView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ActionMenuView$ActionMenuChildView`.
pub fn ActionMenuView_ActionMenuChildView::implement(
  needs_divider_before? : () -> Bool raise?,
  needs_divider_after? : () -> Bool raise?,
) -> ActionMenuView_ActionMenuChildView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/ActionMenuView$ActionMenuChildView"],
    (__sig, _args) => {
      if __sig == "needsDividerBefore()Z" {
        match needs_divider_before {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "needsDividerAfter()Z" {
        match needs_divider_after {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  ActionMenuView_ActionMenuChildView::from_jobject(__proxy)
}
