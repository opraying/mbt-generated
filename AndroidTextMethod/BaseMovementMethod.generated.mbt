///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod>
/// java: android.text.method.BaseMovementMethod
pub struct BaseMovementMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaseMovementMethod with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaseMovementMethod with fn from_jobject(obj) {
  BaseMovementMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaseMovementMethod with fn static_class_name() {
  Some(b"android/text/method/BaseMovementMethod")
}

///|
pub impl Eq for BaseMovementMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaseMovementMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaseMovementMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaseMovementMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaseMovementMethod with Eq::{equal, not_equal}

///|
pub extend BaseMovementMethod with Hash::{hash_combine, hash}

///|
pub extend BaseMovementMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for BaseMovementMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaseMovementMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaseMovementMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaseMovementMethod {
  fn as_base_movement_method(Self) -> BaseMovementMethod
}

///|
pub impl IsBaseMovementMethod for BaseMovementMethod with fn as_base_movement_method(
  self,
) {
  self
}

///|
pub extend BaseMovementMethod with IsBaseMovementMethod::{
  as_base_movement_method,
}

///|
pub impl IsMovementMethod for BaseMovementMethod with fn as_movement_method(
  self,
) {
  MovementMethod::from_jobject(self.0)
}

///|
pub extend BaseMovementMethod with IsMovementMethod::{as_movement_method}

///|
pub impl @JavaLang.IsObject for BaseMovementMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BaseMovementMethod with @JavaLang.IsObject::{as_object}

///|
let m_base_movement_method__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"bottom", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#bottom(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::bottom(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__bottom.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__bottom.invoke_bool(self.0, args)
  m_base_movement_method__bottom.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__can_select_arbitrarily : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"canSelectArbitrarily", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#canSelectArbitrarily()>
pub fn BaseMovementMethod::can_select_arbitrarily(
  self : BaseMovementMethod,
) -> Bool {
  let value = m_base_movement_method__can_select_arbitrarily.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_base_movement_method__down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"down", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#down(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::down(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__down.invoke_bool(self.0, args)
  m_base_movement_method__down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"end", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#end(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::end(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__end.invoke_bool(self.0, args)
  m_base_movement_method__end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__get_movement_meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"getMovementMetaState", b"(Landroid/text/Spannable;Landroid/view/KeyEvent;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#getMovementMetaState(android.text.Spannable,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @AndroidView.IsKeyEvent] BaseMovementMethod::get_movement_meta_state(
  self : BaseMovementMethod,
  buffer : T0,
  event : T1,
) -> Int32 {
  let args = m_base_movement_method__get_movement_meta_state.borrow_args(2)
  let held0 = buffer.as_spannable().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__get_movement_meta_state.invoke_i32(
    self.0,
    args,
  )
  m_base_movement_method__get_movement_meta_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__handle_movement_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"handleMovementKey", b"(Landroid/widget/TextView;Landroid/text/Spannable;IILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#handleMovementKey(android.widget.TextView,%20android.text.Spannable,%20int,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T4 : @AndroidView.IsKeyEvent,
] BaseMovementMethod::handle_movement_key(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
  key_code : Int32,
  movement_meta_state : Int32,
  event : T4,
) -> Bool {
  let args = m_base_movement_method__handle_movement_key.borrow_args(5)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  args.set_i32(3, movement_meta_state)
  let held4 = event.as_key_event().as_jobject()
  args.set_obj(4, held4)
  let value = m_base_movement_method__handle_movement_key.invoke_bool(
    self.0,
    args,
  )
  m_base_movement_method__handle_movement_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_base_movement_method__home : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"home", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#home(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::home(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__home.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__home.invoke_bool(self.0, args)
  m_base_movement_method__home.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"initialize", b"(Landroid/widget/TextView;Landroid/text/Spannable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::initialize(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
) -> Unit {
  m_base_movement_method__initialize.invoke_void_obj_obj(
    self.0,
    widget.as_text_view().as_jobject(),
    text.as_spannable().as_jobject(),
  )
}

///|
let m_base_movement_method__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"left", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#left(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::left(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__left.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__left.invoke_bool(self.0, args)
  m_base_movement_method__left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__line_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"lineEnd", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#lineEnd(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::line_end(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__line_end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__line_end.invoke_bool(self.0, args)
  m_base_movement_method__line_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"lineStart", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#lineStart(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::line_start(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__line_start.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__line_start.invoke_bool(self.0, args)
  m_base_movement_method__line_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#BaseMovementMethod()>
pub fn BaseMovementMethod::new() -> BaseMovementMethod {
  let made = m_base_movement_method__new.invoke_new_0()
  match made {
    Some(obj) => BaseMovementMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BaseMovementMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base_movement_method__next_paragraph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"nextParagraph", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#nextParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::next_paragraph(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_base_movement_method__next_paragraph.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__next_paragraph.invoke_bool(self.0, args)
  m_base_movement_method__next_paragraph.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn BaseMovementMethod::next_paragraph_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_base_movement_method__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onGenericMotionEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onGenericMotionEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] BaseMovementMethod::on_generic_motion_event(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  let args = m_base_movement_method__on_generic_motion_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_movement_method__on_generic_motion_event.invoke_bool(
    self.0,
    args,
  )
  m_base_movement_method__on_generic_motion_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_base_movement_method__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onKeyDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] BaseMovementMethod::on_key_down(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_base_movement_method__on_key_down.borrow_args(4)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_base_movement_method__on_key_down.invoke_bool(self.0, args)
  m_base_movement_method__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_base_movement_method__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onKeyOther", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyOther(android.widget.TextView,%20android.text.Spannable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsKeyEvent,
] BaseMovementMethod::on_key_other(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  let args = m_base_movement_method__on_key_other.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_movement_method__on_key_other.invoke_bool(self.0, args)
  m_base_movement_method__on_key_other.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_base_movement_method__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onKeyUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyUp(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] BaseMovementMethod::on_key_up(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  let args = m_base_movement_method__on_key_up.borrow_args(4)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  let held3 = event.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_base_movement_method__on_key_up.invoke_bool(self.0, args)
  m_base_movement_method__on_key_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_base_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::on_take_focus(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  direction : Int32,
) -> Unit {
  let args = m_base_movement_method__on_take_focus.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  m_base_movement_method__on_take_focus.invoke_void(self.0, args)
  m_base_movement_method__on_take_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_base_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] BaseMovementMethod::on_touch_event(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  let args = m_base_movement_method__on_touch_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_movement_method__on_touch_event.invoke_bool(self.0, args)
  m_base_movement_method__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_base_movement_method__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"onTrackballEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onTrackballEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] BaseMovementMethod::on_trackball_event(
  self : BaseMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  let args = m_base_movement_method__on_trackball_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_base_movement_method__on_trackball_event.invoke_bool(
    self.0,
    args,
  )
  m_base_movement_method__on_trackball_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_base_movement_method__page_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"pageDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#pageDown(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::page_down(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__page_down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__page_down.invoke_bool(self.0, args)
  m_base_movement_method__page_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__page_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"pageUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#pageUp(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::page_up(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__page_up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__page_up.invoke_bool(self.0, args)
  m_base_movement_method__page_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__previous_paragraph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"previousParagraph", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#previousParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::previous_paragraph(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_base_movement_method__previous_paragraph.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__previous_paragraph.invoke_bool(
    self.0,
    args,
  )
  m_base_movement_method__previous_paragraph.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn BaseMovementMethod::previous_paragraph_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_base_movement_method__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"right", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#right(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::right(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__right.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__right.invoke_bool(self.0, args)
  m_base_movement_method__right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"top", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#top(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::top(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__top.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__top.invoke_bool(self.0, args)
  m_base_movement_method__top.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_base_movement_method__up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/BaseMovementMethod", b"up", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#up(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] BaseMovementMethod::up(
  self : BaseMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_base_movement_method__up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_base_movement_method__up.invoke_bool(self.0, args)
  m_base_movement_method__up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BaseMovementMethod::cast(
  obj : T,
) -> BaseMovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}
