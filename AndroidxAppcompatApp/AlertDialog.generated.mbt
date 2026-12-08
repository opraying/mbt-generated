///|
/// A subclass of Dialog that can display one, two or three buttons.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog>
/// java: androidx.appcompat.app.AlertDialog
pub struct AlertDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlertDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlertDialog with fn from_jobject(obj) {
  AlertDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlertDialog with fn static_class_name() {
  Some(b"androidx/appcompat/app/AlertDialog")
}

///|
pub impl Eq for AlertDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlertDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlertDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlertDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlertDialog with Eq::{equal, not_equal}

///|
pub extend AlertDialog with Hash::{hash_combine, hash}

///|
pub extend AlertDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for AlertDialog with fn to_repr(self) {
  @debug.Repr::opaque_("AlertDialog", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AlertDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlertDialog {
  fn as_alert_dialog(Self) -> AlertDialog
}

///|
pub impl IsAlertDialog for AlertDialog with fn as_alert_dialog(self) {
  self
}

///|
pub extend AlertDialog with IsAlertDialog::{as_alert_dialog}

///|
pub impl @AndroidApp.IsDialog for AlertDialog with fn as_dialog(self) {
  @AndroidApp.Dialog::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidApp.IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for AlertDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for AlertDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for AlertDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for AlertDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidView.IsWindow_Callback::{as_window_callback}

///|
pub impl @AndroidxActivity.IsComponentDialog for AlertDialog with fn as_component_dialog(
  self,
) {
  @AndroidxActivity.ComponentDialog::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidxActivity.IsComponentDialog::{
  as_component_dialog,
}

///|
pub impl @AndroidxActivity.IsOnBackPressedDispatcherOwner for AlertDialog with fn as_on_back_pressed_dispatcher_owner(
  self,
) {
  @AndroidxActivity.OnBackPressedDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidxActivity.IsOnBackPressedDispatcherOwner::{
  as_on_back_pressed_dispatcher_owner,
}

///|
pub impl IsAppCompatCallback for AlertDialog with fn as_app_compat_callback(
  self,
) {
  AppCompatCallback::from_jobject(self.0)
}

///|
pub extend AlertDialog with IsAppCompatCallback::{as_app_compat_callback}

///|
pub impl IsAppCompatDialog for AlertDialog with fn as_app_compat_dialog(self) {
  AppCompatDialog::from_jobject(self.0)
}

///|
pub extend AlertDialog with IsAppCompatDialog::{as_app_compat_dialog}

///|
pub impl @AndroidxLifecycle.IsLifecycleOwner for AlertDialog with fn as_lifecycle_owner(
  self,
) {
  @AndroidxLifecycle.LifecycleOwner::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidxLifecycle.IsLifecycleOwner::{
  as_lifecycle_owner,
}

///|
pub impl @AndroidxNavigationevent.IsNavigationEventDispatcherOwner for AlertDialog with fn as_navigation_event_dispatcher_owner(
  self,
) {
  @AndroidxNavigationevent.NavigationEventDispatcherOwner::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidxNavigationevent.IsNavigationEventDispatcherOwner::{
  as_navigation_event_dispatcher_owner,
}

///|
pub impl @AndroidxSavedstate.IsSavedStateRegistryOwner for AlertDialog with fn as_saved_state_registry_owner(
  self,
) {
  @AndroidxSavedstate.SavedStateRegistryOwner::from_jobject(self.0)
}

///|
pub extend AlertDialog with @AndroidxSavedstate.IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}

///|
pub impl @JavaLang.IsObject for AlertDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlertDialog with @JavaLang.IsObject::{as_object}

///|
let m_alert_dialog__get_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"getButton", b"(I)Landroid/widget/Button;",
  false,
)

///|
/// Gets one of the buttons used in the dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#getButton(int)>
pub fn AlertDialog::get_button(
  self : AlertDialog,
  which_button : Int32,
) -> @AndroidWidget.Button? {
  let value = m_alert_dialog__get_button.invoke_obj_i32(self.0, which_button)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.Button::from_jobject(obj))
  }
}

///|
let m_alert_dialog__list_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"getListView", b"()Landroid/widget/ListView;",
  false,
)

///|
/// Gets the list view used in the dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#getListView()>
pub fn AlertDialog::list_view(self : AlertDialog) -> @AndroidWidget.ListView? {
  let value = m_alert_dialog__list_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidWidget.ListView::from_jobject(obj))
  }
}

///|
let m_alert_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#AlertDialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AlertDialog::new(
  context : T,
) -> AlertDialog {
  let made = m_alert_dialog__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => AlertDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alert_dialog__new_bool_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"<init>", b"(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#AlertDialog(android.content.Context,%20boolean,%20android.content.DialogInterface.OnCancelListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidContent.IsDialogInterface_OnCancelListener,
] AlertDialog::new_bool_on_cancel_listener(
  context : T0,
  cancelable : Bool,
  cancel_listener : T2,
) -> AlertDialog {
  let args = m_alert_dialog__new_bool_on_cancel_listener.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, cancelable)
  let held2 = cancel_listener
    .as_dialog_interface_on_cancel_listener()
    .as_jobject()
  args.set_obj(2, held2)
  let made = m_alert_dialog__new_bool_on_cancel_listener.invoke_new(args)
  m_alert_dialog__new_bool_on_cancel_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => AlertDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alert_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Construct an AlertDialog that uses an explicit theme.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#AlertDialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AlertDialog::new_int(
  context : T,
  theme_res_id : Int32,
) -> AlertDialog {
  let args = m_alert_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let made = m_alert_dialog__new_int.invoke_new(args)
  m_alert_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AlertDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_alert_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"onCreate", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AlertDialog::on_create(
  self : AlertDialog,
  saved_instance_state : T,
) -> Unit {
  m_alert_dialog__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_alert_dialog__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::on_key_down(
  self : AlertDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_alert_dialog__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog__on_key_down.invoke_bool(self.0, args)
  m_alert_dialog__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_alert_dialog__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::on_key_up(
  self : AlertDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_alert_dialog__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog__on_key_up.invoke_bool(self.0, args)
  m_alert_dialog__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_alert_dialog__set_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setButton", b"(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V",
  false,
)

///|
/// Sets a listener to be invoked when the positive button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setButton(int,%20java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidContent.IsDialogInterface_OnClickListener,
] AlertDialog::set_button(
  self : AlertDialog,
  which_button : Int32,
  text : T1,
  listener : T2,
) -> Unit {
  let args = m_alert_dialog__set_button.borrow_args(3)
  args.set_i32(0, which_button)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(2, held2)
  m_alert_dialog__set_button.invoke_void(self.0, args)
  m_alert_dialog__set_button.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_alert_dialog__set_button_drawable_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setButton", b"(ILjava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Landroid/content/DialogInterface$OnClickListener;)V",
  false,
)

///|
/// Sets an icon to be displayed along with the button text and a listener to be invoked when the positive button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setButton(int,%20java.lang.CharSequence,%20android.graphics.drawable.Drawable,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidContent.IsDialogInterface_OnClickListener,
] AlertDialog::set_button_drawable_on_click_listener(
  self : AlertDialog,
  which_button : Int32,
  text : T1,
  icon : T2,
  listener : T3,
) -> Unit {
  let args = m_alert_dialog__set_button_drawable_on_click_listener.borrow_args(
    4,
  )
  args.set_i32(0, which_button)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = icon.as_drawable().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(3, held3)
  m_alert_dialog__set_button_drawable_on_click_listener.invoke_void(
    self.0,
    args,
  )
  m_alert_dialog__set_button_drawable_on_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_alert_dialog__set_button_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setButton", b"(ILjava/lang/CharSequence;Landroid/os/Message;)V",
  false,
)

///|
/// Sets a message to be sent when a button is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setButton(int,%20java.lang.CharSequence,%20android.os.Message)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidOs.IsMessage] AlertDialog::set_button_message(
  self : AlertDialog,
  which_button : Int32,
  text : T1,
  msg : T2,
) -> Unit {
  let args = m_alert_dialog__set_button_message.borrow_args(3)
  args.set_i32(0, which_button)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = msg.as_message().as_jobject()
  args.set_obj(2, held2)
  m_alert_dialog__set_button_message.invoke_void(self.0, args)
  m_alert_dialog__set_button_message.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_alert_dialog__set_custom_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setCustomTitle", b"(Landroid/view/View;)V",
  false,
)

///|
/// This method has no effect if called after `#show()`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setCustomTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::set_custom_title(
  self : AlertDialog,
  custom_title_view : T,
) -> Unit {
  m_alert_dialog__set_custom_title.invoke_void_obj(
    self.0,
    custom_title_view.as_view().as_jobject(),
  )
}

