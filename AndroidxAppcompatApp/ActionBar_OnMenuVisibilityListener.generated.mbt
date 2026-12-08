///|
/// Listener for receiving events when action bar menus are shown or hidden.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.OnMenuVisibilityListener>
/// java: androidx.appcompat.app.ActionBar$OnMenuVisibilityListener
pub struct ActionBar_OnMenuVisibilityListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar_OnMenuVisibilityListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_OnMenuVisibilityListener with fn from_jobject(
  obj,
) {
  ActionBar_OnMenuVisibilityListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_OnMenuVisibilityListener with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$OnMenuVisibilityListener")
}

///|
pub impl Eq for ActionBar_OnMenuVisibilityListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar_OnMenuVisibilityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar_OnMenuVisibilityListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar_OnMenuVisibilityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar_OnMenuVisibilityListener with Eq::{equal, not_equal}

///|
pub extend ActionBar_OnMenuVisibilityListener with Hash::{hash_combine, hash}

///|
pub extend ActionBar_OnMenuVisibilityListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar_OnMenuVisibilityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBar_OnMenuVisibilityListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBar_OnMenuVisibilityListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar_OnMenuVisibilityListener {
  fn as_action_bar_on_menu_visibility_listener(Self) -> ActionBar_OnMenuVisibilityListener
}

///|
pub impl IsActionBar_OnMenuVisibilityListener for ActionBar_OnMenuVisibilityListener with fn as_action_bar_on_menu_visibility_listener(
  self,
) {
  self
}

///|
pub extend ActionBar_OnMenuVisibilityListener with IsActionBar_OnMenuVisibilityListener::{
  as_action_bar_on_menu_visibility_listener,
}

///|
pub impl @JavaLang.IsObject for ActionBar_OnMenuVisibilityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar_OnMenuVisibilityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_bar_on_menu_visibility_listener__on_menu_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$OnMenuVisibilityListener", b"onMenuVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Called when an action bar menu is shown or hidden.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.OnMenuVisibilityListener#onMenuVisibilityChanged(boolean)>
pub fn ActionBar_OnMenuVisibilityListener::on_menu_visibility_changed(
  self : ActionBar_OnMenuVisibilityListener,
  is_visible : Bool,
) -> Unit {
  m_action_bar_on_menu_visibility_listener__on_menu_visibility_changed.invoke_void_bool(
    self.0,
    is_visible,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar_OnMenuVisibilityListener::cast(
  obj : T,
) -> ActionBar_OnMenuVisibilityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBar$OnMenuVisibilityListener.onMenuVisibilityChanged`.
pub fn ActionBar_OnMenuVisibilityListener::implement(
  on_menu_visibility_changed : (Bool) -> Unit raise?,
) -> ActionBar_OnMenuVisibilityListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBar$OnMenuVisibilityListener"],
    (__sig, __args) => {
      if __sig == "onMenuVisibilityChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_menu_visibility_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ActionBar_OnMenuVisibilityListener::from_jobject(__proxy)
}
