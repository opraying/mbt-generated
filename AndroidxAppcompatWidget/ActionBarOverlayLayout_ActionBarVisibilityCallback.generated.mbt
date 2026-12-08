///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback>
/// java: androidx.appcompat.widget.ActionBarOverlayLayout$ActionBarVisibilityCallback
pub struct ActionBarOverlayLayout_ActionBarVisibilityCallback(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn from_jobject(
  obj,
) {
  ActionBarOverlayLayout_ActionBarVisibilityCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn static_class_name() {
  Some(
    b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  )
}

///|
pub impl Eq for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBarOverlayLayout_ActionBarVisibilityCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsActionBarOverlayLayout_ActionBarVisibilityCallback {
  fn as_action_bar_overlay_layout_action_bar_visibility_callback(Self) -> ActionBarOverlayLayout_ActionBarVisibilityCallback
}

///|
pub impl IsActionBarOverlayLayout_ActionBarVisibilityCallback for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn as_action_bar_overlay_layout_action_bar_visibility_callback(
  self,
) {
  self
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with IsActionBarOverlayLayout_ActionBarVisibilityCallback::{
  as_action_bar_overlay_layout_action_bar_visibility_callback,
}

///|
pub impl @JavaLang.IsObject for ActionBarOverlayLayout_ActionBarVisibilityCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBarOverlayLayout_ActionBarVisibilityCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__enable_content_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"enableContentAnimations", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#enableContentAnimations(boolean)>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::enable_content_animations(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
  enable : Bool,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__enable_content_animations.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__hide_for_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"hideForSystem", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#hideForSystem()>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::hide_for_system(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__hide_for_system.invoke_void_0(
    self.0,
  )
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__on_content_scroll_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"onContentScrollStarted", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#onContentScrollStarted()>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::on_content_scroll_started(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__on_content_scroll_started.invoke_void_0(
    self.0,
  )
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__on_content_scroll_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"onContentScrollStopped", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#onContentScrollStopped()>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::on_content_scroll_stopped(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__on_content_scroll_stopped.invoke_void_0(
    self.0,
  )
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__on_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"onWindowVisibilityChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#onWindowVisibilityChanged(int)>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::on_window_visibility_changed(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
  visibility : Int32,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__on_window_visibility_changed.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
let m_action_bar_overlay_layout_action_bar_visibility_callback__show_for_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
  b"showForSystem", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.ActionBarVisibilityCallback#showForSystem()>
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::show_for_system(
  self : ActionBarOverlayLayout_ActionBarVisibilityCallback,
) -> Unit {
  m_action_bar_overlay_layout_action_bar_visibility_callback__show_for_system.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBarOverlayLayout_ActionBarVisibilityCallback::cast(
  obj : T,
) -> ActionBarOverlayLayout_ActionBarVisibilityCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.ActionBarOverlayLayout$ActionBarVisibilityCallback`.
pub fn ActionBarOverlayLayout_ActionBarVisibilityCallback::implement(
  on_window_visibility_changed? : (Int32) -> Unit raise?,
  show_for_system? : () -> Unit raise?,
  hide_for_system? : () -> Unit raise?,
  enable_content_animations? : (Bool) -> Unit raise?,
  on_content_scroll_started? : () -> Unit raise?,
  on_content_scroll_stopped? : () -> Unit raise?,
) -> ActionBarOverlayLayout_ActionBarVisibilityCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/appcompat/widget/ActionBarOverlayLayout$ActionBarVisibilityCallback",
    ],
    (__sig, __args) => {
      if __sig == "onWindowVisibilityChanged(I)V" && __args.length() >= 1 {
        match on_window_visibility_changed {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "showForSystem()V" {
        match show_for_system {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "hideForSystem()V" {
        match hide_for_system {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "enableContentAnimations(Z)V" && __args.length() >= 1 {
        match enable_content_animations {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onContentScrollStarted()V" {
        match on_content_scroll_started {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onContentScrollStopped()V" {
        match on_content_scroll_stopped {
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
  ActionBarOverlayLayout_ActionBarVisibilityCallback::from_jobject(__proxy)
}