///|
let m_alert_dialog__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the `Drawable` to be used in the title.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog::set_icon(
  self : AlertDialog,
  icon : T,
) -> Unit {
  m_alert_dialog__set_icon.invoke_void_obj(
    self.0,
    icon.as_drawable().as_jobject(),
  )
}

///|
let m_alert_dialog__set_icon_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setIconAttribute", b"(I)V", false,
)

///|
/// Sets an icon as supplied by a theme attribute.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setIconAttribute(int)>
pub fn AlertDialog::set_icon_attribute(
  self : AlertDialog,
  attr_id : Int32,
) -> Unit {
  m_alert_dialog__set_icon_attribute.invoke_void_i32(self.0, attr_id)
}

///|
let m_alert_dialog__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setIcon", b"(I)V", false,
)

///|
/// Set resId to 0 if you don't want an icon.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setIcon(int)>
pub fn AlertDialog::set_icon_int(self : AlertDialog, res_id : Int32) -> Unit {
  m_alert_dialog__set_icon_int.invoke_void_i32(self.0, res_id)
}

///|
let m_alert_dialog__set_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setMessage", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the message to display.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertDialog::set_message(
  self : AlertDialog,
  message : T,
) -> Unit {
  m_alert_dialog__set_message.invoke_void_obj(
    self.0,
    message.to_char_sequence(),
  )
}

