///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider.SubUiVisibilityListener>
/// java: androidx.core.view.ActionProvider$SubUiVisibilityListener
pub struct ActionProvider_SubUiVisibilityListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionProvider_SubUiVisibilityListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider_SubUiVisibilityListener with fn from_jobject(
  obj,
) {
  ActionProvider_SubUiVisibilityListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionProvider_SubUiVisibilityListener with fn static_class_name() {
  Some(b"androidx/core/view/ActionProvider$SubUiVisibilityListener")
}

///|
pub impl Eq for ActionProvider_SubUiVisibilityListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActionProvider_SubUiVisibilityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionProvider_SubUiVisibilityListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionProvider_SubUiVisibilityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionProvider_SubUiVisibilityListener with Eq::{equal, not_equal}

///|
pub extend ActionProvider_SubUiVisibilityListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActionProvider_SubUiVisibilityListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionProvider_SubUiVisibilityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionProvider_SubUiVisibilityListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionProvider_SubUiVisibilityListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionProvider_SubUiVisibilityListener {
  fn as_action_provider_sub_ui_visibility_listener(Self) -> ActionProvider_SubUiVisibilityListener
}

///|
pub impl IsActionProvider_SubUiVisibilityListener for ActionProvider_SubUiVisibilityListener with fn as_action_provider_sub_ui_visibility_listener(
  self,
) {
  self
}

///|
pub extend ActionProvider_SubUiVisibilityListener with IsActionProvider_SubUiVisibilityListener::{
  as_action_provider_sub_ui_visibility_listener,
}

///|
pub impl @JavaLang.IsObject for ActionProvider_SubUiVisibilityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionProvider_SubUiVisibilityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_provider_sub_ui_visibility_listener__on_sub_ui_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ActionProvider$SubUiVisibilityListener", b"onSubUiVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ActionProvider.SubUiVisibilityListener#onSubUiVisibilityChanged(boolean)>
pub fn ActionProvider_SubUiVisibilityListener::on_sub_ui_visibility_changed(
  self : ActionProvider_SubUiVisibilityListener,
  is_visible : Bool,
) -> Unit {
  m_action_provider_sub_ui_visibility_listener__on_sub_ui_visibility_changed.invoke_void_bool(
    self.0,
    is_visible,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionProvider_SubUiVisibilityListener::cast(
  obj : T,
) -> ActionProvider_SubUiVisibilityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ActionProvider$SubUiVisibilityListener.onSubUiVisibilityChanged`.
pub fn ActionProvider_SubUiVisibilityListener::implement(
  on_sub_ui_visibility_changed : (Bool) -> Unit raise?,
) -> ActionProvider_SubUiVisibilityListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ActionProvider$SubUiVisibilityListener"],
    (__sig, __args) => {
      if __sig == "onSubUiVisibilityChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_sub_ui_visibility_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ActionProvider_SubUiVisibilityListener::from_jobject(__proxy)
}
