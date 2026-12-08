///|
/// A simple dialog containing an `android.widget.DatePicker`.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog>
/// java: android.app.DatePickerDialog
pub struct DatePickerDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog with fn from_jobject(obj) {
  DatePickerDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatePickerDialog with fn static_class_name() {
  Some(b"android/app/DatePickerDialog")
}

///|
pub impl Eq for DatePickerDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatePickerDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatePickerDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatePickerDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatePickerDialog with Eq::{equal, not_equal}

///|
pub extend DatePickerDialog with Hash::{hash_combine, hash}

///|
pub extend DatePickerDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for DatePickerDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatePickerDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatePickerDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatePickerDialog {
  fn as_date_picker_dialog(Self) -> DatePickerDialog
}

///|
pub impl IsDatePickerDialog for DatePickerDialog with fn as_date_picker_dialog(
  self,
) {
  self
}

///|
pub extend DatePickerDialog with IsDatePickerDialog::{as_date_picker_dialog}

///|
pub impl IsAlertDialog for DatePickerDialog with fn as_alert_dialog(self) {
  AlertDialog::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with IsAlertDialog::{as_alert_dialog}

///|
pub impl IsDialog for DatePickerDialog with fn as_dialog(self) {
  Dialog::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for DatePickerDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidContent.IsDialogInterface_OnClickListener for DatePickerDialog with fn as_dialog_interface_on_click_listener(
  self,
) {
  @AndroidContent.DialogInterface_OnClickListener::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidContent.IsDialogInterface_OnClickListener::{
  as_dialog_interface_on_click_listener,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for DatePickerDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for DatePickerDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for DatePickerDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @AndroidWidget.IsDatePicker_OnDateChangedListener for DatePickerDialog with fn as_date_picker_on_date_changed_listener(
  self,
) {
  @AndroidWidget.DatePicker_OnDateChangedListener::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @AndroidWidget.IsDatePicker_OnDateChangedListener::{
  as_date_picker_on_date_changed_listener,
}

///|
pub impl @JavaLang.IsObject for DatePickerDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatePickerDialog with @JavaLang.IsObject::{as_object}

///|
let m_date_picker_dialog__date_picker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"getDatePicker", b"()Landroid/widget/DatePicker;",
  false,
)

///|
/// Returns the `DatePicker` contained in this dialog.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#getDatePicker()>
pub fn DatePickerDialog::date_picker(
  self : DatePickerDialog,
) -> @AndroidWidget.DatePicker {
  let value = m_date_picker_dialog__date_picker.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWidget.DatePicker::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWidget.DatePicker::from_jobject(obj)
  }
}

///|
let m_date_picker_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"<init>", b"(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V",
  false,
)

///|
/// Creates a new date picker dialog for the specified date using the parent context's default date picker dialog theme.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#DatePickerDialog(android.content.Context,%20android.app.DatePickerDialog.OnDateSetListener,%20int,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsDatePickerDialog_OnDateSetListener,
] DatePickerDialog::new(
  context : T0,
  listener : T1?,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> DatePickerDialog {
  let args = m_date_picker_dialog__new.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_date_picker_dialog_on_date_set_listener().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, year)
  args.set_i32(3, month)
  args.set_i32(4, day_of_month)
  let made = m_date_picker_dialog__new.invoke_new(args)
  m_date_picker_dialog__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DatePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_picker_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"<init>", b"(Landroid/content/Context;I)V", false,
)

///|
/// Creates a new date picker dialog for the current date.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#DatePickerDialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] DatePickerDialog::new_int(
  context : T,
  theme_res_id : Int32,
) -> DatePickerDialog {
  let args = m_date_picker_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let made = m_date_picker_dialog__new_int.invoke_new(args)
  m_date_picker_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DatePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_picker_dialog__new_int_on_date_set_listener_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"<init>", b"(Landroid/content/Context;ILandroid/app/DatePickerDialog$OnDateSetListener;III)V",
  false,
)

///|
/// Creates a new date picker dialog for the specified date.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#DatePickerDialog(android.content.Context,%20int,%20android.app.DatePickerDialog.OnDateSetListener,%20int,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : IsDatePickerDialog_OnDateSetListener,
] DatePickerDialog::new_int_on_date_set_listener_int_int_int(
  context : T0,
  theme_res_id : Int32,
  listener : T2?,
  year : Int32,
  month_of_year : Int32,
  day_of_month : Int32,
) -> DatePickerDialog {
  let args = m_date_picker_dialog__new_int_on_date_set_listener_int_int_int.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let held2 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_date_picker_dialog_on_date_set_listener().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, year)
  args.set_i32(4, month_of_year)
  args.set_i32(5, day_of_month)
  let made = m_date_picker_dialog__new_int_on_date_set_listener_int_int_int.invoke_new(
    args,
  )
  m_date_picker_dialog__new_int_on_date_set_listener_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DatePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_picker_dialog__new_ret_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Creates a new date picker dialog for the current date using the parent context's default date picker dialog theme.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#DatePickerDialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] DatePickerDialog::new_ret_void(
  context : T,
) -> DatePickerDialog {
  let made = m_date_picker_dialog__new_ret_void.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => DatePickerDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatePickerDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_picker_dialog__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"onClick", b"(Landroid/content/DialogInterface;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#onClick(android.content.DialogInterface,%20int)>
pub fn[T : @AndroidContent.IsDialogInterface] DatePickerDialog::on_click(
  self : DatePickerDialog,
  dialog : T,
  which : Int32,
) -> Unit {
  m_date_picker_dialog__on_click.invoke_void_obj_i32(
    self.0,
    dialog.as_dialog_interface().as_jobject(),
    which,
  )
}

///|
let m_date_picker_dialog__on_date_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"onDateChanged", b"(Landroid/widget/DatePicker;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#onDateChanged(android.widget.DatePicker,%20int,%20int,%20int)>
pub fn[T : @AndroidWidget.IsDatePicker] DatePickerDialog::on_date_changed(
  self : DatePickerDialog,
  view : T,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> Unit {
  let args = m_date_picker_dialog__on_date_changed.borrow_args(4)
  let held0 = view.as_date_picker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, year)
  args.set_i32(2, month)
  args.set_i32(3, day_of_month)
  m_date_picker_dialog__on_date_changed.invoke_void(self.0, args)
  m_date_picker_dialog__on_date_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_date_picker_dialog__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"onRestoreInstanceState", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DatePickerDialog::on_restore_instance_state(
  self : DatePickerDialog,
  saved_instance_state : T,
) -> Unit {
  m_date_picker_dialog__on_restore_instance_state.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_date_picker_dialog__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"onSaveInstanceState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#onSaveInstanceState()>
pub fn DatePickerDialog::on_save_instance_state(
  self : DatePickerDialog,
) -> @AndroidOs.Bundle? {
  let value = m_date_picker_dialog__on_save_instance_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_date_picker_dialog__set_on_date_set_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"setOnDateSetListener", b"(Landroid/app/DatePickerDialog$OnDateSetListener;)V",
  false,
)

///|
/// Sets the listener to call when the user sets the date.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#setOnDateSetListener(android.app.DatePickerDialog.OnDateSetListener)>
pub fn[T : IsDatePickerDialog_OnDateSetListener] DatePickerDialog::set_on_date_set_listener(
  self : DatePickerDialog,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_date_picker_dialog_on_date_set_listener().as_jobject()
  }
  m_date_picker_dialog__set_on_date_set_listener.invoke_void_obj(self.0, held0)
}

///|
let m_date_picker_dialog__update_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/DatePickerDialog", b"updateDate", b"(III)V", false,
)

///|
/// Sets the current date.
/// Docs: <https://developer.android.com/reference/android/app/DatePickerDialog#updateDate(int,%20int,%20int)>
pub fn DatePickerDialog::update_date(
  self : DatePickerDialog,
  year : Int32,
  month : Int32,
  day_of_month : Int32,
) -> Unit {
  let args = m_date_picker_dialog__update_date.borrow_args(3)
  args.set_i32(0, year)
  args.set_i32(1, month)
  args.set_i32(2, day_of_month)
  m_date_picker_dialog__update_date.invoke_void(self.0, args)
  m_date_picker_dialog__update_date.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] DatePickerDialog::cast(
  obj : T,
) -> DatePickerDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets one of the buttons used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getButton(int)>
pub fn DatePickerDialog::get_button(
  self : DatePickerDialog,
  which_button : Int32,
) -> @AndroidWidget.Button? {
  self.as_alert_dialog().get_button(which_button)
}

///|
/// Gets the list view used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getListView()>
pub fn DatePickerDialog::list_view(
  self : DatePickerDialog,
) -> @AndroidWidget.ListView? {
  self.as_alert_dialog().list_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DatePickerDialog::set_title(
  self : DatePickerDialog,
  title : T,
) -> Unit {
  self.as_alert_dialog().set_title(title)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setCustomTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::set_custom_title(
  self : DatePickerDialog,
  custom_title_view : T,
) -> Unit {
  self.as_alert_dialog().set_custom_title(custom_title_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DatePickerDialog::set_message(
  self : DatePickerDialog,
  message : T,
) -> Unit {
  self.as_alert_dialog().set_message(message)
}

///|
/// Set the view to display in that dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::set_view(
  self : DatePickerDialog,
  view : T,
) -> Unit {
  self.as_alert_dialog().set_view(view)
}

///|
/// Set the view to display in that dialog, specifying the spacing to appear around that view.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::set_view_int_int_int_int(
  self : DatePickerDialog,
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
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidOs.IsMessage] DatePickerDialog::set_button_int_char_sequence_message(
  self : DatePickerDialog,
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
] DatePickerDialog::set_button_int_char_sequence_on_click_listener(
  self : DatePickerDialog,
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
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] DatePickerDialog::set_button_message(
  self : DatePickerDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton2(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] DatePickerDialog::set_button2_message(
  self : DatePickerDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button2_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton3(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] DatePickerDialog::set_button3_message(
  self : DatePickerDialog,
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
] DatePickerDialog::set_button(
  self : DatePickerDialog,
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
] DatePickerDialog::set_button2(
  self : DatePickerDialog,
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
] DatePickerDialog::set_button3(
  self : DatePickerDialog,
  text : T0,
  listener : T1,
) -> Unit {
  self.as_alert_dialog().set_button3(text, listener)
}

///|
/// Set resId to 0 if you don't want an icon.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(int)>
pub fn DatePickerDialog::set_icon_int(
  self : DatePickerDialog,
  res_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_int(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DatePickerDialog::set_icon(
  self : DatePickerDialog,
  icon : T,
) -> Unit {
  self.as_alert_dialog().set_icon(icon)
}

///|
/// Set an icon as supplied by a theme attribute.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIconAttribute(int)>
pub fn DatePickerDialog::set_icon_attribute(
  self : DatePickerDialog,
  attr_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_attribute(attr_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setInverseBackgroundForced(boolean)>
pub fn DatePickerDialog::set_inverse_background_forced(
  self : DatePickerDialog,
  force_inverse_background : Bool,
) -> Unit {
  self.as_alert_dialog().set_inverse_background_forced(force_inverse_background)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] DatePickerDialog::on_create(
  self : DatePickerDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_alert_dialog().on_create(saved_instance_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::on_key_down(
  self : DatePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::on_key_up(
  self : DatePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_up(key_code, event)
}

///|
/// Cancels the dialog, invoking the `OnCancelListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#cancel()>
pub fn DatePickerDialog::cancel(self : DatePickerDialog) -> Unit {
  self.as_dialog_interface().cancel()
}

///|
/// Dismisses the dialog, invoking the `OnDismissListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#dismiss()>
pub fn DatePickerDialog::dismiss(self : DatePickerDialog) -> Unit {
  self.as_dialog_interface().dismiss()
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn DatePickerDialog::context(
  self : DatePickerDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn DatePickerDialog::action_bar(self : DatePickerDialog) -> ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : IsActivity] DatePickerDialog::set_owner_activity(
  self : DatePickerDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn DatePickerDialog::owner_activity(self : DatePickerDialog) -> Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn DatePickerDialog::is_showing(self : DatePickerDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn DatePickerDialog::create(self : DatePickerDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn DatePickerDialog::show(self : DatePickerDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn DatePickerDialog::hide(self : DatePickerDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Called when the dialog is starting.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStart()>
pub fn DatePickerDialog::on_start(self : DatePickerDialog) -> Unit {
  self.as_dialog().on_start()
}

///|
/// Called to tell you that you're stopping.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onStop()>
pub fn DatePickerDialog::on_stop(self : DatePickerDialog) -> Unit {
  self.as_dialog().on_stop()
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn DatePickerDialog::window(
  self : DatePickerDialog,
) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn DatePickerDialog::current_focus(
  self : DatePickerDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn DatePickerDialog::find_view_by_id(
  self : DatePickerDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn DatePickerDialog::require_view_by_id(
  self : DatePickerDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn DatePickerDialog::set_content_view_int(
  self : DatePickerDialog,
  layout_res_id : Int32,
) -> Unit {
  self.as_dialog().set_content_view_int(layout_res_id)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::set_content_view(
  self : DatePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().set_content_view(view)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] DatePickerDialog::set_content_view_layout_params(
  self : DatePickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] DatePickerDialog::add_content_view(
  self : DatePickerDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().add_content_view(view, params)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn DatePickerDialog::set_title_int(
  self : DatePickerDialog,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::on_key_long_press(
  self : DatePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::on_key_multiple(
  self : DatePickerDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn DatePickerDialog::on_back_pressed(self : DatePickerDialog) -> Unit {
  self.as_dialog().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::on_key_shortcut(
  self : DatePickerDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::on_touch_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::on_trackball_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::on_generic_motion_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] DatePickerDialog::on_window_attributes_changed(
  self : DatePickerDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn DatePickerDialog::on_content_changed(self : DatePickerDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn DatePickerDialog::on_window_focus_changed(
  self : DatePickerDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn DatePickerDialog::on_attached_to_window(self : DatePickerDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn DatePickerDialog::on_detached_from_window(
  self : DatePickerDialog,
) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::dispatch_key_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] DatePickerDialog::dispatch_key_shortcut_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::dispatch_touch_event(
  self : DatePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::dispatch_trackball_event(
  self : DatePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] DatePickerDialog::dispatch_generic_motion_event(
  self : DatePickerDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] DatePickerDialog::dispatch_populate_accessibility_event(
  self : DatePickerDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn DatePickerDialog::on_create_panel_view(
  self : DatePickerDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_create_panel_menu(
  self : DatePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] DatePickerDialog::on_prepare_panel(
  self : DatePickerDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_menu_opened(
  self : DatePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] DatePickerDialog::on_menu_item_selected(
  self : DatePickerDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_panel_closed(
  self : DatePickerDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_create_options_menu(
  self : DatePickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_prepare_options_menu(
  self : DatePickerDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] DatePickerDialog::on_options_item_selected(
  self : DatePickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_options_menu_closed(
  self : DatePickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn DatePickerDialog::open_options_menu(self : DatePickerDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn DatePickerDialog::close_options_menu(self : DatePickerDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn DatePickerDialog::invalidate_options_menu(
  self : DatePickerDialog,
) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] DatePickerDialog::on_create_context_menu(
  self : DatePickerDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::register_for_context_menu(
  self : DatePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::unregister_for_context_menu(
  self : DatePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] DatePickerDialog::open_context_menu(
  self : DatePickerDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] DatePickerDialog::on_context_item_selected(
  self : DatePickerDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] DatePickerDialog::on_context_menu_closed(
  self : DatePickerDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] DatePickerDialog::on_search_requested_search_event(
  self : DatePickerDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn DatePickerDialog::on_search_requested(self : DatePickerDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn DatePickerDialog::search_event(
  self : DatePickerDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] DatePickerDialog::on_window_starting_action_mode(
  self : DatePickerDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] DatePickerDialog::on_window_starting_action_mode_int(
  self : DatePickerDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] DatePickerDialog::on_action_mode_started(
  self : DatePickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] DatePickerDialog::on_action_mode_finished(
  self : DatePickerDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn DatePickerDialog::take_key_events(
  self : DatePickerDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn DatePickerDialog::request_window_feature(
  self : DatePickerDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn DatePickerDialog::set_feature_drawable_resource(
  self : DatePickerDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] DatePickerDialog::set_feature_drawable_uri(
  self : DatePickerDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] DatePickerDialog::set_feature_drawable(
  self : DatePickerDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn DatePickerDialog::set_feature_drawable_alpha(
  self : DatePickerDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn DatePickerDialog::layout_inflater(
  self : DatePickerDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn DatePickerDialog::set_cancelable(
  self : DatePickerDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn DatePickerDialog::set_canceled_on_touch_outside(
  self : DatePickerDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] DatePickerDialog::set_on_cancel_listener(
  self : DatePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] DatePickerDialog::set_cancel_message(
  self : DatePickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] DatePickerDialog::set_on_dismiss_listener(
  self : DatePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] DatePickerDialog::set_on_show_listener(
  self : DatePickerDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] DatePickerDialog::set_dismiss_message(
  self : DatePickerDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn DatePickerDialog::set_volume_control_stream(
  self : DatePickerDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn DatePickerDialog::volume_control_stream(
  self : DatePickerDialog,
) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] DatePickerDialog::set_on_key_listener(
  self : DatePickerDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn DatePickerDialog::on_back_invoked_dispatcher(
  self : DatePickerDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] DatePickerDialog::on_provide_keyboard_shortcuts(
  self : DatePickerDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn DatePickerDialog::on_pointer_capture_changed(
  self : DatePickerDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
