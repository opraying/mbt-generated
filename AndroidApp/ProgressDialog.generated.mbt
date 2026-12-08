///|
/// A dialog showing a progress indicator and an optional text message or view.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog>
/// java: android.app.ProgressDialog
pub struct ProgressDialog(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProgressDialog with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProgressDialog with fn from_jobject(obj) {
  ProgressDialog(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProgressDialog with fn static_class_name() {
  Some(b"android/app/ProgressDialog")
}

///|
pub impl Eq for ProgressDialog with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProgressDialog with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProgressDialog with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProgressDialog with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProgressDialog with Eq::{equal, not_equal}

///|
pub extend ProgressDialog with Hash::{hash_combine, hash}

///|
pub extend ProgressDialog with Show::{output, to_string}

///|
pub impl @debug.Debug for ProgressDialog with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProgressDialog",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProgressDialog with @debug.Debug::{to_repr}

///|
pub(open) trait IsProgressDialog {
  fn as_progress_dialog(Self) -> ProgressDialog
}

///|
pub impl IsProgressDialog for ProgressDialog with fn as_progress_dialog(self) {
  self
}

///|
pub extend ProgressDialog with IsProgressDialog::{as_progress_dialog}

///|
pub impl IsAlertDialog for ProgressDialog with fn as_alert_dialog(self) {
  AlertDialog::from_jobject(self.0)
}

///|
pub extend ProgressDialog with IsAlertDialog::{as_alert_dialog}

///|
pub impl IsDialog for ProgressDialog with fn as_dialog(self) {
  Dialog::from_jobject(self.0)
}

///|
pub extend ProgressDialog with IsDialog::{as_dialog}

///|
pub impl @AndroidContent.IsDialogInterface for ProgressDialog with fn as_dialog_interface(
  self,
) {
  @AndroidContent.DialogInterface::from_jobject(self.0)
}

///|
pub extend ProgressDialog with @AndroidContent.IsDialogInterface::{
  as_dialog_interface,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for ProgressDialog with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend ProgressDialog with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView_OnCreateContextMenuListener for ProgressDialog with fn as_view_on_create_context_menu_listener(
  self,
) {
  @AndroidView.View_OnCreateContextMenuListener::from_jobject(self.0)
}

///|
pub extend ProgressDialog with @AndroidView.IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @AndroidView.IsWindow_Callback for ProgressDialog with fn as_window_callback(
  self,
) {
  @AndroidView.Window_Callback::from_jobject(self.0)
}

///|
pub extend ProgressDialog with @AndroidView.IsWindow_Callback::{
  as_window_callback,
}

///|
pub impl @JavaLang.IsObject for ProgressDialog with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProgressDialog with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#STYLE_HORIZONTAL>
pub const ProgressDialog_STYLE_HORIZONTAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#STYLE_SPINNER>
pub const ProgressDialog_STYLE_SPINNER : Int32 = 0

///|
let m_progress_dialog__increment_progress_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"incrementProgressBy", b"(I)V", false,
)

///|
/// Increments the current progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#incrementProgressBy(int)>
pub fn ProgressDialog::increment_progress_by(
  self : ProgressDialog,
  diff : Int32,
) -> Unit {
  m_progress_dialog__increment_progress_by.invoke_void_i32(self.0, diff)
}

///|
let m_progress_dialog__increment_secondary_progress_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"incrementSecondaryProgressBy", b"(I)V", false,
)

///|
/// Increments the current secondary progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#incrementSecondaryProgressBy(int)>
pub fn ProgressDialog::increment_secondary_progress_by(
  self : ProgressDialog,
  diff : Int32,
) -> Unit {
  m_progress_dialog__increment_secondary_progress_by.invoke_void_i32(
    self.0,
    diff,
  )
}

///|
let m_progress_dialog__is_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"isIndeterminate", b"()Z", false,
)

///|
/// Whether this ProgressDialog is in indeterminate mode.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#isIndeterminate()>
pub fn ProgressDialog::is_indeterminate(self : ProgressDialog) -> Bool {
  let value = m_progress_dialog__is_indeterminate.invoke_bool_0(self.0)
  value
}

///|
let m_progress_dialog__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"getMax", b"()I", false,
)

///|
/// Gets the maximum allowed progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#getMax()>
pub fn ProgressDialog::max(self : ProgressDialog) -> Int32 {
  let value = m_progress_dialog__max.invoke_i32_0(self.0)
  value
}

