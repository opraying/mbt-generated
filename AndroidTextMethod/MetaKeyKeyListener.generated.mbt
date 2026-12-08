///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener>
/// java: android.text.method.MetaKeyKeyListener
pub struct MetaKeyKeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MetaKeyKeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MetaKeyKeyListener with fn from_jobject(obj) {
  MetaKeyKeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MetaKeyKeyListener with fn static_class_name() {
  Some(b"android/text/method/MetaKeyKeyListener")
}

///|
pub impl Eq for MetaKeyKeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MetaKeyKeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MetaKeyKeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MetaKeyKeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MetaKeyKeyListener with Eq::{equal, not_equal}

///|
pub extend MetaKeyKeyListener with Hash::{hash_combine, hash}

///|
pub extend MetaKeyKeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MetaKeyKeyListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MetaKeyKeyListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MetaKeyKeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMetaKeyKeyListener {
  fn as_meta_key_key_listener(Self) -> MetaKeyKeyListener
}

///|
pub impl IsMetaKeyKeyListener for MetaKeyKeyListener with fn as_meta_key_key_listener(
  self,
) {
  self
}

///|
pub extend MetaKeyKeyListener with IsMetaKeyKeyListener::{
  as_meta_key_key_listener,
}

///|
pub impl @JavaLang.IsObject for MetaKeyKeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MetaKeyKeyListener with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_ALT_LOCKED>
pub const MetaKeyKeyListener_META_ALT_LOCKED : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_ALT_ON>
pub const MetaKeyKeyListener_META_ALT_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_CAP_LOCKED>
pub const MetaKeyKeyListener_META_CAP_LOCKED : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_SHIFT_ON>
pub const MetaKeyKeyListener_META_SHIFT_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_SYM_LOCKED>
pub const MetaKeyKeyListener_META_SYM_LOCKED : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#META_SYM_ON>
pub const MetaKeyKeyListener_META_SYM_ON : Int32 = 4

///|
let m_meta_key_key_listener__adjust_meta_after_keypress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"adjustMetaAfterKeypress", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#adjustMetaAfterKeypress(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] MetaKeyKeyListener::adjust_meta_after_keypress(
  content : T,
) -> Unit {
  m_meta_key_key_listener__adjust_meta_after_keypress.invoke_static_void_obj(
    content.as_spannable().as_jobject(),
  )
}

///|
let m_meta_key_key_listener__adjust_meta_after_keypress_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"adjustMetaAfterKeypress", b"(J)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#adjustMetaAfterKeypress(long)>
pub fn MetaKeyKeyListener::adjust_meta_after_keypress_long(
  state : Int64,
) -> Int64 {
  let args = m_meta_key_key_listener__adjust_meta_after_keypress_long.borrow_args(
    1,
  )
  args.set_i64(0, state)
  let value = m_meta_key_key_listener__adjust_meta_after_keypress_long.invoke_static_i64(
    args,
  )
  m_meta_key_key_listener__adjust_meta_after_keypress_long.release_args()
  value
}

///|
let m_meta_key_key_listener__clear_meta_key_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"clearMetaKeyState", b"(Landroid/text/Editable;I)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(android.text.Editable,%20int)>
pub fn[T : @AndroidText.IsEditable] MetaKeyKeyListener::clear_meta_key_state(
  content : T,
  states : Int32,
) -> Unit {
  let args = m_meta_key_key_listener__clear_meta_key_state.borrow_args(2)
  let held0 = content.as_editable().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, states)
  m_meta_key_key_listener__clear_meta_key_state.invoke_static_void(args)
  m_meta_key_key_listener__clear_meta_key_state.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_meta_key_key_listener__clear_meta_key_state_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"clearMetaKeyState", b"(JI)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(long,%20int)>
pub fn MetaKeyKeyListener::clear_meta_key_state_long_int(
  self : MetaKeyKeyListener,
  state : Int64,
  which : Int32,
) -> Int64 {
  let args = m_meta_key_key_listener__clear_meta_key_state_long_int.borrow_args(
    2,
  )
  args.set_i64(0, state)
  args.set_i32(1, which)
  let value = m_meta_key_key_listener__clear_meta_key_state_long_int.invoke_i64(
    self.0,
    args,
  )
  m_meta_key_key_listener__clear_meta_key_state_long_int.release_args()
  value
}

