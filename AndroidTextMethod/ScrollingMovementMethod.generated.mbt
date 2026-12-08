///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod>
/// java: android.text.method.ScrollingMovementMethod
pub struct ScrollingMovementMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrollingMovementMethod with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrollingMovementMethod with fn from_jobject(
  obj,
) {
  ScrollingMovementMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrollingMovementMethod with fn static_class_name() {
  Some(b"android/text/method/ScrollingMovementMethod")
}

///|
pub impl Eq for ScrollingMovementMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrollingMovementMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrollingMovementMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrollingMovementMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrollingMovementMethod with Eq::{equal, not_equal}

///|
pub extend ScrollingMovementMethod with Hash::{hash_combine, hash}

///|
pub extend ScrollingMovementMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrollingMovementMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrollingMovementMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrollingMovementMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrollingMovementMethod {
  fn as_scrolling_movement_method(Self) -> ScrollingMovementMethod
}

///|
pub impl IsScrollingMovementMethod for ScrollingMovementMethod with fn as_scrolling_movement_method(
  self,
) {
  self
}

///|
pub extend ScrollingMovementMethod with IsScrollingMovementMethod::{
  as_scrolling_movement_method,
}

///|
pub impl IsBaseMovementMethod for ScrollingMovementMethod with fn as_base_movement_method(
  self,
) {
  BaseMovementMethod::from_jobject(self.0)
}

///|
pub extend ScrollingMovementMethod with IsBaseMovementMethod::{
  as_base_movement_method,
}

///|
pub impl IsMovementMethod for ScrollingMovementMethod with fn as_movement_method(
  self,
) {
  MovementMethod::from_jobject(self.0)
}

///|
pub extend ScrollingMovementMethod with IsMovementMethod::{as_movement_method}

///|
pub impl @JavaLang.IsObject for ScrollingMovementMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScrollingMovementMethod with @JavaLang.IsObject::{as_object}

///|
let m_scrolling_movement_method__bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"bottom", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#bottom(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::bottom(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__bottom.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__bottom.invoke_bool(self.0, args)
  m_scrolling_movement_method__bottom.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"down", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#down(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::down(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__down.invoke_bool(self.0, args)
  m_scrolling_movement_method__down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"end", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#end(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::end(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__end.invoke_bool(self.0, args)
  m_scrolling_movement_method__end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__home : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"home", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#home(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::home(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__home.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__home.invoke_bool(self.0, args)
  m_scrolling_movement_method__home.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"getInstance", b"()Landroid/text/method/MovementMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#getInstance()>
pub fn ScrollingMovementMethod::instance() -> MovementMethod? {
  let value = m_scrolling_movement_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(MovementMethod::from_jobject(obj))
  }
}

///|
let m_scrolling_movement_method__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"left", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#left(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::left(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__left.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__left.invoke_bool(self.0, args)
  m_scrolling_movement_method__left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__line_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"lineEnd", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#lineEnd(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::line_end(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__line_end.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__line_end.invoke_bool(self.0, args)
  m_scrolling_movement_method__line_end.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"lineStart", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#lineStart(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::line_start(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__line_start.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__line_start.invoke_bool(self.0, args)
  m_scrolling_movement_method__line_start.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#ScrollingMovementMethod()>
pub fn ScrollingMovementMethod::new() -> ScrollingMovementMethod {
  let made = m_scrolling_movement_method__new.invoke_new_0()
  match made {
    Some(obj) => ScrollingMovementMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScrollingMovementMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scrolling_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::on_take_focus(
  self : ScrollingMovementMethod,
  widget : T0,
  text : T1,
  dir : Int32,
) -> Unit {
  let args = m_scrolling_movement_method__on_take_focus.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dir)
  m_scrolling_movement_method__on_take_focus.invoke_void(self.0, args)
  m_scrolling_movement_method__on_take_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_scrolling_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] ScrollingMovementMethod::on_touch_event(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
  event : T2,
) -> Bool {
  let args = m_scrolling_movement_method__on_touch_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_scrolling_movement_method__on_touch_event.invoke_bool(
    self.0,
    args,
  )
  m_scrolling_movement_method__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_scrolling_movement_method__page_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"pageDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#pageDown(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::page_down(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__page_down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__page_down.invoke_bool(self.0, args)
  m_scrolling_movement_method__page_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__page_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"pageUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#pageUp(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::page_up(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__page_up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__page_up.invoke_bool(self.0, args)
  m_scrolling_movement_method__page_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"right", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#right(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::right(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__right.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__right.invoke_bool(self.0, args)
  m_scrolling_movement_method__right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"top", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#top(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::top(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__top.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__top.invoke_bool(self.0, args)
  m_scrolling_movement_method__top.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_scrolling_movement_method__up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/ScrollingMovementMethod", b"up", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#up(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::up(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_scrolling_movement_method__up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_scrolling_movement_method__up.invoke_bool(self.0, args)
  m_scrolling_movement_method__up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ScrollingMovementMethod::cast(
  obj : T,
) -> ScrollingMovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#canSelectArbitrarily()>
pub fn ScrollingMovementMethod::can_select_arbitrarily(
  self : ScrollingMovementMethod,
) -> Bool {
  self.as_base_movement_method().can_select_arbitrarily()
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::initialize(
  self : ScrollingMovementMethod,
  widget : T0,
  text : T1,
) -> Unit {
  self.as_base_movement_method().initialize(widget, text)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] ScrollingMovementMethod::on_key_down(
  self : ScrollingMovementMethod,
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
] ScrollingMovementMethod::on_key_other(
  self : ScrollingMovementMethod,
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
] ScrollingMovementMethod::on_key_up(
  self : ScrollingMovementMethod,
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
] ScrollingMovementMethod::on_trackball_event(
  self : ScrollingMovementMethod,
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
] ScrollingMovementMethod::on_generic_motion_event(
  self : ScrollingMovementMethod,
  widget : T0,
  text : T1,
  event : T2,
) -> Bool {
  self.as_base_movement_method().on_generic_motion_event(widget, text, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#getMovementMetaState(android.text.Spannable,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @AndroidView.IsKeyEvent] ScrollingMovementMethod::get_movement_meta_state(
  self : ScrollingMovementMethod,
  buffer : T0,
  event : T1,
) -> Int32 {
  self.as_base_movement_method().get_movement_meta_state(buffer, event)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#handleMovementKey(android.widget.TextView,%20android.text.Spannable,%20int,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T4 : @AndroidView.IsKeyEvent,
] ScrollingMovementMethod::handle_movement_key(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
  key_code : Int32,
  movement_meta_state : Int32,
  event : T4,
) -> Bool {
  self
  .as_base_movement_method()
  .handle_movement_key(widget, buffer, key_code, movement_meta_state, event)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#previousParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::previous_paragraph(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  self.as_base_movement_method().previous_paragraph(widget, buffer)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#nextParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] ScrollingMovementMethod::next_paragraph(
  self : ScrollingMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  self.as_base_movement_method().next_paragraph(widget, buffer)
}
