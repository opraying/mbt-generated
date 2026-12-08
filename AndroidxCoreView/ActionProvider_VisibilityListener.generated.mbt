///|
/// Listens to changes in visibility as reported by `ActionProvider#refreshVisibility()`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider.VisibilityListener>
/// java: androidx.core.view.ActionProvider$VisibilityListener
pub struct ActionProvider_VisibilityListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProvider_VisibilityListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider_VisibilityListener with fn from_jobject(
  obj,
) {
  ActionProvider_VisibilityListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider_VisibilityListener with fn static_class_name() {
  Some(b"androidx/core/view/ActionProvider$VisibilityListener")
}

///|
pub impl Eq for ActionProvider_VisibilityListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProvider_VisibilityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProvider_VisibilityListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProvider_VisibilityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProvider_VisibilityListener with Eq::{equal, not_equal}

///|
pub extend ActionProvider_VisibilityListener with Hash::{hash_combine, hash}

///|
pub extend ActionProvider_VisibilityListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProvider_VisibilityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProvider_VisibilityListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProvider_VisibilityListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProvider_VisibilityListener {
  fn as_action_provider_visibility_listener(Self) -> ActionProvider_VisibilityListener
}

///|
pub impl IsActionProvider_VisibilityListener for ActionProvider_VisibilityListener with fn as_action_provider_visibility_listener(
  self,
) {
  self
}

///|
pub extend ActionProvider_VisibilityListener with IsActionProvider_VisibilityListener::{
  as_action_provider_visibility_listener,
}

///|
pub impl @JavaLang.IsObject for ActionProvider_VisibilityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionProvider_VisibilityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_provider_visibility_listener__on_action_provider_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider$VisibilityListener", b"onActionProviderVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider.VisibilityListener#onActionProviderVisibilityChanged(boolean)>
pub fn ActionProvider_VisibilityListener::on_action_provider_visibility_changed(
  self : ActionProvider_VisibilityListener,
  is_visible : Bool,
) -> Unit {
  m_action_provider_visibility_listener__on_action_provider_visibility_changed.invoke_void_bool(
    self.0,
    is_visible,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionProvider_VisibilityListener::cast(
  obj : T,
) -> ActionProvider_VisibilityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ActionProvider$VisibilityListener.onActionProviderVisibilityChanged`.
pub fn ActionProvider_VisibilityListener::implement(
  on_action_provider_visibility_changed : (Bool) -> Unit raise?,
) -> ActionProvider_VisibilityListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ActionProvider$VisibilityListener"],
    (__sig, __args) => {
      if __sig == "onActionProviderVisibilityChanged(Z)V" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_action_provider_visibility_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ActionProvider_VisibilityListener::from_jobject(__proxy)
}
