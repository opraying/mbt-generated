///|
/// A dialog that prompts the user for the time of day using a `TimePicker`.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog>
/// java: android.app.TimePickerDialog
pub struct TimePickerDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog with fn from_jobject(obj) {
  TimePickerDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimePickerDialog with fn static_class_name() {
  Some(b"android/app/TimePickerDialog")
}

///|
pub impl Eq for TimePickerDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimePickerDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimePickerDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimePickerDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimePickerDialog with Eq::{equal, not_equal}

///|
pub extend TimePickerDialog with Hash::{hash_combine, hash}

///|
pub extend TimePickerDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for TimePickerDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimePickerDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimePickerDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimePickerDialog {
  fn as_time_picker_dialog(Self) -> TimePickerDialog
}

///|
pub impl IsTimePickerDialog for TimePickerDialog with fn as_time_picker_dialog(
  self,
) {
  self
}

///|
pub extend TimePickerDialog with IsTimePickerDialog::{as_time_picker_dialog}

///|
pub impl IsAlertDialog for TimePickerDialog with fn as_alert_dialog(self) {
  AlertDialog::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with IsAlertDialog::{as_alert_dialog}

///|
pub impl IsDialog for TimePickerDialog with fn as_dialog(self) {
  Dialog::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for TimePickerDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnClickListener for TimePickerDialog with fn as_dialog_interface_on_click_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnClickListener::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidContent.IsDialogInterface_OnClickListener::{
  as_dialog_interface_on_click_listener,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for TimePickerDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for TimePickerDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for TimePickerDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @AndroidWidget.IsTimePicker_OnTimeChangedListener for TimePickerDialog with fn as_time_picker_on_time_changed_listener(
  self,
) {
  @AndroidWidget.TimePicker_OnTimeChangedListener::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @AndroidWidget.IsTimePicker_OnTimeChangedListener::{
  as_time_picker_on_time_changed_listener,
}

///|
pub impl @JavaLang.IsObject for TimePickerDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimePickerDialog with @JavaLang.IsObject::{as_object}

///|
let m_time_picker_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"<init>", b"(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V",
  false,
)

///|
/// Creates a new time picker dialog.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#TimePickerDialog(android.content.Context,%20android.app.TimePickerDialog.OnTimeSetListener,%20int,%20int,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsTimePickerDialog_OnTimeSetListener,
] TimePickerDialog::new(
  context : T0,
  listener : T1,
  hour_of_day : Int32,
  minute : Int32,
  is24hour_view : Bool,
) -> TimePickerDialog {
  let args = m_time_picker_dialog__new.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_time_picker_dialog_on_time_set_listener().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, hour_of_day)
  args.set_i32(3, minute)
  args.set_bool(4, is24hour_view)
  let made = m_time_picker_dialog__new.invoke_new(args)
  m_time_picker_dialog__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TimePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_picker_dialog__new_int_on_time_set_listener_int_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"<init>", b"(Landroid/content/Context;ILandroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V",
  false,
)

///|
/// Creates a new time picker dialog with the specified theme.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#TimePickerDialog(android.content.Context,%20int,%20android.app.TimePickerDialog.OnTimeSetListener,%20int,%20int,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : IsTimePickerDialog_OnTimeSetListener,
] TimePickerDialog::new_int_on_time_set_listener_int_int_bool(
  context : T0,
  theme_res_id : Int32,
  listener : T2,
  hour_of_day : Int32,
  minute : Int32,
  is24hour_view : Bool,
) -> TimePickerDialog {
  let args = m_time_picker_dialog__new_int_on_time_set_listener_int_int_bool.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let held2 = listener.as_time_picker_dialog_on_time_set_listener().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, hour_of_day)
  args.set_i32(4, minute)
  args.set_bool(5, is24hour_view)
  let made = m_time_picker_dialog__new_int_on_time_set_listener_int_int_bool.invoke_new(
    args,
  )
  m_time_picker_dialog__new_int_on_time_set_listener_int_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => TimePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_time_picker_dialog__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"onClick", b"(Landroid/content/DialogInterface;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#onClick(android.content.DialogInterface,%20int)>
pub fn[T : @AndroidContent.IsDialogInterface] TimePickerDialog::on_click(
  self : TimePickerDialog,
  dialog : T,
  which : Int32,
) -> Unit {
  m_time_picker_dialog__on_click.invoke_void_obj_i32(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
    which,
  )
}

///|
let m_time_picker_dialog__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"onRestoreInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TimePickerDialog::on_restore_instance_state(
  self : TimePickerDialog,
  saved_instance_state : T,
) -> Unit {
  m_time_picker_dialog__on_restore_instance_state.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_time_picker_dialog__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"onSaveInstanceState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#onSaveInstanceState()>
pub fn TimePickerDialog::on_save_instance_state(
  self : TimePickerDialog,
) -> @AndroidOs.Bundle? {
  let value = m_time_picker_dialog__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_time_picker_dialog__on_time_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"onTimeChanged", b"(Landroid/widget/TimePicker;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#onTimeChanged(android.widget.TimePicker,%20int,%20int)>
pub fn[T : @AndroidWidget.IsTimePicker] TimePickerDialog::on_time_changed(
  self : TimePickerDialog,
  view : T,
  hour_of_day : Int32,
  minute : Int32,
) -> Unit {
  m_time_picker_dialog__on_time_changed.invoke_void_obj_i32_i32(
    self.0,
    view.as_time_picker().as_jobject(),
    hour_of_day,
    minute,
  )
}

///|
let m_time_picker_dialog__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"show", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#show()>
pub fn TimePickerDialog::show(self : TimePickerDialog) -> Unit {
  m_time_picker_dialog__show.invoke_void_0(self.0)
}

///|
let m_time_picker_dialog__update_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/TimePickerDialog", b"updateTime", b"(II)V", false,
)

///|
/// Sets the current time.
/// Docs: <https://developer.android.com/reference/android/app/TimePickerDialog#updateTime(int,%20int)>
pub fn TimePickerDialog::update_time(
  self : TimePickerDialog,
  hour_of_day : Int32,
  minute_of_hour : Int32,
) -> Unit {
  m_time_picker_dialog__update_time.invoke_void_i32_i32(
    self.0,
    hour_of_day,
    minute_of_hour,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TimePickerDialog::cast(
  obj : T,
) -> TimePickerDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets one of the buttons used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getButton(int)>
pub fn TimePickerDialog::get_button(
  self : TimePickerDialog,
  which_button : Int32,
) -> @AndroidWidget.Button? {
  self.as_alert_dialog().get_button(which_button)
}

///|
/// Gets the list view used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getListView()>
pub fn TimePickerDialog::list_view(
  self : TimePickerDialog,
) -> @AndroidWidget.ListView? {
  self.as_alert_dialog().list_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TimePickerDialog::set_title(
  self : TimePickerDialog,
  title : T,
) -> Unit {
  self.as_alert_dialog().set_title(title)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setCustomTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::set_custom_title(
  self : TimePickerDialog,
  custom_title_view : T,
) -> Unit {
  self.as_alert_dialog().set_custom_title(custom_title_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TimePickerDialog::set_message(
  self : TimePickerDialog,
  message : T,
) -> Unit {
  self.as_alert_dialog().set_message(message)
}

///|
/// Set the view to display in that dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::set_view(
  self : TimePickerDialog,
  view : T,
) -> Unit {
  self.as_alert_dialog().set_view(view)
}

///|
/// Set the view to display in that dialog, specifying the spacing to appear around that view.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::set_view_int_int_int_int(
  self : TimePickerDialog,
  view : T,
  view_spacing_left : Int32,
  view_spacing_top : Int32,
  view_spacing_right : Int32,
  view_spacing_bottom : Int32,
) -> Unit {
  self
  .as_alert_dialog()
  .set_view_int_int_int_int(
    view, view_spacing_left, view_spacing_top, view_spacing_right, view_spacing_bottom,
  )
}

///|
/// Set a message to be sent when a button is pressed.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton(int,%20java.lang.CharSequence,%20android.os.Message)>
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidOs.IsMessage] TimePickerDialog::set_button_int_char_sequence_message(
  self : TimePickerDialog,
  which_button : Int32,
  text : T1,
  msg : T2,
) -> Unit {
  self
  .as_alert_dialog()
  .set_button_int_char_sequence_message(which_button, text, msg)
}

///|
/// Set a listener to be invoked when the specified button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton(int,%20java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T1 : @JavaLang.ToCharSequence,
  T2 : @AndroidContent.IsDialogInterface_OnClickListener,
] TimePickerDialog::set_button_int_char_sequence_on_click_listener(
  self : TimePickerDialog,
  which_button : Int32,
  text : T1,
  listener : T2,
) -> Unit {
  self
  .as_alert_dialog()
  .set_button_int_char_sequence_on_click_listener(which_button, text, listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] TimePickerDialog::set_button_message(
  self : TimePickerDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton2(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] TimePickerDialog::set_button2_message(
  self : TimePickerDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button2_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton3(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] TimePickerDialog::set_button3_message(
  self : TimePickerDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button3_message(text, msg)
}

///|
/// Set a listener to be invoked when button 1 of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @AndroidContent.IsDialogInterface_OnClickListener,
] TimePickerDialog::set_button(
  self : TimePickerDialog,
  text : T0,
  listener : T1,
) -> Unit {
  self.as_alert_dialog().set_button(text, listener)
}

///|
/// Set a listener to be invoked when button 2 of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton2(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @AndroidContent.IsDialogInterface_OnClickListener,
] TimePickerDialog::set_button2(
  self : TimePickerDialog,
  text : T0,
  listener : T1,
) -> Unit {
  self.as_alert_dialog().set_button2(text, listener)
}

///|
/// Set a listener to be invoked when button 3 of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton3(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : @AndroidContent.IsDialogInterface_OnClickListener,
] TimePickerDialog::set_button3(
  self : TimePickerDialog,
  text : T0,
  listener : T1,
) -> Unit {
  self.as_alert_dialog().set_button3(text, listener)
}

///|
/// Set resId to 0 if you don't want an icon.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(int)>
pub fn TimePickerDialog::set_icon_int(
  self : TimePickerDialog,
  res_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_int(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TimePickerDialog::set_icon(
  self : TimePickerDialog,
  icon : T,
) -> Unit {
  self.as_alert_dialog().set_icon(icon)
}

///|
/// Set an icon as supplied by a theme attribute.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIconAttribute(int)>
pub fn TimePickerDialog::set_icon_attribute(
  self : TimePickerDialog,
  attr_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_attribute(attr_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setInverseBackgroundForced(boolean)>
pub fn TimePickerDialog::set_inverse_background_forced(
  self : TimePickerDialog,
  force_inverse_background : Bool,
) -> Unit {
  self.as_alert_dialog().set_inverse_background_forced(force_inverse_background)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TimePickerDialog::on_create(
  self : TimePickerDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_alert_dialog().on_create(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::on_key_down(
  self : TimePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::on_key_up(
  self : TimePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_up(key_code, event)
}

///|
/// Cancels the dialog, invoking the `OnCancelListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#cancel()>
pub fn TimePickerDialog::cancel(self : TimePickerDialog) -> Unit {
  self.as_dialog_interface().cancel()
}

///|
/// Dismisses the dialog, invoking the `OnDismissListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#dismiss()>
pub fn TimePickerDialog::dismiss(self : TimePickerDialog) -> Unit {
  self.as_dialog_interface().dismiss()
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn TimePickerDialog::context(
  self : TimePickerDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn TimePickerDialog::action_bar(self : TimePickerDialog) -> ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : IsActivity] TimePickerDialog::set_owner_activity(
  self : TimePickerDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn TimePickerDialog::owner_activity(self : TimePickerDialog) -> Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn TimePickerDialog::is_showing(self : TimePickerDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn TimePickerDialog::create(self : TimePickerDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn TimePickerDialog::hide(self : TimePickerDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Called when the dialog is starting.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStart()>
pub fn TimePickerDialog::on_start(self : TimePickerDialog) -> Unit {
  self.as_dialog().on_start()
}

///|
/// Called to tell you that you're stopping.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStop()>
pub fn TimePickerDialog::on_stop(self : TimePickerDialog) -> Unit {
  self.as_dialog().on_stop()
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn TimePickerDialog::window(
  self : TimePickerDialog,
) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn TimePickerDialog::current_focus(
  self : TimePickerDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn TimePickerDialog::find_view_by_id(
  self : TimePickerDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn TimePickerDialog::require_view_by_id(
  self : TimePickerDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn TimePickerDialog::set_content_view_int(
  self : TimePickerDialog,
  layout_res_id : Int32,
) -> Unit {
  self.as_dialog().set_content_view_int(layout_res_id)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::set_content_view(
  self : TimePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().set_content_view(view)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] TimePickerDialog::set_content_view_layout_params(
  self : TimePickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] TimePickerDialog::add_content_view(
  self : TimePickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().add_content_view(view, params)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn TimePickerDialog::set_title_int(
  self : TimePickerDialog,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::on_key_long_press(
  self : TimePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::on_key_multiple(
  self : TimePickerDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn TimePickerDialog::on_back_pressed(self : TimePickerDialog) -> Unit {
  self.as_dialog().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::on_key_shortcut(
  self : TimePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::on_touch_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::on_trackball_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::on_generic_motion_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] TimePickerDialog::on_window_attributes_changed(
  self : TimePickerDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn TimePickerDialog::on_content_changed(self : TimePickerDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn TimePickerDialog::on_window_focus_changed(
  self : TimePickerDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn TimePickerDialog::on_attached_to_window(self : TimePickerDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn TimePickerDialog::on_detached_from_window(
  self : TimePickerDialog,
) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::dispatch_key_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] TimePickerDialog::dispatch_key_shortcut_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::dispatch_touch_event(
  self : TimePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::dispatch_trackball_event(
  self : TimePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] TimePickerDialog::dispatch_generic_motion_event(
  self : TimePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] TimePickerDialog::dispatch_populate_accessibility_event(
  self : TimePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn TimePickerDialog::on_create_panel_view(
  self : TimePickerDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_create_panel_menu(
  self : TimePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] TimePickerDialog::on_prepare_panel(
  self : TimePickerDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_menu_opened(
  self : TimePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] TimePickerDialog::on_menu_item_selected(
  self : TimePickerDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_panel_closed(
  self : TimePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_create_options_menu(
  self : TimePickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_prepare_options_menu(
  self : TimePickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] TimePickerDialog::on_options_item_selected(
  self : TimePickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_options_menu_closed(
  self : TimePickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn TimePickerDialog::open_options_menu(self : TimePickerDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn TimePickerDialog::close_options_menu(self : TimePickerDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn TimePickerDialog::invalidate_options_menu(
  self : TimePickerDialog,
) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] TimePickerDialog::on_create_context_menu(
  self : TimePickerDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::register_for_context_menu(
  self : TimePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::unregister_for_context_menu(
  self : TimePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] TimePickerDialog::open_context_menu(
  self : TimePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] TimePickerDialog::on_context_item_selected(
  self : TimePickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] TimePickerDialog::on_context_menu_closed(
  self : TimePickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] TimePickerDialog::on_search_requested_search_event(
  self : TimePickerDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn TimePickerDialog::on_search_requested(self : TimePickerDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn TimePickerDialog::search_event(
  self : TimePickerDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TimePickerDialog::on_window_starting_action_mode(
  self : TimePickerDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] TimePickerDialog::on_window_starting_action_mode_int(
  self : TimePickerDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] TimePickerDialog::on_action_mode_started(
  self : TimePickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] TimePickerDialog::on_action_mode_finished(
  self : TimePickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn TimePickerDialog::take_key_events(
  self : TimePickerDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn TimePickerDialog::request_window_feature(
  self : TimePickerDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn TimePickerDialog::set_feature_drawable_resource(
  self : TimePickerDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] TimePickerDialog::set_feature_drawable_uri(
  self : TimePickerDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TimePickerDialog::set_feature_drawable(
  self : TimePickerDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn TimePickerDialog::set_feature_drawable_alpha(
  self : TimePickerDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn TimePickerDialog::layout_inflater(
  self : TimePickerDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn TimePickerDialog::set_cancelable(
  self : TimePickerDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn TimePickerDialog::set_canceled_on_touch_outside(
  self : TimePickerDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] TimePickerDialog::set_on_cancel_listener(
  self : TimePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] TimePickerDialog::set_cancel_message(
  self : TimePickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] TimePickerDialog::set_on_dismiss_listener(
  self : TimePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] TimePickerDialog::set_on_show_listener(
  self : TimePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] TimePickerDialog::set_dismiss_message(
  self : TimePickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn TimePickerDialog::set_volume_control_stream(
  self : TimePickerDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn TimePickerDialog::volume_control_stream(
  self : TimePickerDialog,
) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] TimePickerDialog::set_on_key_listener(
  self : TimePickerDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn TimePickerDialog::on_back_invoked_dispatcher(
  self : TimePickerDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] TimePickerDialog::on_provide_keyboard_shortcuts(
  self : TimePickerDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn TimePickerDialog::on_pointer_capture_changed(
  self : TimePickerDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
