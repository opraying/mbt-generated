///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod>
/// java: android.text.method.ArrowKeyMovementMethod
pub struct ArrowKeyMovementMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArrowKeyMovementMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArrowKeyMovementMethod with fn from_jobject(
  obj,
) {
  ArrowKeyMovementMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArrowKeyMovementMethod with fn static_class_name() {
  Some(b"android/text/method/ArrowKeyMovementMethod")
}

///|
pub impl Eq for ArrowKeyMovementMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArrowKeyMovementMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArrowKeyMovementMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrowKeyMovementMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrowKeyMovementMethod with Eq::{equal, not_equal}

///|
pub extend ArrowKeyMovementMethod with Hash::{hash_combine, hash}

///|
pub extend ArrowKeyMovementMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for ArrowKeyMovementMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArrowKeyMovementMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArrowKeyMovementMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrowKeyMovementMethod {
  fn as_arrow_key_movement_method(Self) -> ArrowKeyMovementMethod
}

///|
pub impl IsArrowKeyMovementMethod for ArrowKeyMovementMethod with fn as_arrow_key_movement_method(
  self,
) {
  self
}

///|
pub extend ArrowKeyMovementMethod with IsArrowKeyMovementMethod::{
  as_arrow_key_movement_method,
}

///|
pub impl IsBaseMovementMethod for ArrowKeyMovementMethod with fn as_base_movement_method(
  self,
) {
  BaseMovementMethod::from_jobject(self.0)
}

///|
pub extend ArrowKeyMovementMethod with IsBaseMovementMethod::{
  as_base_movement_method,
}

///|
pub impl IsMovementMethod for ArrowKeyMovementMethod with fn as_movement_method(
  self,
) {
  MovementMethod::from_jobject(self.0)
}

///|
pub extend ArrowKeyMovementMethod with IsMovementMethod::{as_movement_method}

///|
pub impl @JavaLang.IsObject for ArrowKeyMovementMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArrowKeyMovementMethod with @JavaLang.IsObject::{as_object}

///|
let m_arrow_key_movement_method__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"bottom", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#bottom(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::bottom(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__bottom.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__bottom.invoke_bool(self.0, args)
  m_arrow_key_movement_method__bottom.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__can_select_arbitrarily : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"canSelectArbitrarily", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#canSelectArbitrarily()>
pub fn ArrowKeyMovementMethod::can_select_arbitrarily(
  self : ArrowKeyMovementMethod,
) -> Bool {
  let value = m_arrow_key_movement_method__can_select_arbitrarily.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_arrow_key_movement_method__down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"down", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#down(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::down(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__down.invoke_bool(self.0, args)
  m_arrow_key_movement_method__down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"end", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#end(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::end(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__end.invoke_bool(self.0, args)
  m_arrow_key_movement_method__end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__handle_movement_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"handleMovementKey", b"(Landroid/widget/TextView;Landroid/text/Spannable;IILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#handleMovementKey(android.widget.TextView,%20android.text.Spannable,%20int,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T4 : @AndroidView.IsKeyEvent,
] ArrowKeyMovementMethod::handle_movement_key(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
  key_code : Int32,
  movement_meta_state : Int32,
  event : T4,
) -> Bool {
  let args = m_arrow_key_movement_method__handle_movement_key.borrow_args(5)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  args.set_i32(3, movement_meta_state)
  let held4 = event.as_key_event().as_jobject()
  args.set_obj(4, held4)
  let value = m_arrow_key_movement_method__handle_movement_key.invoke_bool(
    self.0,
    args,
  )
  m_arrow_key_movement_method__handle_movement_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_arrow_key_movement_method__home : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"home", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#home(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::home(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__home.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__home.invoke_bool(self.0, args)
  m_arrow_key_movement_method__home.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"initialize", b"(Landroid/widget/TextView;Landroid/text/Spannable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::initialize(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
) -> Unit {
  m_arrow_key_movement_method__initialize.invoke_void_obj_obj(
    self.0,
    widget.as_text_view().as_jobject(),
    text.as_spannable().as_jobject(),
  )
}

///|
let m_arrow_key_movement_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"getInstance", b"()Landroid/text/method/MovementMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#getInstance()>
pub fn ArrowKeyMovementMethod::instance() -> MovementMethod? {
  let value = m_arrow_key_movement_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(MovementMethod::from_jobject(obj))
  }
}