///|
let m_alert_dialog__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setTitle", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertDialog::set_title(
  self : AlertDialog,
  title : T,
) -> Unit {
  m_alert_dialog__set_title.invoke_void_obj(self.0, title.to_char_sequence())
}

///|
let m_alert_dialog__set_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setView", b"(Landroid/view/View;)V", false,
)

///|
/// Set the view to display in the dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::set_view(
  self : AlertDialog,
  view : T,
) -> Unit {
  m_alert_dialog__set_view.invoke_void_obj(self.0, view.as_view().as_jobject())
}

///|
let m_alert_dialog__set_view_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AlertDialog", b"setView", b"(Landroid/view/View;IIII)V",
  false,
)

///|
/// Set the view to display in the dialog, specifying the spacing to appear around that view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog#setView(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] AlertDialog::set_view_int_int_int_int(
  self : AlertDialog,
  view : T,
  view_spacing_left : Int32,
  view_spacing_top : Int32,
  view_spacing_right : Int32,
  view_spacing_bottom : Int32,
) -> Unit {
  let args = m_alert_dialog__set_view_int_int_int_int.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_spacing_left)
  args.set_i32(2, view_spacing_top)
  args.set_i32(3, view_spacing_right)
  args.set_i32(4, view_spacing_bottom)
  m_alert_dialog__set_view_int_int_int_int.invoke_void(self.0, args)
  m_alert_dialog__set_view_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AlertDialog::cast(obj : T) -> AlertDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Support library version of `android.app.Dialog#getActionBar`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#getSupportActionBar()>
