///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener>
/// java: android.text.method.DialerKeyListener
pub struct DialerKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DialerKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DialerKeyListener with fn from_jobject(obj) {
  DialerKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DialerKeyListener with fn static_class_name() {
  Some(b"android/text/method/DialerKeyListener")
}

///|
pub impl Eq for DialerKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DialerKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DialerKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DialerKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DialerKeyListener with Eq::{equal, not_equal}

///|
pub extend DialerKeyListener with Hash::{hash_combine, hash}

///|
pub extend DialerKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DialerKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DialerKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DialerKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDialerKeyListener {
  fn as_dialer_key_listener(Self) -> DialerKeyListener
}

///|
pub impl IsDialerKeyListener for DialerKeyListener with fn as_dialer_key_listener(
  self,
) {
  self
}

///|
pub extend DialerKeyListener with IsDialerKeyListener::{as_dialer_key_listener}

///|
pub impl @AndroidText.IsInputFilter for DialerKeyListener with fn as_input_filter(
  self,
) {
  @AndroidText.InputFilter::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with @AndroidText.IsInputFilter::{as_input_filter}

///|
pub impl IsBaseKeyListener for DialerKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for DialerKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for DialerKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl IsNumberKeyListener for DialerKeyListener with fn as_number_key_listener(
  self,
) {
  NumberKeyListener::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with IsNumberKeyListener::{as_number_key_listener}

///|
pub impl @JavaLang.IsObject for DialerKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DialerKeyListener with @JavaLang.IsObject::{as_object}

///|
let f_dialer_key_listener__characters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/method/DialerKeyListener", b"CHARACTERS", b"[C", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#CHARACTERS>
pub fn DialerKeyListener::get_characters() -> @JniRuntime.JCharArray? {
  match f_dialer_key_listener__characters.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_dialer_key_listener__accepted_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DialerKeyListener", b"getAcceptedChars", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#getAcceptedChars()>
pub fn DialerKeyListener::accepted_chars(
  self : DialerKeyListener,
) -> @JniRuntime.JCharArray? {
  let value = m_dialer_key_listener__accepted_chars.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_dialer_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DialerKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#getInputType()>
pub fn DialerKeyListener::input_type(self : DialerKeyListener) -> Int32 {
  let value = m_dialer_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_dialer_key_listener__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DialerKeyListener", b"getInstance", b"()Landroid/text/method/DialerKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#getInstance()>
pub fn DialerKeyListener::instance() -> DialerKeyListener? {
  let value = m_dialer_key_listener__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DialerKeyListener::from_jobject(obj))
  }
}

///|
let m_dialer_key_listener__lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DialerKeyListener", b"lookup", b"(Landroid/view/KeyEvent;Landroid/text/Spannable;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#lookup(android.view.KeyEvent,%20android.text.Spannable)>
pub fn[T0 : @AndroidView.IsKeyEvent, T1 : @AndroidText.IsSpannable] DialerKeyListener::lookup(
  self : DialerKeyListener,
  event : T0,
  content : T1,
) -> Int32 {
  let args = m_dialer_key_listener__lookup.borrow_args(2)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_dialer_key_listener__lookup.invoke_i32(self.0, args)
  m_dialer_key_listener__lookup.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_dialer_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/DialerKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/DialerKeyListener#DialerKeyListener()>
pub fn DialerKeyListener::new() -> DialerKeyListener {
  let made = m_dialer_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => DialerKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DialerKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DialerKeyListener::cast(
  obj : T,
) -> DialerKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidText.IsSpanned] DialerKeyListener::filter(
  self : DialerKeyListener,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  self.as_number_key_listener().filter(source, start, end, dest, dstart, dend)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DialerKeyListener::on_key_down(
  self : DialerKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_number_key_listener().on_key_down(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] DialerKeyListener::backspace(
  self : DialerKeyListener,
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
] DialerKeyListener::forward_delete(
  self : DialerKeyListener,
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
] DialerKeyListener::on_key_other(
  self : DialerKeyListener,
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
] DialerKeyListener::on_key_up(
  self : DialerKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] DialerKeyListener::clear_meta_key_state(
  self : DialerKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn DialerKeyListener::clear_meta_key_state_long_int(
  self : DialerKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