///|
let m_meta_key_key_listener__clear_meta_key_state_view_editable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"clearMetaKeyState", b"(Landroid/view/View;Landroid/text/Editable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] MetaKeyKeyListener::clear_meta_key_state_view_editable_int(
  self : MetaKeyKeyListener,
  view : T0,
  content : T1,
  states : Int32,
) -> Unit {
  let args = m_meta_key_key_listener__clear_meta_key_state_view_editable_int.borrow_args(
    3,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, states)
  m_meta_key_key_listener__clear_meta_key_state_view_editable_int.invoke_void(
    self.0,
    args,
  )
  m_meta_key_key_listener__clear_meta_key_state_view_editable_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_meta_key_key_listener__get_meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(Ljava/lang/CharSequence;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MetaKeyKeyListener::get_meta_state(
  text : T,
) -> Int32 {
  let value = m_meta_key_key_listener__get_meta_state.invoke_static_i32_obj(
    text.to_char_sequence(),
  )
  value
}

///|
let m_meta_key_key_listener__get_meta_state_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(Ljava/lang/CharSequence;I)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] MetaKeyKeyListener::get_meta_state_int(
  text : T,
  meta : Int32,
) -> Int32 {
  let args = m_meta_key_key_listener__get_meta_state_int.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, meta)
  let value = m_meta_key_key_listener__get_meta_state_int.invoke_static_i32(
    args,
  )
  m_meta_key_key_listener__get_meta_state_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_meta_key_key_listener__get_meta_state_int_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(Ljava/lang/CharSequence;ILandroid/view/KeyEvent;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(java.lang.CharSequence,%20int,%20android.view.KeyEvent)>
pub fn[T0 : @JavaLang.ToCharSequence, T2 : @AndroidView.IsKeyEvent] MetaKeyKeyListener::get_meta_state_int_key_event(
  text : T0,
  meta : Int32,
  event : T2,
) -> Int32 {
  let args = m_meta_key_key_listener__get_meta_state_int_key_event.borrow_args(
    3,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, meta)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_meta_key_key_listener__get_meta_state_int_key_event.invoke_static_i32(
    args,
  )
  m_meta_key_key_listener__get_meta_state_int_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_meta_key_key_listener__get_meta_state_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(Ljava/lang/CharSequence;Landroid/view/KeyEvent;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(java.lang.CharSequence,%20android.view.KeyEvent)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidView.IsKeyEvent] MetaKeyKeyListener::get_meta_state_key_event(
  text : T0,
  event : T1,
) -> Int32 {
  let args = m_meta_key_key_listener__get_meta_state_key_event.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_meta_key_key_listener__get_meta_state_key_event.invoke_static_i32(
    args,
  )
  m_meta_key_key_listener__get_meta_state_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_meta_key_key_listener__get_meta_state_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(J)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(long)>
pub fn MetaKeyKeyListener::get_meta_state_long(state : Int64) -> Int32 {
  let args = m_meta_key_key_listener__get_meta_state_long.borrow_args(1)
  args.set_i64(0, state)
  let value = m_meta_key_key_listener__get_meta_state_long.invoke_static_i32(
    args,
  )
  m_meta_key_key_listener__get_meta_state_long.release_args()
  value
}

///|
let m_meta_key_key_listener__get_meta_state_long_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"getMetaState", b"(JI)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#getMetaState(long,%20int)>
pub fn MetaKeyKeyListener::get_meta_state_long_int(
  state : Int64,
  meta : Int32,
) -> Int32 {
  let args = m_meta_key_key_listener__get_meta_state_long_int.borrow_args(2)
  args.set_i64(0, state)
  args.set_i32(1, meta)
  let value = m_meta_key_key_listener__get_meta_state_long_int.invoke_static_i32(
    args,
  )
  m_meta_key_key_listener__get_meta_state_long_int.release_args()
  value
}

///|
let m_meta_key_key_listener__handle_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"handleKeyDown", b"(JILandroid/view/KeyEvent;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#handleKeyDown(long,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MetaKeyKeyListener::handle_key_down(
  state : Int64,
  key_code : Int32,
  event : T,
) -> Int64 {
  let args = m_meta_key_key_listener__handle_key_down.borrow_args(3)
  args.set_i64(0, state)
  args.set_i32(1, key_code)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_meta_key_key_listener__handle_key_down.invoke_static_i64(args)
  m_meta_key_key_listener__handle_key_down.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_meta_key_key_listener__handle_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"handleKeyUp", b"(JILandroid/view/KeyEvent;)J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#handleKeyUp(long,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MetaKeyKeyListener::handle_key_up(
  state : Int64,
  key_code : Int32,
  event : T,
) -> Int64 {
  let args = m_meta_key_key_listener__handle_key_up.borrow_args(3)
  args.set_i64(0, state)
  args.set_i32(1, key_code)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_meta_key_key_listener__handle_key_up.invoke_static_i64(args)
  m_meta_key_key_listener__handle_key_up.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_meta_key_key_listener__is_meta_tracker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"isMetaTracker", b"(Ljava/lang/CharSequence;Ljava/lang/Object;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#isMetaTracker(java.lang.CharSequence,%20java.lang.Object)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsObject] MetaKeyKeyListener::is_meta_tracker(
  text : T0,
  what : T1,
) -> Bool {
  let args = m_meta_key_key_listener__is_meta_tracker.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_meta_key_key_listener__is_meta_tracker.invoke_static_bool(args)
  m_meta_key_key_listener__is_meta_tracker.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_meta_key_key_listener__is_selecting_meta_tracker : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"isSelectingMetaTracker", b"(Ljava/lang/CharSequence;Ljava/lang/Object;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#isSelectingMetaTracker(java.lang.CharSequence,%20java.lang.Object)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.IsObject] MetaKeyKeyListener::is_selecting_meta_tracker(
  text : T0,
  what : T1,
) -> Bool {
  let args = m_meta_key_key_listener__is_selecting_meta_tracker.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = what.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_meta_key_key_listener__is_selecting_meta_tracker.invoke_static_bool(
    args,
  )
  m_meta_key_key_listener__is_selecting_meta_tracker.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_meta_key_key_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#MetaKeyKeyListener()>
pub fn MetaKeyKeyListener::new() -> MetaKeyKeyListener {
  let made = m_meta_key_key_listener__new.invoke_new_0()
  match made {
    Some(obj) => MetaKeyKeyListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MetaKeyKeyListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_meta_key_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] MetaKeyKeyListener::on_key_down(
  self : MetaKeyKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_meta_key_key_listener__on_key_down.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_meta_key_key_listener__on_key_down.invoke_bool(self.0, args)
  m_meta_key_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_meta_key_key_listener__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"onKeyUp", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] MetaKeyKeyListener::on_key_up(
  self : MetaKeyKeyListener,
  view : T0,
  content : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_meta_key_key_listener__on_key_up.borrow_args(4)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = content.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_meta_key_key_listener__on_key_up.invoke_bool(self.0, args)
  m_meta_key_key_listener__on_key_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_meta_key_key_listener__reset_locked_meta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"resetLockedMeta", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#resetLockedMeta(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] MetaKeyKeyListener::reset_locked_meta(
  content : T,
) -> Unit {
  m_meta_key_key_listener__reset_locked_meta.invoke_static_void_obj(
    content.as_spannable().as_jobject(),
  )
}

///|
let m_meta_key_key_listener__reset_locked_meta_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"resetLockedMeta", b"(J)J", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#resetLockedMeta(long)>
pub fn MetaKeyKeyListener::reset_locked_meta_long(state : Int64) -> Int64 {
  let args = m_meta_key_key_listener__reset_locked_meta_long.borrow_args(1)
  args.set_i64(0, state)
  let value = m_meta_key_key_listener__reset_locked_meta_long.invoke_static_i64(
    args,
  )
  m_meta_key_key_listener__reset_locked_meta_long.release_args()
  value
}

///|
let m_meta_key_key_listener__reset_meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MetaKeyKeyListener", b"resetMetaState", b"(Landroid/text/Spannable;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MetaKeyKeyListener#resetMetaState(android.text.Spannable)>
pub fn[T : @AndroidText.IsSpannable] MetaKeyKeyListener::reset_meta_state(
  text : T,
) -> Unit {
  m_meta_key_key_listener__reset_meta_state.invoke_static_void_obj(
    text.as_spannable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MetaKeyKeyListener::cast(
  obj : T,
) -> MetaKeyKeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}