///|
let m_progress_dialog__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Creates a Progress dialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#ProgressDialog(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ProgressDialog::new(
  context : T,
) -> ProgressDialog {
  let made = m_progress_dialog__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ProgressDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProgressDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_progress_dialog__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"<init>", b"(Landroid/content/Context;I)V", false,
)

///|
/// Creates a Progress dialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#ProgressDialog(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] ProgressDialog::new_int(
  context : T,
  theme : Int32,
) -> ProgressDialog {
  let args = m_progress_dialog__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme)
  let made = m_progress_dialog__new_int.invoke_new(args)
  m_progress_dialog__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ProgressDialog::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProgressDialog::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_progress_dialog__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"onCreate", b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#onCreate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProgressDialog::on_create(
  self : ProgressDialog,
  saved_instance_state : T,
) -> Unit {
  m_progress_dialog__on_create.invoke_void_obj(
    self.0,
    saved_instance_state.as_bundle().as_jobject(),
  )
}

///|
let m_progress_dialog__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"onStart", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#onStart()>
pub fn ProgressDialog::on_start(self : ProgressDialog) -> Unit {
  m_progress_dialog__on_start.invoke_void_0(self.0)
}

///|
let m_progress_dialog__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#onStop()>
pub fn ProgressDialog::on_stop(self : ProgressDialog) -> Unit {
  m_progress_dialog__on_stop.invoke_void_0(self.0)
}

///|
let m_progress_dialog__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"getProgress", b"()I", false,
)

///|
/// Gets the current progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#getProgress()>
pub fn ProgressDialog::progress(self : ProgressDialog) -> Int32 {
  let value = m_progress_dialog__progress.invoke_i32_0(self.0)
  value
}

///|
let m_progress_dialog__secondary_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"getSecondaryProgress", b"()I", false,
)

///|
/// Gets the current secondary progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#getSecondaryProgress()>
pub fn ProgressDialog::secondary_progress(self : ProgressDialog) -> Int32 {
  let value = m_progress_dialog__secondary_progress.invoke_i32_0(self.0)
  value
}

///|
let m_progress_dialog__set_indeterminate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setIndeterminate", b"(Z)V", false,
)

///|
/// Change the indeterminate mode for this ProgressDialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setIndeterminate(boolean)>
pub fn ProgressDialog::set_indeterminate(
  self : ProgressDialog,
  indeterminate : Bool,
) -> Unit {
  m_progress_dialog__set_indeterminate.invoke_void_bool(self.0, indeterminate)
}

///|
let m_progress_dialog__set_indeterminate_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setIndeterminateDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the drawable to be used to display the indeterminate progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setIndeterminateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ProgressDialog::set_indeterminate_drawable(
  self : ProgressDialog,
  d : T,
) -> Unit {
  m_progress_dialog__set_indeterminate_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_progress_dialog__set_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setMax", b"(I)V", false,
)

///|
/// Sets the maximum allowed progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setMax(int)>
pub fn ProgressDialog::set_max(self : ProgressDialog, max : Int32) -> Unit {
  m_progress_dialog__set_max.invoke_void_i32(self.0, max)
}

///|
let m_progress_dialog__set_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setMessage", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ProgressDialog::set_message(
  self : ProgressDialog,
  message : T,
) -> Unit {
  m_progress_dialog__set_message.invoke_void_obj(
    self.0,
    message.to_char_sequence(),
  )
}

///|
let m_progress_dialog__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setProgress", b"(I)V", false,
)

///|
/// Sets the current progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setProgress(int)>
pub fn ProgressDialog::set_progress(
  self : ProgressDialog,
  value : Int32,
) -> Unit {
  m_progress_dialog__set_progress.invoke_void_i32(self.0, value)
}

///|
let m_progress_dialog__set_progress_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setProgressDrawable", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets the drawable to be used to display the progress value.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setProgressDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ProgressDialog::set_progress_drawable(
  self : ProgressDialog,
  d : T,
) -> Unit {
  m_progress_dialog__set_progress_drawable.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
let m_progress_dialog__set_progress_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setProgressNumberFormat", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Change the format of the small text showing current and maximum units of progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setProgressNumberFormat(java.lang.String)>
pub fn ProgressDialog::set_progress_number_format(
  self : ProgressDialog,
  format : String,
) -> Unit {
  let args = m_progress_dialog__set_progress_number_format.borrow_args(1)
  args.set_string(0, format)
  m_progress_dialog__set_progress_number_format.invoke_void(self.0, args)
  args.drop_locals()
  m_progress_dialog__set_progress_number_format.release_args()
}

///|
let m_progress_dialog__set_progress_percent_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setProgressPercentFormat", b"(Ljava/text/NumberFormat;)V",
  false,
)