pub fn AlertDialog::support_action_bar(self : AlertDialog) -> ActionBar? {
  self.as_app_compat_dialog().support_action_bar()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(int)>
pub fn AlertDialog::set_content_view_int(
  self : AlertDialog,
  layout_res_id : Int32,
) -> Unit {
  self.as_app_compat_dialog().set_content_view_int(layout_res_id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::set_content_view(
  self : AlertDialog,
  view : T,
) -> Unit {
  self.as_app_compat_dialog().set_content_view(view)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AlertDialog::set_content_view_layout_params(
  self : AlertDialog,
  view : T0,
  params : T1,
) -> Unit {
  self.as_app_compat_dialog().set_content_view_layout_params(view, params)
}

///|
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#findViewById(int)>
pub fn AlertDialog::find_view_by_id(
  self : AlertDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_app_compat_dialog().find_view_by_id(id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#setTitle(int)>
pub fn AlertDialog::set_title_int(self : AlertDialog, title_id : Int32) -> Unit {
  self.as_app_compat_dialog().set_title_int(title_id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] AlertDialog::add_content_view(
  self : AlertDialog,
  view : T0,
  params : T1,
) -> Unit {
  self.as_app_compat_dialog().add_content_view(view, params)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onStop()>
pub fn AlertDialog::on_stop(self : AlertDialog) -> Unit {
  self.as_app_compat_dialog().on_stop()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#dismiss()>
pub fn AlertDialog::dismiss(self : AlertDialog) -> Unit {
  self.as_app_compat_dialog().dismiss()
}

///|
/// Enable extended support library window features.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#supportRequestWindowFeature(int)>
pub fn AlertDialog::support_request_window_feature(
  self : AlertDialog,
  feature_id : Int32,
) -> Bool {
  self.as_app_compat_dialog().support_request_window_feature(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#invalidateOptionsMenu()>
pub fn AlertDialog::invalidate_options_menu(self : AlertDialog) -> Unit {
  self.as_app_compat_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#getDelegate()>
pub fn AlertDialog::delegate(self : AlertDialog) -> AppCompatDelegate {
  self.as_app_compat_dialog().delegate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onSupportActionModeStarted(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AlertDialog::on_support_action_mode_started(
  self : AlertDialog,
  mode : T,
) -> Unit {
  self.as_app_compat_dialog().on_support_action_mode_started(mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onSupportActionModeFinished(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AlertDialog::on_support_action_mode_finished(
  self : AlertDialog,
  mode : T,
) -> Unit {
  self.as_app_compat_dialog().on_support_action_mode_finished(mode)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#onWindowStartingSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AlertDialog::on_window_starting_support_action_mode(
  self : AlertDialog,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  self.as_app_compat_dialog().on_window_starting_support_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::dispatch_key_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_app_compat_dialog().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getSavedStateRegistry()>
pub fn AlertDialog::saved_state_registry(
  self : AlertDialog,
) -> @AndroidxSavedstate.SavedStateRegistry {
  self.as_component_dialog().saved_state_registry()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getLifecycle()>
pub fn AlertDialog::lifecycle(
  self : AlertDialog,
) -> @AndroidxLifecycle.Lifecycle {
  self.as_component_dialog().lifecycle()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onSaveInstanceState()>
pub fn AlertDialog::on_save_instance_state(
  self : AlertDialog,
) -> @AndroidOs.Bundle {
  self.as_component_dialog().on_save_instance_state()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onStart()>
pub fn AlertDialog::on_start(self : AlertDialog) -> Unit {
  self.as_component_dialog().on_start()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getOnBackPressedDispatcher()>
pub fn AlertDialog::on_back_pressed_dispatcher(
  self : AlertDialog,
) -> @AndroidxActivity.OnBackPressedDispatcher {
  self.as_component_dialog().on_back_pressed_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#getNavigationEventDispatcher()>
pub fn AlertDialog::navigation_event_dispatcher(
  self : AlertDialog,
) -> @AndroidxNavigationevent.NavigationEventDispatcher {
  self.as_component_dialog().navigation_event_dispatcher()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#onBackPressed()>
pub fn AlertDialog::on_back_pressed(self : AlertDialog) -> Unit {
  self.as_component_dialog().on_back_pressed()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentDialog#initializeViewTreeOwners()>
pub fn AlertDialog::initialize_view_tree_owners(self : AlertDialog) -> Unit {
  self.as_component_dialog().initialize_view_tree_owners()
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn AlertDialog::context(self : AlertDialog) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn AlertDialog::action_bar(self : AlertDialog) -> @AndroidApp.ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] AlertDialog::set_owner_activity(
  self : AlertDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn AlertDialog::owner_activity(self : AlertDialog) -> @AndroidApp.Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn AlertDialog::is_showing(self : AlertDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn AlertDialog::create(self : AlertDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn AlertDialog::show(self : AlertDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn AlertDialog::hide(self : AlertDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] AlertDialog::on_restore_instance_state(
  self : AlertDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn AlertDialog::window(self : AlertDialog) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn AlertDialog::current_focus(self : AlertDialog) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn AlertDialog::require_view_by_id(
  self : AlertDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::on_key_long_press(
  self : AlertDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::on_key_multiple(
  self : AlertDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::on_key_shortcut(
  self : AlertDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::on_touch_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::on_trackball_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::on_generic_motion_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] AlertDialog::on_window_attributes_changed(
  self : AlertDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn AlertDialog::on_content_changed(self : AlertDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn AlertDialog::on_window_focus_changed(
  self : AlertDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn AlertDialog::on_attached_to_window(self : AlertDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn AlertDialog::on_detached_from_window(self : AlertDialog) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] AlertDialog::dispatch_key_shortcut_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::dispatch_touch_event(
  self : AlertDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::dispatch_trackball_event(
  self : AlertDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] AlertDialog::dispatch_generic_motion_event(
  self : AlertDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] AlertDialog::dispatch_populate_accessibility_event(
  self : AlertDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn AlertDialog::on_create_panel_view(
  self : AlertDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_create_panel_menu(
  self : AlertDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] AlertDialog::on_prepare_panel(
  self : AlertDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_menu_opened(
  self : AlertDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AlertDialog::on_menu_item_selected(
  self : AlertDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_panel_closed(
  self : AlertDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_create_options_menu(
  self : AlertDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_prepare_options_menu(
  self : AlertDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AlertDialog::on_options_item_selected(
  self : AlertDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_options_menu_closed(
  self : AlertDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn AlertDialog::open_options_menu(self : AlertDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn AlertDialog::close_options_menu(self : AlertDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] AlertDialog::on_create_context_menu(
  self : AlertDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::register_for_context_menu(
  self : AlertDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::unregister_for_context_menu(
  self : AlertDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog::open_context_menu(
  self : AlertDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] AlertDialog::on_context_item_selected(
  self : AlertDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] AlertDialog::on_context_menu_closed(
  self : AlertDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] AlertDialog::on_search_requested_search_event(
  self : AlertDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn AlertDialog::on_search_requested(self : AlertDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn AlertDialog::search_event(
  self : AlertDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] AlertDialog::on_window_starting_action_mode(
  self : AlertDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] AlertDialog::on_window_starting_action_mode_int(
  self : AlertDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AlertDialog::on_action_mode_started(
  self : AlertDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AlertDialog::on_action_mode_finished(
  self : AlertDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn AlertDialog::take_key_events(self : AlertDialog, get : Bool) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn AlertDialog::request_window_feature(
  self : AlertDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn AlertDialog::set_feature_drawable_resource(
  self : AlertDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] AlertDialog::set_feature_drawable_uri(
  self : AlertDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog::set_feature_drawable(
  self : AlertDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn AlertDialog::set_feature_drawable_alpha(
  self : AlertDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn AlertDialog::layout_inflater(
  self : AlertDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn AlertDialog::set_cancelable(self : AlertDialog, flag : Bool) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn AlertDialog::set_canceled_on_touch_outside(
  self : AlertDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Cancel the dialog. This is essentially the same as calling `#dismiss()`, but it will also call your `DialogInterface.OnCancelListener` (if registered).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#cancel()>
pub fn AlertDialog::cancel(self : AlertDialog) -> Unit {
  self.as_dialog().cancel()
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] AlertDialog::set_on_cancel_listener(
  self : AlertDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AlertDialog::set_cancel_message(
  self : AlertDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] AlertDialog::set_on_dismiss_listener(
  self : AlertDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] AlertDialog::set_on_show_listener(
  self : AlertDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] AlertDialog::set_dismiss_message(
  self : AlertDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn AlertDialog::set_volume_control_stream(
  self : AlertDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn AlertDialog::volume_control_stream(self : AlertDialog) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] AlertDialog::set_on_key_listener(
  self : AlertDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn AlertDialog::on_back_invoked_dispatcher(
  self : AlertDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] AlertDialog::on_provide_keyboard_shortcuts(
  self : AlertDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn AlertDialog::on_pointer_capture_changed(
  self : AlertDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
