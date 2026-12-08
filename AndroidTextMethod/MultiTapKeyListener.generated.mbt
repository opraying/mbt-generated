///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener>
/// java: android.text.method.MultiTapKeyListener
pub struct MultiTapKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiTapKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiTapKeyListener with fn from_jobject(
  obj,
) {
  MultiTapKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiTapKeyListener with fn static_class_name() {
  Some(b"android/text/method/MultiTapKeyListener")
}

///|
pub impl Eq for MultiTapKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiTapKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiTapKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiTapKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiTapKeyListener with Eq::{equal, not_equal}

///|
pub extend MultiTapKeyListener with Hash::{hash_combine, hash}

///|
pub extend MultiTapKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiTapKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MultiTapKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiTapKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiTapKeyListener {
  fn as_multi_tap_key_listener(Self) -> MultiTapKeyListener
}

///|
pub impl IsMultiTapKeyListener for MultiTapKeyListener with fn as_multi_tap_key_listener(
  self,
) {
  self
}

///|
pub extend MultiTapKeyListener with IsMultiTapKeyListener::{
  as_multi_tap_key_listener,
}

///|
pub impl @AndroidText.IsNoCopySpan for MultiTapKeyListener with fn as_no_copy_span(
  self,
) {
  @AndroidText.NoCopySpan::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with @AndroidText.IsNoCopySpan::{as_no_copy_span}

///|
pub impl @AndroidText.IsSpanWatcher for MultiTapKeyListener with fn as_span_watcher(
  self,
) {
  @AndroidText.SpanWatcher::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with @AndroidText.IsSpanWatcher::{
  as_span_watcher,
}

///|
pub impl IsBaseKeyListener for MultiTapKeyListener with fn as_base_key_listener(
  self,
) {
  BaseKeyListener::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with IsBaseKeyListener::{as_base_key_listener}

///|
pub impl IsKeyListener for MultiTapKeyListener with fn as_key_listener(self) {
  KeyListener::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with IsKeyListener::{as_key_listener}

///|
pub impl IsMetaKeyKeyListener for MultiTapKeyListener with fn as_meta_key_key_listener(
  self,
) {
  MetaKeyKeyListener::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl @JavaLang.IsObject for MultiTapKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiTapKeyListener with @JavaLang.IsObject::{as_object}

///|
let m_multi_tap_key_listener__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"getInstance", b"(ZLandroid/text/method/TextKeyListener$Capitalize;)Landroid/text/method/MultiTapKeyListener;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#getInstance(boolean,%20android.text.method.TextKeyListener.Capitalize)>
pub fn[T : IsTextKeyListener_Capitalize] MultiTapKeyListener::get_instance(
  autotext : Bool,
  cap : T,
) -> MultiTapKeyListener? {
  let args = m_multi_tap_key_listener__get_instance.borrow_args(2)
  args.set_bool(0, autotext)
  let held1 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(1, held1)
  let value = m_multi_tap_key_listener__get_instance.invoke_static_obj(args)
  m_multi_tap_key_listener__get_instance.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(MultiTapKeyListener::from_jobject(obj))
  }
}

///|
let m_multi_tap_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#getInputType()>
pub fn MultiTapKeyListener::input_type(self : MultiTapKeyListener) -> Int32 {
  let value = m_multi_tap_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_multi_tap_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"<init>", b"(Landroid/text/method/TextKeyListener$Capitalize;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#MultiTapKeyListener(android.text.method.TextKeyListener.Capitalize,%20boolean)>
pub fn[T : IsTextKeyListener_Capitalize] MultiTapKeyListener::new(
  cap : T,
  autotext : Bool,
) -> MultiTapKeyListener {
  let args = m_multi_tap_key_listener__new.borrow_args(2)
  let held0 = cap.as_text_key_listener_capitalize().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, autotext)
  let made = m_multi_tap_key_listener__new.invoke_new(args)
  m_multi_tap_key_listener__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MultiTapKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiTapKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_multi_tap_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] MultiTapKeyListener::on_key_down(
  self : MultiTapKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_multi_tap_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_multi_tap_key_listener__on_key_down.invoke_bool(self.0, args)
  m_multi_tap_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_multi_tap_key_listener__on_span_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"onSpanAdded", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#onSpanAdded(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] MultiTapKeyListener::on_span_added(
  self : MultiTapKeyListener,
  s : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_multi_tap_key_listener__on_span_added.borrow_args(4)
  let held0 = s.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_multi_tap_key_listener__on_span_added.invoke_void(self.0, args)
  m_multi_tap_key_listener__on_span_added.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_multi_tap_key_listener__on_span_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"onSpanChanged", b"(Landroid/text/Spannable;Ljava/lang/Object;IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#onSpanChanged(android.text.Spannable,%20java.lang.Object,%20int,%20int,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] MultiTapKeyListener::on_span_changed(
  self : MultiTapKeyListener,
  buf : T0,
  what : T1,
  s : Int32,
  e : Int32,
  start : Int32,
  stop : Int32,
) -> Unit {
  let args = m_multi_tap_key_listener__on_span_changed.borrow_args(6)
  let held0 = buf.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, s)
  args.set_i32(3, e)
  args.set_i32(4, start)
  args.set_i32(5, stop)
  m_multi_tap_key_listener__on_span_changed.invoke_void(self.0, args)
  m_multi_tap_key_listener__on_span_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_multi_tap_key_listener__on_span_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MultiTapKeyListener", b"onSpanRemoved", b"(Landroid/text/Spannable;Ljava/lang/Object;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MultiTapKeyListener#onSpanRemoved(android.text.Spannable,%20java.lang.Object,%20int,%20int)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @JavaLang.IsObject] MultiTapKeyListener::on_span_removed(
  self : MultiTapKeyListener,
  s : T0,
  what : T1,
  start : Int32,
  end : Int32,
) -> Unit {
  let args = m_multi_tap_key_listener__on_span_removed.borrow_args(4)
  let held0 = s.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  m_multi_tap_key_listener__on_span_removed.invoke_void(self.0, args)
  m_multi_tap_key_listener__on_span_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiTapKeyListener::cast(
  obj : T,
) -> MultiTapKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseKeyListener#backspace(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] MultiTapKeyListener::backspace(
  self : MultiTapKeyListener,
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
] MultiTapKeyListener::forward_delete(
  self : MultiTapKeyListener,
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
] MultiTapKeyListener::on_key_other(
  self : MultiTapKeyListener,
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
] MultiTapKeyListener::on_key_up(
  self : MultiTapKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_key_listener().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] MultiTapKeyListener::clear_meta_key_state(
  self : MultiTapKeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  self.as_key_listener().clear_meta_key_state(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn MultiTapKeyListener::clear_meta_key_state_long_int(
  self : MultiTapKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  self.as_meta_key_key_listener().clear_meta_key_state_long_int(state, which)
}
