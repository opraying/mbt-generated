///|
/// Extension of `ActionMode.Callback` to provide content rect information.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback2>
/// java: android.view.ActionMode$Callback2
pub struct ActionMode_Callback2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback2 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback2 with fn from_jobject(
  obj,
) {
  ActionMode_Callback2(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback2 with fn static_class_name() {
  Some(b"android/view/ActionMode$Callback2")
}

///|
pub impl Eq for ActionMode_Callback2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMode_Callback2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMode_Callback2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMode_Callback2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMode_Callback2 with Eq::{equal, not_equal}

///|
pub extend ActionMode_Callback2 with Hash::{hash_combine, hash}

///|
pub extend ActionMode_Callback2 with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMode_Callback2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionMode_Callback2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionMode_Callback2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMode_Callback2 {
  fn as_action_mode_callback2(Self) -> ActionMode_Callback2
}

///|
pub impl IsActionMode_Callback2 for ActionMode_Callback2 with fn as_action_mode_callback2(
  self,
) {
  self
}

///|
pub extend ActionMode_Callback2 with IsActionMode_Callback2::{
  as_action_mode_callback2,
}

///|
pub impl IsActionMode_Callback for ActionMode_Callback2 with fn as_action_mode_callback(
  self,
) {
  ActionMode_Callback::from_jobject(self.0)
}

///|
pub extend ActionMode_Callback2 with IsActionMode_Callback::{
  as_action_mode_callback,
}

///|
pub impl @JavaLang.IsObject for ActionMode_Callback2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionMode_Callback2 with @JavaLang.IsObject::{as_object}

///|
let m_action_mode_callback2__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback2", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback2#Callback2()>
pub fn ActionMode_Callback2::new() -> ActionMode_Callback2 {
  let made = m_action_mode_callback2__new.invoke_new_0()
  match made {
    Some(obj) => ActionMode_Callback2::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMode_Callback2::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_mode_callback2__on_get_content_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback2", b"onGetContentRect", b"(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V",
  false,
)

///|
/// Called when an ActionMode needs to be positioned on screen, potentially occluding view content.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback2#onGetContentRect(android.view.ActionMode,%20android.view.View,%20android.graphics.Rect)>
pub fn[T0 : IsActionMode, T1 : IsView, T2 : @AndroidGraphics.IsRect] ActionMode_Callback2::on_get_content_rect(
  self : ActionMode_Callback2,
  mode : T0,
  view : T1,
  out_rect : T2,
) -> Unit {
  let args = m_action_mode_callback2__on_get_content_rect.borrow_args(3)
  let held0 = mode.as_action_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = out_rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  m_action_mode_callback2__on_get_content_rect.invoke_void(self.0, args)
  m_action_mode_callback2__on_get_content_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionMode_Callback2::cast(
  obj : T,
) -> ActionMode_Callback2? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when action mode is first created.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onCreateActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : IsActionMode, T1 : IsMenu] ActionMode_Callback2::on_create_action_mode(
  self : ActionMode_Callback2,
  mode : T0,
  menu : T1,
) -> Bool {
  self.as_action_mode_callback().on_create_action_mode(mode, menu)
}

///|
/// Called to refresh an action mode's action menu whenever it is invalidated.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onPrepareActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : IsActionMode, T1 : IsMenu] ActionMode_Callback2::on_prepare_action_mode(
  self : ActionMode_Callback2,
  mode : T0,
  menu : T1,
) -> Bool {
  self.as_action_mode_callback().on_prepare_action_mode(mode, menu)
}

///|
/// Called to report a user click on an action button.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onActionItemClicked(android.view.ActionMode,%20android.view.MenuItem)>
pub fn[T0 : IsActionMode, T1 : IsMenuItem] ActionMode_Callback2::on_action_item_clicked(
  self : ActionMode_Callback2,
  mode : T0,
  item : T1,
) -> Bool {
  self.as_action_mode_callback().on_action_item_clicked(mode, item)
}

///|
/// Called when an action mode is about to be exited and destroyed.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onDestroyActionMode(android.view.ActionMode)>
pub fn[T : IsActionMode] ActionMode_Callback2::on_destroy_action_mode(
  self : ActionMode_Callback2,
  mode : T,
) -> Unit {
  self.as_action_mode_callback().on_destroy_action_mode(mode)
}