///|
/// Change the format of the small text showing the percentage of progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setProgressPercentFormat(java.text.NumberFormat)>
pub fn[T : @JavaText.IsNumberFormat] ProgressDialog::set_progress_percent_format(
  self : ProgressDialog,
  format : T,
) -> Unit {
  m_progress_dialog__set_progress_percent_format.invoke_void_obj(
    self.0,
    format.as_number_format().as_jobject(),
  )
}

///|
let m_progress_dialog__set_progress_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setProgressStyle", b"(I)V", false,
)

///|
/// Sets the style of this ProgressDialog, either `#STYLE_SPINNER` or `#STYLE_HORIZONTAL`.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setProgressStyle(int)>
pub fn ProgressDialog::set_progress_style(
  self : ProgressDialog,
  style : Int32,
) -> Unit {
  m_progress_dialog__set_progress_style.invoke_void_i32(self.0, style)
}

///|
let m_progress_dialog__set_secondary_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"setSecondaryProgress", b"(I)V", false,
)

///|
/// Sets the secondary progress.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#setSecondaryProgress(int)>
pub fn ProgressDialog::set_secondary_progress(
  self : ProgressDialog,
  secondary_progress : Int32,
) -> Unit {
  m_progress_dialog__set_secondary_progress.invoke_void_i32(
    self.0,
    secondary_progress,
  )
}

///|
let m_progress_dialog__show_context_char_sequence_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"show", b"(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/app/ProgressDialog;",
  true,
)

///|
/// Creates and shows a ProgressDialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#show(android.content.Context,%20java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
] ProgressDialog::show_context_char_sequence_char_sequence(
  context : T0,
  title : T1,
  message : T2,
) -> ProgressDialog? {
  let args = m_progress_dialog__show_context_char_sequence_char_sequence.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = message.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_progress_dialog__show_context_char_sequence_char_sequence.invoke_static_obj(
    args,
  )
  m_progress_dialog__show_context_char_sequence_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ProgressDialog::from_jobject(obj))
  }
}

///|
let m_progress_dialog__show_context_char_sequence_char_sequence_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"show", b"(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Landroid/app/ProgressDialog;",
  true,
)

///|
/// Creates and shows a ProgressDialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#show(android.content.Context,%20java.lang.CharSequence,%20java.lang.CharSequence,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
] ProgressDialog::show_context_char_sequence_char_sequence_bool(
  context : T0,
  title : T1,
  message : T2,
  indeterminate : Bool,
) -> ProgressDialog? {
  let args = m_progress_dialog__show_context_char_sequence_char_sequence_bool.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = message.to_char_sequence()
  args.set_obj(2, held2)
  args.set_bool(3, indeterminate)
  let value = m_progress_dialog__show_context_char_sequence_char_sequence_bool.invoke_static_obj(
    args,
  )
  m_progress_dialog__show_context_char_sequence_char_sequence_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ProgressDialog::from_jobject(obj))
  }
}

///|
let m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"show", b"(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;",
  true,
)

///|
/// Creates and shows a ProgressDialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#show(android.content.Context,%20java.lang.CharSequence,%20java.lang.CharSequence,%20boolean,%20boolean)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
] ProgressDialog::show_context_char_sequence_char_sequence_bool_bool(
  context : T0,
  title : T1,
  message : T2,
  indeterminate : Bool,
  cancelable : Bool,
) -> ProgressDialog? {
  let args = m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool.borrow_args(
    5,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = message.to_char_sequence()
  args.set_obj(2, held2)
  args.set_bool(3, indeterminate)
  args.set_bool(4, cancelable)
  let value = m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool.invoke_static_obj(
    args,
  )
  m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ProgressDialog::from_jobject(obj))
  }
}

///|
let m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ProgressDialog", b"show", b"(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/ProgressDialog;",
  true,
)