///|
let m_arrow_key_movement_method__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"left", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#left(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::left(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__left.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__left.invoke_bool(self.0, args)
  m_arrow_key_movement_method__left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__line_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"lineEnd", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#lineEnd(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::line_end(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__line_end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__line_end.invoke_bool(self.0, args)
  m_arrow_key_movement_method__line_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"lineStart", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#lineStart(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::line_start(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__line_start.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__line_start.invoke_bool(self.0, args)
  m_arrow_key_movement_method__line_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#ArrowKeyMovementMethod()>
pub fn ArrowKeyMovementMethod::new() -> ArrowKeyMovementMethod {
  let made = m_arrow_key_movement_method__new.invoke_new_0()
  match made {
    Some(obj) => ArrowKeyMovementMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrowKeyMovementMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_arrow_key_movement_method__next_paragraph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"nextParagraph", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#nextParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::next_paragraph(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_arrow_key_movement_method__next_paragraph.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__next_paragraph.invoke_bool(
    self.0,
    args,
  )
  m_arrow_key_movement_method__next_paragraph.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn ArrowKeyMovementMethod::next_paragraph_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_arrow_key_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::on_take_focus(
  self : ArrowKeyMovementMethod,
  view : T0,
  text : T1,
  dir : Int32,
) -> Unit {
  let args = m_arrow_key_movement_method__on_take_focus.borrow_args(3)
  let held0 = view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dir)
  m_arrow_key_movement_method__on_take_focus.invoke_void(self.0, args)
  m_arrow_key_movement_method__on_take_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_arrow_key_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] ArrowKeyMovementMethod::on_touch_event(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
  event : T2,
) -> Bool {
  let args = m_arrow_key_movement_method__on_touch_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_arrow_key_movement_method__on_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_arrow_key_movement_method__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_arrow_key_movement_method__page_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"pageDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#pageDown(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::page_down(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__page_down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__page_down.invoke_bool(self.0, args)
  m_arrow_key_movement_method__page_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__page_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"pageUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#pageUp(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::page_up(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__page_up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__page_up.invoke_bool(self.0, args)
  m_arrow_key_movement_method__page_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__previous_paragraph : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"previousParagraph", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#previousParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::previous_paragraph(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_arrow_key_movement_method__previous_paragraph.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__previous_paragraph.invoke_bool(
    self.0,
    args,
  )
  m_arrow_key_movement_method__previous_paragraph.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn ArrowKeyMovementMethod::previous_paragraph_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_arrow_key_movement_method__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"right", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#right(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::right(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__right.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__right.invoke_bool(self.0, args)
  m_arrow_key_movement_method__right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"top", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#top(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::top(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__top.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__top.invoke_bool(self.0, args)
  m_arrow_key_movement_method__top.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_arrow_key_movement_method__up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ArrowKeyMovementMethod", b"up", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ArrowKeyMovementMethod#up(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ArrowKeyMovementMethod::up(
  self : ArrowKeyMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_arrow_key_movement_method__up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_arrow_key_movement_method__up.invoke_bool(self.0, args)
  m_arrow_key_movement_method__up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ArrowKeyMovementMethod::cast(
  obj : T,
) -> ArrowKeyMovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] ArrowKeyMovementMethod::on_key_down(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_movement_method().on_key_down(widget, text, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyOther(android.widget.TextView,%20android.text.Spannable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsKeyEvent,
] ArrowKeyMovementMethod::on_key_other(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  self.as_base_movement_method().on_key_other(widget, text, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyUp(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] ArrowKeyMovementMethod::on_key_up(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
  key_code : Int32,
  event : T3,
) -> Bool {
  self.as_base_movement_method().on_key_up(widget, text, key_code, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onTrackballEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] ArrowKeyMovementMethod::on_trackball_event(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  self.as_base_movement_method().on_trackball_event(widget, text, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onGenericMotionEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] ArrowKeyMovementMethod::on_generic_motion_event(
  self : ArrowKeyMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  self.as_base_movement_method().on_generic_motion_event(widget, text, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#getMovementMetaState(android.text.Spannable,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @AndroidView.IsKeyEvent] ArrowKeyMovementMethod::get_movement_meta_state(
  self : ArrowKeyMovementMethod,
  buffer : T0,
  event : T1,
) -> Int32 {
  self.as_base_movement_method().get_movement_meta_state(buffer, event)
}
