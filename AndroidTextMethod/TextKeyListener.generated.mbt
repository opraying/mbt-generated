///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener>
/// java: android.text.method.TextKeyListener
pub struct TextKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextKeyListener with fn from_jobject(obj) {
  TextKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextKeyListener with fn static_class_name() {
  Some(b"android/text/method/TextKeyListener")
}

///|
pub impl Eq for TextKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextKeyListener with Eq::{equal, not_equal}

///|
pub extend TextKeyListener with Hash::{hash_combine, hash}

///|
pub extend TextKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TextKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextKeyListener {
  fn as_text_key_listener(Self) -> TextKeyListener
}

///|
pub impl IsTextKeyListener for TextKeyListener with fn as_text_key_listener(
  self,
) {
  self
}

///|
pub extend TextKeyListener with IsTextKeyListener::{as_text_key_listener}

///|
pub impl @AndroidText.IsNoCopySpan for TextKeyListener with fn as_no_copy_span(
  self,
) {
  @AndroidText.NoCopySpan::from_jobject(self.0)
}

///|
pub extend TextKeyListener with @AndroidText.IsNoCopySpan::{as_no_copy_span}

///|
pub impl @AndroidText.IsSpanWatcher for TextKeyListener with fn as_span_watcher(
  self,
) {
  @AndroidText.SpanWatcher::from_jobject(self.0)
}

///|
pub extend TextKeyListener with @AndroidText.IsSpanWatcher::{as_span_watcher}

///|
pub impl IsBaseKeyListener for TextKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend TextKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for TextKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend TextKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for TextKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend TextKeyListener with IsMetaKeyKeyListener::{as_meta_key_key_listener}

///|
pub impl @JavaLang.IsObject for TextKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_text_key_listener__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"clear", b"(Landroid/text/Editable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#clear(android.text.Editable)>
pub fn[T : @AndroidText.IsEditable] TextKeyListener::clear(e : T) -> Unit {
  m_text_key_listener__clear.invoke_static_void_obj(
    e.as_editable().as_jobject(),
  )
}

///|
let m_text_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"getInstance", b"(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/TextKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#getInstance(boolean,%20android.text.method.TextKeyListener.Capitalize)>
pub fn[T : IsTextKeyListener_Capitalize] TextKeyListener::get_instance(
  autotext : Bool,
  cap : T,
) -> TextKeyListener? {
  let args = m_text_key_listener__get_instance.borrow_args(2)
  args.set_bool(0, autotext)
  let held1 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(1, held1)
  let value = m_text_key_listener__get_instance.invoke_static_obj(args)
  m_text_key_listener__get_instance.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(TextKeyListener::from_jobject(obj))
  }
}

///|
let m_text_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#getInputType()>
pub fn TextKeyListener::input_type(self : TextKeyListener) -> Int32 {
  let value = m_text_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_text_key_listener__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"getInstance", b"()Landroid/text/method/TextKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#getInstance()>
pub fn TextKeyListener::instance() -> TextKeyListener? {
  let value = m_text_key_listener__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(TextKeyListener::from_jobject(obj))
  }
}

///|
let m_text_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"<init>", b"(Landroid/text/method/TextKeyListener$Capitalize;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#TextKeyListener(android.text.method.TextKeyListener.Capitalize,%20boolean)>
pub fn[T : IsTextKeyListener_Capitalize] TextKeyListener::new(
  cap : T,
  autotext : Bool,
) -> TextKeyListener {
  let args = m_text_key_listener__new.borrow_args(2)
  let held0 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, autotext)
  let made = m_text_key_listener__new.invoke_new(args)
  m_text_key_listener__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => TextKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TextKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_text_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] TextKeyListener::on_key_down(
  self : TextKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_text_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_text_key_listener__on_key_down.invoke_bool(self.0, args)
  m_text_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_text_key_listener__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onKeyOther", b"(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onKeyOther(android.view.View,%20android.text.Editable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T2 : @AndroidView.IsKeyEvent,
] TextKeyListener::on_key_other(
  self : TextKeyListener,
  view : T0,
  content : T1,
  event : T2,
) -> Bool {
  let args = m_text_key_listener__on_key_other.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_text_key_listener__on_key_other.invoke_bool(self.0, args)
  m_text_key_listener__on_key_other.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_text_key_listener__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onKeyUp", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] TextKeyListener::on_key_up(
  self : TextKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_text_key_listener__on_key_up.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_text_key_listener__on_key_up.invoke_bool(self.0, args)
  m_text_key_listener__on_key_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_text_key_listener__on_span_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onSpanAdded", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onSpanAdded(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] TextKeyListener::on_span_added(
  self : TextKeyListener,
  s : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_text_key_listener__on_span_added.borrow_args(4)
  let held0 = s.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_text_key_listener__on_span_added.invoke_void(self.0, args)
  m_text_key_listener__on_span_added.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_key_listener__on_span_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onSpanChanged", b"(Landroid/text/Spannable;Ljava/lang/Object;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onSpanChanged(android.text.Spannable,%20java.lang.Object,%20int,%20int,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] TextKeyListener::on_span_changed(
  self : TextKeyListener,
  s : T0,
  what : T1,
  start : Int32,
  end : Int32,
  st : Int32,
  en : Int32,
) -> Unit {
  let args = m_text_key_listener__on_span_changed.borrow_args(6)
  let held0 = s.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  args.set_i32(4, st)
  args.set_i32(5, en)
  m_text_key_listener__on_span_changed.invoke_void(self.0, args)
  m_text_key_listener__on_span_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_key_listener__on_span_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"onSpanRemoved", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#onSpanRemoved(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] TextKeyListener::on_span_removed(
  self : TextKeyListener,
  s : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_text_key_listener__on_span_removed.borrow_args(4)
  let held0 = s.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_text_key_listener__on_span_removed.invoke_void(self.0, args)
  m_text_key_listener__on_span_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_key_listener__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"release", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#release()>
pub fn TextKeyListener::release(self : TextKeyListener) -> Unit {
  m_text_key_listener__release.invoke_void_0(self.0)
}

///|
let m_text_key_listener__should_cap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/TextKeyListener", b"shouldCap", b"(Landroid/text/method/TextKeyListener$Capitalize;Ljava/lang/CharSequence;I)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/TextKeyListener#shouldCap(android.text.method.TextKeyListener.Capitalize,%20java.lang.CharSequence,%20int)>
pub fn[T0 : IsTextKeyListener_Capitalize, T1 : @JavaLang.ToCharSequence] TextKeyListener::should_cap(
  cap : T0,
  cs : T1,
  off : Int32,
) -> Bool {
  let args = m_text_key_listener__should_cap.borrow_args(3)
  let held0 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, off)
  let value = m_text_key_listener__should_cap.invoke_static_bool(args)
  m_text_key_listener__should_cap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TextKeyListener::cast(
  obj : T,
) -> TextKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] TextKeyListener::backspace(
  self : TextKeyListener,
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
] TextKeyListener::forward_delete(
  self : TextKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_key_listener().forward_delete(view, content, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] TextKeyListener::clear_meta_key_state(
  self : TextKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn TextKeyListener::clear_meta_key_state_long_int(
  self : TextKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
