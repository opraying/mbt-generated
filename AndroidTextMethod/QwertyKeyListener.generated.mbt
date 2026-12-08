///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener>
/// java: android.text.method.QwertyKeyListener
pub struct QwertyKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for QwertyKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for QwertyKeyListener with fn from_jobject(obj) {
  QwertyKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for QwertyKeyListener with fn static_class_name() {
  Some(b"android/text/method/QwertyKeyListener")
}

///|
pub impl Eq for QwertyKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for QwertyKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for QwertyKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend QwertyKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend QwertyKeyListener with Eq::{equal, not_equal}

///|
pub extend QwertyKeyListener with Hash::{hash_combine, hash}

///|
pub extend QwertyKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for QwertyKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "QwertyKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend QwertyKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsQwertyKeyListener {
  fn as_qwerty_key_listener(Self) -> QwertyKeyListener
}

///|
pub impl IsQwertyKeyListener for QwertyKeyListener with fn as_qwerty_key_listener(
  self,
) {
  self
}

///|
pub extend QwertyKeyListener with IsQwertyKeyListener::{as_qwerty_key_listener}

///|
pub impl IsBaseKeyListener for QwertyKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend QwertyKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for QwertyKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend QwertyKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for QwertyKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend QwertyKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl @JavaLang.IsObject for QwertyKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend QwertyKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_qwerty_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"getInstance", b"(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/QwertyKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#getInstance(boolean,%20android.text.method.TextKeyListener.Capitalize)>
pub fn[T : IsTextKeyListener_Capitalize] QwertyKeyListener::get_instance(
  auto_text : Bool,
  cap : T,
) -> QwertyKeyListener? {
  let args = m_qwerty_key_listener__get_instance.borrow_args(2)
  args.set_bool(0, auto_text)
  let held1 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(1, held1)
  let value = m_qwerty_key_listener__get_instance.invoke_static_obj(args)
  m_qwerty_key_listener__get_instance.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(QwertyKeyListener::from_jobject(obj))
  }
}

///|
let m_qwerty_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#getInputType()>
pub fn QwertyKeyListener::input_type(self : QwertyKeyListener) -> Int32 {
  let value = m_qwerty_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_qwerty_key_listener__instance_for_full_keyboard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"getInstanceForFullKeyboard", b"()Landroid/text/method/QwertyKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#getInstanceForFullKeyboard()>
pub fn QwertyKeyListener::instance_for_full_keyboard() -> QwertyKeyListener? {
  let value = m_qwerty_key_listener__instance_for_full_keyboard.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(QwertyKeyListener::from_jobject(obj))
  }
}

///|
let m_qwerty_key_listener__mark_as_replaced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"markAsReplaced", b"(Landroid/text/Spannable;IILjava/lang/String;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#markAsReplaced(android.text.Spannable,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidText.IsSpannable] QwertyKeyListener::mark_as_replaced(
  content : T,
  start : Int32,
  end : Int32,
  original : String,
) -> Unit {
  let args = m_qwerty_key_listener__mark_as_replaced.borrow_args(4)
  let held0 = content.as_spannable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_string(3, original)
  m_qwerty_key_listener__mark_as_replaced.invoke_static_void(args)
  args.drop_locals()
  m_qwerty_key_listener__mark_as_replaced.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_qwerty_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"<init>", b"(Landroid/text/method/TextKeyListener$Capitalize;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#QwertyKeyListener(android.text.method.TextKeyListener.Capitalize,%20boolean)>
pub fn[T : IsTextKeyListener_Capitalize] QwertyKeyListener::new(
  cap : T,
  auto_text : Bool,
) -> QwertyKeyListener {
  let args = m_qwerty_key_listener__new.borrow_args(2)
  let held0 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, auto_text)
  let made = m_qwerty_key_listener__new.invoke_new(args)
  m_qwerty_key_listener__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => QwertyKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      QwertyKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_qwerty_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/QwertyKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/QwertyKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] QwertyKeyListener::on_key_down(
  self : QwertyKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_qwerty_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_qwerty_key_listener__on_key_down.invoke_bool(self.0, args)
  m_qwerty_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] QwertyKeyListener::cast(
  obj : T,
) -> QwertyKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] QwertyKeyListener::backspace(
  self : QwertyKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_key_listener().backspace(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#forwardDelete(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] QwertyKeyListener::forward_delete(
  self : QwertyKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_key_listener().forward_delete(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#onKeyOther(android.view.View,%20android.text.Editable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T2 : @AndroidView.IsKeyEvent,
] QwertyKeyListener::on_key_other(
  self : QwertyKeyListener,
  view : T0,
  content : T1,
  event : T2,
) -> Bool {
  self.as_base_key_listener().on_key_other(view, content, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] QwertyKeyListener::on_key_up(
  self : QwertyKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] QwertyKeyListener::clear_meta_key_state(
  self : QwertyKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn QwertyKeyListener::clear_meta_key_state_long_int(
  self : QwertyKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