///|
/// Creates and shows a ProgressDialog.
/// Docs: <https://developer.android.com/reference/android/app/ProgressDialog#show(android.content.Context,%20java.lang.CharSequence,%20java.lang.CharSequence,%20boolean,%20boolean,%20android.content.DialogInterface.OnCancelListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaLang.ToCharSequence,
  T2 : @JavaLang.ToCharSequence,
  T5 : @AndroidContent.IsDialogInterface_OnCancelListener,
] ProgressDialog::show_context_char_sequence_char_sequence_bool_bool_on_cancel_listener(
  context : T0,
  title : T1,
  message : T2,
  indeterminate : Bool,
  cancelable : Bool,
  cancel_listener : T5,
) -> ProgressDialog? {
  let args = m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool_on_cancel_listener.borrow_args(
    6,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = title.to_char_sequence()
  args.set_obj(1, held1)
  let held2 = message.to_char_sequence()
  args.set_obj(2, held2)
  args.set_bool(3, indeterminate)
  args.set_bool(4, cancelable)
  let held5 = cancel_listener
    .as_dialog_interface_on_cancel_listener()
    .as_jobject()
  args.set_obj(5, held5)
  let value = m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool_on_cancel_listener.invoke_static_obj(
    args,
  )
  m_progress_dialog__show_context_char_sequence_char_sequence_bool_bool_on_cancel_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(ProgressDialog::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProgressDialog::cast(
  obj : T,
) -> ProgressDialog? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets one of the buttons used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getButton(int)>
pub fn ProgressDialog::get_button(
  self : ProgressDialog,
  which_button : Int32,
) -> @AndroidWidget.Button? {
  self.as_alert_dialog().get_button(which_button)
}

///|
/// Gets the list view used in the dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#getListView()>
pub fn ProgressDialog::list_view(
  self : ProgressDialog,
) -> @AndroidWidget.ListView? {
  self.as_alert_dialog().list_view()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ProgressDialog::set_title(
  self : ProgressDialog,
  title : T,
) -> Unit {
  self.as_alert_dialog().set_title(title)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setCustomTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::set_custom_title(
  self : ProgressDialog,
  custom_title_view : T,
) -> Unit {
  self.as_alert_dialog().set_custom_title(custom_title_view)
}

///|
/// Set the view to display in that dialog.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::set_view(
  self : ProgressDialog,
  view : T,
) -> Unit {
  self.as_alert_dialog().set_view(view)
}

///|
/// Set the view to display in that dialog, specifying the spacing to appear around that view.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setView(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ProgressDialog::set_view_int_int_int_int(
  self : ProgressDialog,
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
pub fn[T1 : @JavaLang.ToCharSequence, T2 : @AndroidOs.IsMessage] ProgressDialog::set_button_int_char_sequence_message(
  self : ProgressDialog,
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
] ProgressDialog::set_button_int_char_sequence_on_click_listener(
  self : ProgressDialog,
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
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] ProgressDialog::set_button_message(
  self : ProgressDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton2(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] ProgressDialog::set_button2_message(
  self : ProgressDialog,
  text : T0,
  msg : T1,
) -> Unit {
  self.as_alert_dialog().set_button2_message(text, msg)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setButton3(java.lang.CharSequence,%20android.os.Message)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidOs.IsMessage] ProgressDialog::set_button3_message(
  self : ProgressDialog,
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
] ProgressDialog::set_button(
  self : ProgressDialog,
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
] ProgressDialog::set_button2(
  self : ProgressDialog,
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
] ProgressDialog::set_button3(
  self : ProgressDialog,
  text : T0,
  listener : T1,
) -> Unit {
  self.as_alert_dialog().set_button3(text, listener)
}

///|
/// Set resId to 0 if you don't want an icon.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(int)>
pub fn ProgressDialog::set_icon_int(
  self : ProgressDialog,
  res_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_int(res_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ProgressDialog::set_icon(
  self : ProgressDialog,
  icon : T,
) -> Unit {
  self.as_alert_dialog().set_icon(icon)
}

///|
/// Set an icon as supplied by a theme attribute.
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setIconAttribute(int)>
pub fn ProgressDialog::set_icon_attribute(
  self : ProgressDialog,
  attr_id : Int32,
) -> Unit {
  self.as_alert_dialog().set_icon_attribute(attr_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#setInverseBackgroundForced(boolean)>
pub fn ProgressDialog::set_inverse_background_forced(
  self : ProgressDialog,
  force_inverse_background : Bool,
) -> Unit {
  self.as_alert_dialog().set_inverse_background_forced(force_inverse_background)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::on_key_down(
  self : ProgressDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_down(key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/AlertDialog#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::on_key_up(
  self : ProgressDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_alert_dialog().on_key_up(key_code, event)
}

///|
/// Cancels the dialog, invoking the `OnCancelListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#cancel()>
pub fn ProgressDialog::cancel(self : ProgressDialog) -> Unit {
  self.as_dialog_interface().cancel()
}

///|
/// Dismisses the dialog, invoking the `OnDismissListener`.
/// Docs: <https://developer.android.com/reference/android/content/DialogInterface#dismiss()>
pub fn ProgressDialog::dismiss(self : ProgressDialog) -> Unit {
  self.as_dialog_interface().dismiss()
}

///|
/// Retrieve the Context this Dialog is running in.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getContext()>
pub fn ProgressDialog::context(
  self : ProgressDialog,
) -> @AndroidContent.Context {
  self.as_dialog().context()
}

///|
/// Retrieve the `ActionBar` attached to this dialog, if present.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getActionBar()>
pub fn ProgressDialog::action_bar(self : ProgressDialog) -> ActionBar? {
  self.as_dialog().action_bar()
}

///|
/// Sets the Activity that owns this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOwnerActivity(android.app.Activity)>
pub fn[T : IsActivity] ProgressDialog::set_owner_activity(
  self : ProgressDialog,
  activity : T,
) -> Unit {
  self.as_dialog().set_owner_activity(activity)
}

///|
/// Returns the Activity that owns this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOwnerActivity()>
pub fn ProgressDialog::owner_activity(self : ProgressDialog) -> Activity? {
  self.as_dialog().owner_activity()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#isShowing()>
pub fn ProgressDialog::is_showing(self : ProgressDialog) -> Bool {
  self.as_dialog().is_showing()
}

///|
/// Forces immediate creation of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#create()>
pub fn ProgressDialog::create(self : ProgressDialog) -> Unit {
  self.as_dialog().create()
}

///|
/// Start the dialog and display it on screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#show()>
pub fn ProgressDialog::show(self : ProgressDialog) -> Unit {
  self.as_dialog().show()
}

///|
/// Hide the dialog, but do not dismiss it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#hide()>
pub fn ProgressDialog::hide(self : ProgressDialog) -> Unit {
  self.as_dialog().hide()
}

///|
/// Saves the state of the dialog into a bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSaveInstanceState()>
pub fn ProgressDialog::on_save_instance_state(
  self : ProgressDialog,
) -> @AndroidOs.Bundle {
  self.as_dialog().on_save_instance_state()
}

///|
/// Restore the state of the dialog from a previously saved bundle.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onRestoreInstanceState(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ProgressDialog::on_restore_instance_state(
  self : ProgressDialog,
  saved_instance_state : T,
) -> Unit {
  self.as_dialog().on_restore_instance_state(saved_instance_state)
}

///|
/// Retrieve the current Window for the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getWindow()>
pub fn ProgressDialog::window(self : ProgressDialog) -> @AndroidView.Window? {
  self.as_dialog().window()
}

///|
/// Call `android.view.Window#getCurrentFocus` on the Window if this Activity to return the currently focused view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getCurrentFocus()>
pub fn ProgressDialog::current_focus(
  self : ProgressDialog,
) -> @AndroidView.View? {
  self.as_dialog().current_focus()
}

///|
/// Finds the first descendant view with the given ID or `null` if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet been fully created (for
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/app/Dialog#findViewById(int)>
pub fn ProgressDialog::find_view_by_id(
  self : ProgressDialog,
  id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID or throws an IllegalArgumentException if the ID is invalid (< 0), there is no matching view in the hierarchy, or the dialog has not yet
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requireViewById(int)>
pub fn ProgressDialog::require_view_by_id(
  self : ProgressDialog,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_dialog().require_view_by_id(id)
}

///|
/// Set the screen content from a layout resource.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(int)>
pub fn ProgressDialog::set_content_view_int(
  self : ProgressDialog,
  layout_res_id : Int32,
) -> Unit {
  self.as_dialog().set_content_view_int(layout_res_id)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::set_content_view(
  self : ProgressDialog,
  view : T,
) -> Unit {
  self.as_dialog().set_content_view(view)
}

///|
/// Set the screen content to an explicit view.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ProgressDialog::set_content_view_layout_params(
  self : ProgressDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().set_content_view_layout_params(view, params)
}

///|
/// Add an additional content view to the screen.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#addContentView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] ProgressDialog::add_content_view(
  self : ProgressDialog,
  view : T0,
  params : T1?,
) -> Unit {
  self.as_dialog().add_content_view(view, params)
}

///|
/// Set the title text for this dialog's window.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setTitle(int)>
pub fn ProgressDialog::set_title_int(
  self : ProgressDialog,
  title_id : Int32,
) -> Unit {
  self.as_dialog().set_title_int(title_id)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::on_key_long_press(
  self : ProgressDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::on_key_multiple(
  self : ProgressDialog,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called when the dialog has detected the user's press of the back key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onBackPressed()>
pub fn ProgressDialog::on_back_pressed(self : ProgressDialog) -> Unit {
  self.as_dialog().on_back_pressed()
}

///|
/// Called when a key shortcut event is not handled by any of the views in the Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::on_key_shortcut(
  self : ProgressDialog,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_dialog().on_key_shortcut(key_code, event)
}

///|
/// Called when a touch screen event was not handled by any of the views under it.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::on_touch_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_touch_event(event)
}

///|
/// Called when the trackball was moved and not handled by any of the views inside of the activity.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::on_trackball_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_trackball_event(event)
}

///|
/// Called when a generic motion event was not handled by any of the views inside of the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::on_generic_motion_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().on_generic_motion_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowAttributesChanged(android.view.WindowManager.LayoutParams)>
pub fn[T : @AndroidView.IsWindowManager_LayoutParams] ProgressDialog::on_window_attributes_changed(
  self : ProgressDialog,
  params : T,
) -> Unit {
  self.as_dialog().on_window_attributes_changed(params)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContentChanged()>
pub fn ProgressDialog::on_content_changed(self : ProgressDialog) -> Unit {
  self.as_dialog().on_content_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowFocusChanged(boolean)>
pub fn ProgressDialog::on_window_focus_changed(
  self : ProgressDialog,
  has_focus : Bool,
) -> Unit {
  self.as_dialog().on_window_focus_changed(has_focus)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onAttachedToWindow()>
pub fn ProgressDialog::on_attached_to_window(self : ProgressDialog) -> Unit {
  self.as_dialog().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onDetachedFromWindow()>
pub fn ProgressDialog::on_detached_from_window(self : ProgressDialog) -> Unit {
  self.as_dialog().on_detached_from_window()
}

///|
/// Called to process key events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::dispatch_key_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_event(event)
}

///|
/// Called to process a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] ProgressDialog::dispatch_key_shortcut_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_key_shortcut_event(event)
}

///|
/// Called to process touch screen events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::dispatch_touch_event(
  self : ProgressDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_touch_event(ev)
}

///|
/// Called to process trackball events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::dispatch_trackball_event(
  self : ProgressDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_trackball_event(ev)
}

///|
/// Called to process generic motion events.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] ProgressDialog::dispatch_generic_motion_event(
  self : ProgressDialog,
  ev : T,
) -> Bool {
  self.as_dialog().dispatch_generic_motion_event(ev)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#dispatchPopulateAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] ProgressDialog::dispatch_populate_accessibility_event(
  self : ProgressDialog,
  event : T,
) -> Bool {
  self.as_dialog().dispatch_populate_accessibility_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelView(int)>
pub fn ProgressDialog::on_create_panel_view(
  self : ProgressDialog,
  feature_id : Int32,
) -> @AndroidView.View? {
  self.as_dialog().on_create_panel_view(feature_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreatePanelMenu(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_create_panel_menu(
  self : ProgressDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_panel_menu(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPreparePanel(int,%20android.view.View,%20android.view.Menu)>
pub fn[T1 : @AndroidView.IsView, T2 : @AndroidView.IsMenu] ProgressDialog::on_prepare_panel(
  self : ProgressDialog,
  feature_id : Int32,
  view : T1?,
  menu : T2,
) -> Bool {
  self.as_dialog().on_prepare_panel(feature_id, view, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuOpened(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_menu_opened(
  self : ProgressDialog,
  feature_id : Int32,
  menu : T,
) -> Bool {
  self.as_dialog().on_menu_opened(feature_id, menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onMenuItemSelected(int,%20android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ProgressDialog::on_menu_item_selected(
  self : ProgressDialog,
  feature_id : Int32,
  item : T,
) -> Bool {
  self.as_dialog().on_menu_item_selected(feature_id, item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPanelClosed(int,%20android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_panel_closed(
  self : ProgressDialog,
  feature_id : Int32,
  menu : T,
) -> Unit {
  self.as_dialog().on_panel_closed(feature_id, menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onCreateOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_create_options_menu(
  self : ProgressDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_create_options_menu(menu)
}

///|
/// It is usually safe to proxy this call to the owner activity's `Activity#onPrepareOptionsMenu(Menu)` if the client desires the same menu for this Dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onPrepareOptionsMenu(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_prepare_options_menu(
  self : ProgressDialog,
  menu : T,
) -> Bool {
  self.as_dialog().on_prepare_options_menu(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ProgressDialog::on_options_item_selected(
  self : ProgressDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_options_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onOptionsMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_options_menu_closed(
  self : ProgressDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_options_menu_closed(menu)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openOptionsMenu()>
pub fn ProgressDialog::open_options_menu(self : ProgressDialog) -> Unit {
  self.as_dialog().open_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#closeOptionsMenu()>
pub fn ProgressDialog::close_options_menu(self : ProgressDialog) -> Unit {
  self.as_dialog().close_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#invalidateOptionsMenu()>
pub fn ProgressDialog::invalidate_options_menu(self : ProgressDialog) -> Unit {
  self.as_dialog().invalidate_options_menu()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[
  T0 : @AndroidView.IsContextMenu,
  T1 : @AndroidView.IsView,
  T2 : @AndroidView.IsContextMenu_ContextMenuInfo,
] ProgressDialog::on_create_context_menu(
  self : ProgressDialog,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  self.as_dialog().on_create_context_menu(menu, v, menu_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#registerForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::register_for_context_menu(
  self : ProgressDialog,
  view : T,
) -> Unit {
  self.as_dialog().register_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#unregisterForContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::unregister_for_context_menu(
  self : ProgressDialog,
  view : T,
) -> Unit {
  self.as_dialog().unregister_for_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#openContextMenu(android.view.View)>
pub fn[T : @AndroidView.IsView] ProgressDialog::open_context_menu(
  self : ProgressDialog,
  view : T,
) -> Unit {
  self.as_dialog().open_context_menu(view)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ProgressDialog::on_context_item_selected(
  self : ProgressDialog,
  item : T,
) -> Bool {
  self.as_dialog().on_context_item_selected(item)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onContextMenuClosed(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] ProgressDialog::on_context_menu_closed(
  self : ProgressDialog,
  menu : T,
) -> Unit {
  self.as_dialog().on_context_menu_closed(menu)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested(android.view.SearchEvent)>
pub fn[T : @AndroidView.IsSearchEvent] ProgressDialog::on_search_requested_search_event(
  self : ProgressDialog,
  search_event : T,
) -> Bool {
  self.as_dialog().on_search_requested_search_event(search_event)
}

///|
/// This hook is called when the user signals the desire to start a search.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onSearchRequested()>
pub fn ProgressDialog::on_search_requested(self : ProgressDialog) -> Bool {
  self.as_dialog().on_search_requested()
}

///|
/// During the onSearchRequested() callbacks, this function will return the `SearchEvent` that triggered the callback, if it exists.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getSearchEvent()>
pub fn ProgressDialog::search_event(
  self : ProgressDialog,
) -> @AndroidView.SearchEvent? {
  self.as_dialog().search_event()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] ProgressDialog::on_window_starting_action_mode(
  self : ProgressDialog,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode(callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onWindowStartingActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] ProgressDialog::on_window_starting_action_mode_int(
  self : ProgressDialog,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_dialog().on_window_starting_action_mode_int(callback, type_)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeStarted(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeStarted(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ProgressDialog::on_action_mode_started(
  self : ProgressDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_started(mode)
}

///|
/// Note that if you override this method you should always call through to the superclass implementation by calling super.onActionModeFinished(mode).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#onActionModeFinished(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] ProgressDialog::on_action_mode_finished(
  self : ProgressDialog,
  mode : T,
) -> Unit {
  self.as_dialog().on_action_mode_finished(mode)
}

///|
/// Request that key events come to this dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#takeKeyEvents(boolean)>
pub fn ProgressDialog::take_key_events(
  self : ProgressDialog,
  get : Bool,
) -> Unit {
  self.as_dialog().take_key_events(get)
}

///|
/// Enable extended window features.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#requestWindowFeature(int)>
pub fn ProgressDialog::request_window_feature(
  self : ProgressDialog,
  feature_id : Int32,
) -> Bool {
  self.as_dialog().request_window_feature(feature_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableResource`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableResource(int,%20int)>
pub fn ProgressDialog::set_feature_drawable_resource(
  self : ProgressDialog,
  feature_id : Int32,
  res_id : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_resource(feature_id, res_id)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableUri`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableUri(int,%20android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ProgressDialog::set_feature_drawable_uri(
  self : ProgressDialog,
  feature_id : Int32,
  uri : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable_uri(feature_id, uri)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawable(int, Drawable)`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawable(int,%20android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ProgressDialog::set_feature_drawable(
  self : ProgressDialog,
  feature_id : Int32,
  drawable : T?,
) -> Unit {
  self.as_dialog().set_feature_drawable(feature_id, drawable)
}

///|
/// Convenience for calling `android.view.Window#setFeatureDrawableAlpha`.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setFeatureDrawableAlpha(int,%20int)>
pub fn ProgressDialog::set_feature_drawable_alpha(
  self : ProgressDialog,
  feature_id : Int32,
  alpha : Int32,
) -> Unit {
  self.as_dialog().set_feature_drawable_alpha(feature_id, alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getLayoutInflater()>
pub fn ProgressDialog::layout_inflater(
  self : ProgressDialog,
) -> @AndroidView.LayoutInflater {
  self.as_dialog().layout_inflater()
}

///|
/// Sets whether this dialog is cancelable with the `KeyEvent#KEYCODE_BACK BACK` key.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelable(boolean)>
pub fn ProgressDialog::set_cancelable(
  self : ProgressDialog,
  flag : Bool,
) -> Unit {
  self.as_dialog().set_cancelable(flag)
}

///|
/// Sets whether this dialog is canceled when touched outside the window's bounds.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCanceledOnTouchOutside(boolean)>
pub fn ProgressDialog::set_canceled_on_touch_outside(
  self : ProgressDialog,
  cancel : Bool,
) -> Unit {
  self.as_dialog().set_canceled_on_touch_outside(cancel)
}

///|
/// Set a listener to be invoked when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] ProgressDialog::set_on_cancel_listener(
  self : ProgressDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_cancel_listener(listener)
}

///|
/// Set a message to be sent when the dialog is canceled.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setCancelMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] ProgressDialog::set_cancel_message(
  self : ProgressDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_cancel_message(msg)
}

///|
/// Set a listener to be invoked when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] ProgressDialog::set_on_dismiss_listener(
  self : ProgressDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_dismiss_listener(listener)
}

///|
/// Sets a listener to be invoked when the dialog is shown.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnShowListener(android.content.DialogInterface.OnShowListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnShowListener] ProgressDialog::set_on_show_listener(
  self : ProgressDialog,
  listener : T?,
) -> Unit {
  self.as_dialog().set_on_show_listener(listener)
}

///|
/// Set a message to be sent when the dialog is dismissed.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setDismissMessage(android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] ProgressDialog::set_dismiss_message(
  self : ProgressDialog,
  msg : T?,
) -> Unit {
  self.as_dialog().set_dismiss_message(msg)
}

///|
/// By default, this will use the owner Activity's suggested stream type.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setVolumeControlStream(int)>
pub fn ProgressDialog::set_volume_control_stream(
  self : ProgressDialog,
  stream_type : Int32,
) -> Unit {
  self.as_dialog().set_volume_control_stream(stream_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getVolumeControlStream()>
pub fn ProgressDialog::volume_control_stream(self : ProgressDialog) -> Int32 {
  self.as_dialog().volume_control_stream()
}

///|
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/android/app/Dialog#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] ProgressDialog::set_on_key_listener(
  self : ProgressDialog,
  on_key_listener : T?,
) -> Unit {
  self.as_dialog().set_on_key_listener(on_key_listener)
}

///|
/// Returns the `OnBackInvokedDispatcher` instance associated with the window that this dialog is attached to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Dialog#getOnBackInvokedDispatcher()>
pub fn ProgressDialog::on_back_invoked_dispatcher(
  self : ProgressDialog,
) -> @AndroidWindow.OnBackInvokedDispatcher raise @JniRuntime.JniError {
  self.as_dialog().on_back_invoked_dispatcher()
}

///|
/// Called when Keyboard Shortcuts are requested for the current window.
/// signature: (Ljava/util/List<Landroid/view/KeyboardShortcutGroup;>;Landroid/view/Menu;I)V
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onProvideKeyboardShortcuts(java.util.List,%20android.view.Menu,%20int)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidView.IsMenu] ProgressDialog::on_provide_keyboard_shortcuts(
  self : ProgressDialog,
  data : T0,
  menu : T1?,
  device_id : Int32,
) -> Unit {
  self.as_window_callback().on_provide_keyboard_shortcuts(data, menu, device_id)
}

///|
/// Called when pointer capture is enabled or disabled for the current window.
/// Docs: <https://developer.android.com/reference/android/view/Window.Callback#onPointerCaptureChanged(boolean)>
pub fn ProgressDialog::on_pointer_capture_changed(
  self : ProgressDialog,
  has_capture : Bool,
) -> Unit {
  self.as_window_callback().on_pointer_capture_changed(has_capture)
}
