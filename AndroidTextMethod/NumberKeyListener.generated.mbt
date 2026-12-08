///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener>
/// java: android.text.method.NumberKeyListener
pub struct NumberKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberKeyListener with fn from_jobject(obj) {
  NumberKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberKeyListener with fn static_class_name() {
  Some(b"android/text/method/NumberKeyListener")
}

///|
pub impl Eq for NumberKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberKeyListener with Eq::{equal, not_equal}

///|
pub extend NumberKeyListener with Hash::{hash_combine, hash}

///|
pub extend NumberKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberKeyListener {
  fn as_number_key_listener(Self) -> NumberKeyListener
}

///|
pub impl IsNumberKeyListener for NumberKeyListener with fn as_number_key_listener(
  self,
) {
  self
}

///|
pub extend NumberKeyListener with IsNumberKeyListener::{as_number_key_listener}

///|
pub impl @AndroidText.IsInputFilter for NumberKeyListener with fn as_input_filter(
  self,
) {
  @AndroidText.InputFilter::from_jobject(self.0)
}

///|
pub extend NumberKeyListener with @AndroidText.IsInputFilter::{as_input_filter}

///|
pub impl IsBaseKeyListener for NumberKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend NumberKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for NumberKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend NumberKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for NumberKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend NumberKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl @JavaLang.IsObject for NumberKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_number_key_listener__accepted_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"getAcceptedChars", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#getAcceptedChars()>
pub fn NumberKeyListener::accepted_chars(
  self : NumberKeyListener,
) -> @JniRuntime.JCharArray {
  let value = m_number_key_listener__accepted_chars.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JCharArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JCharArray::from_jobject(obj)
  }
}

///|
let m_number_key_listener__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : @AndroidText.IsSpanned] NumberKeyListener::filter(
  self : NumberKeyListener,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_number_key_listener__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_number_key_listener__filter.invoke_obj(self.0, args)
  m_number_key_listener__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_number_key_listener__lookup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"lookup", b"(Landroid/view/KeyEvent;Landroid/text/Spannable;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#lookup(android.view.KeyEvent,%20android.text.Spannable)>
pub fn[T0 : @AndroidView.IsKeyEvent, T1 : @AndroidText.IsSpannable] NumberKeyListener::lookup(
  self : NumberKeyListener,
  event : T0,
  content : T1,
) -> Int32 {
  let args = m_number_key_listener__lookup.borrow_args(2)
  let held0 = event.as_key_event().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_number_key_listener__lookup.invoke_i32(self.0, args)
  m_number_key_listener__lookup.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_number_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#NumberKeyListener()>
pub fn NumberKeyListener::new() -> NumberKeyListener {
  let made = m_number_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => NumberKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NumberKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_number_key_listener__ok : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"ok", b"([CC)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#ok(char[],%20char)>
pub fn NumberKeyListener::ok(
  accept : @JniRuntime.JCharArray,
  c : UInt16,
) -> Bool {
  let args = m_number_key_listener__ok.borrow_args(2)
  let held0 = accept.as_jobject()
  args.set_obj(0, held0)
  args.set_u16(1, c)
  let value = m_number_key_listener__ok.invoke_static_bool(args)
  m_number_key_listener__ok.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_number_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/NumberKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/NumberKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] NumberKeyListener::on_key_down(
  self : NumberKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_number_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_number_key_listener__on_key_down.invoke_bool(self.0, args)
  m_number_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberKeyListener::cast(
  obj : T,
) -> NumberKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] NumberKeyListener::backspace(
  self : NumberKeyListener,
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
] NumberKeyListener::forward_delete(
  self : NumberKeyListener,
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
] NumberKeyListener::on_key_other(
  self : NumberKeyListener,
  view : T0,
  content : T1,
  event : T2,
) -> Bool {
  self.as_base_key_listener().on_key_other(view, content, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#getInputType()>
pub fn NumberKeyListener::input_type(self : NumberKeyListener) -> Int32 {
  self.as_key_listener().input_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] NumberKeyListener::on_key_up(
  self : NumberKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] NumberKeyListener::clear_meta_key_state(
  self : NumberKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn NumberKeyListener::clear_meta_key_state_long_int(
  self : NumberKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
