///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod>
/// java: android.text.method.LinkMovementMethod
pub struct LinkMovementMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkMovementMethod with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkMovementMethod with fn from_jobject(obj) {
  LinkMovementMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkMovementMethod with fn static_class_name() {
  Some(b"android/text/method/LinkMovementMethod")
}

///|
pub impl Eq for LinkMovementMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkMovementMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkMovementMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkMovementMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkMovementMethod with Eq::{equal, not_equal}

///|
pub extend LinkMovementMethod with Hash::{hash_combine, hash}

///|
pub extend LinkMovementMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkMovementMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinkMovementMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinkMovementMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkMovementMethod {
  fn as_link_movement_method(Self) -> LinkMovementMethod
}

///|
pub impl IsLinkMovementMethod for LinkMovementMethod with fn as_link_movement_method(
  self,
) {
  self
}

///|
pub extend LinkMovementMethod with IsLinkMovementMethod::{
  as_link_movement_method,
}

///|
pub impl IsBaseMovementMethod for LinkMovementMethod with fn as_base_movement_method(
  self,
) {
  BaseMovementMethod::from_jobject(self.0)
}

///|
pub extend LinkMovementMethod with IsBaseMovementMethod::{
  as_base_movement_method,
}

///|
pub impl IsMovementMethod for LinkMovementMethod with fn as_movement_method(
  self,
) {
  MovementMethod::from_jobject(self.0)
}

///|
pub extend LinkMovementMethod with IsMovementMethod::{as_movement_method}

///|
pub impl IsScrollingMovementMethod for LinkMovementMethod with fn as_scrolling_movement_method(
  self,
) {
  ScrollingMovementMethod::from_jobject(self.0)
}

///|
pub extend LinkMovementMethod with IsScrollingMovementMethod::{
  as_scrolling_movement_method,
}

///|
pub impl @JavaLang.IsObject for LinkMovementMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkMovementMethod with @JavaLang.IsObject::{as_object}

///|
let m_link_movement_method__can_select_arbitrarily : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"canSelectArbitrarily", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#canSelectArbitrarily()>
pub fn LinkMovementMethod::can_select_arbitrarily(
  self : LinkMovementMethod,
) -> Bool {
  let value = m_link_movement_method__can_select_arbitrarily.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_link_movement_method__down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"down", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#down(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::down(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_link_movement_method__down.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_link_movement_method__down.invoke_bool(self.0, args)
  m_link_movement_method__down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_link_movement_method__handle_movement_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"handleMovementKey", b"(Landroid/widget/TextView;Landroid/text/Spannable;IILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#handleMovementKey(android.widget.TextView,%20android.text.Spannable,%20int,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T4 : @AndroidView.IsKeyEvent,
] LinkMovementMethod::handle_movement_key(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
  key_code : Int32,
  movement_meta_state : Int32,
  event : T4,
) -> Bool {
  let args = m_link_movement_method__handle_movement_key.borrow_args(5)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, key_code)
  args.set_i32(3, movement_meta_state)
  let held4 = event.as_key_event().as_jobject()
  args.set_obj(4, held4)
  let value = m_link_movement_method__handle_movement_key.invoke_bool(
    self.0,
    args,
  )
  m_link_movement_method__handle_movement_key.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_link_movement_method__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"initialize", b"(Landroid/widget/TextView;Landroid/text/Spannable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::initialize(
  self : LinkMovementMethod,
  widget : T0,
  text : T1,
) -> Unit {
  m_link_movement_method__initialize.invoke_void_obj_obj(
    self.0,
    widget.as_text_view().as_jobject(),
    text.as_spannable().as_jobject(),
  )
}

///|
let m_link_movement_method__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"getInstance", b"()Landroid/text/method/MovementMethod;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#getInstance()>
pub fn LinkMovementMethod::instance() -> MovementMethod? {
  let value = m_link_movement_method__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(MovementMethod::from_jobject(obj))
  }
}

///|
let m_link_movement_method__left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"left", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#left(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::left(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_link_movement_method__left.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_link_movement_method__left.invoke_bool(self.0, args)
  m_link_movement_method__left.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_link_movement_method__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#LinkMovementMethod()>
pub fn LinkMovementMethod::new() -> LinkMovementMethod {
  let made = m_link_movement_method__new.invoke_new_0()
  match made {
    Some(obj) => LinkMovementMethod::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkMovementMethod::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_link_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::on_take_focus(
  self : LinkMovementMethod,
  view : T0,
  text : T1,
  dir : Int32,
) -> Unit {
  let args = m_link_movement_method__on_take_focus.borrow_args(3)
  let held0 = view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = text.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, dir)
  m_link_movement_method__on_take_focus.invoke_void(self.0, args)
  m_link_movement_method__on_take_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_link_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] LinkMovementMethod::on_touch_event(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
  event : T2,
) -> Bool {
  let args = m_link_movement_method__on_touch_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_link_movement_method__on_touch_event.invoke_bool(self.0, args)
  m_link_movement_method__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_link_movement_method__right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"right", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#right(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::right(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_link_movement_method__right.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_link_movement_method__right.invoke_bool(self.0, args)
  m_link_movement_method__right.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_link_movement_method__up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/LinkMovementMethod", b"up", b"(Landroid/widget/TextView;Landroid/text/Spannable;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/LinkMovementMethod#up(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::up(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  let args = m_link_movement_method__up.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_link_movement_method__up.invoke_bool(self.0, args)
  m_link_movement_method__up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkMovementMethod::cast(
  obj : T,
) -> LinkMovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#pageUp(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::page_up(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().page_up(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#pageDown(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::page_down(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().page_down(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#top(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::top(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().top(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#bottom(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::bottom(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().bottom(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#lineStart(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::line_start(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().line_start(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#lineEnd(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::line_end(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().line_end(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#home(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::home(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().home(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/ScrollingMovementMethod#end(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::end(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool {
  self.as_scrolling_movement_method().end(widget, buffer)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] LinkMovementMethod::on_key_down(
  self : LinkMovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_movement_method().on_key_down(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyUp(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] LinkMovementMethod::on_key_up(
  self : LinkMovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  self.as_movement_method().on_key_up(arg0, arg1, arg2, arg3)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyOther(android.widget.TextView,%20android.text.Spannable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsKeyEvent,
] LinkMovementMethod::on_key_other(
  self : LinkMovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
  self.as_movement_method().on_key_other(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTrackballEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] LinkMovementMethod::on_trackball_event(
  self : LinkMovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
  self.as_movement_method().on_trackball_event(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onGenericMotionEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] LinkMovementMethod::on_generic_motion_event(
  self : LinkMovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
  self.as_movement_method().on_generic_motion_event(arg0, arg1, arg2)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#getMovementMetaState(android.text.Spannable,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidText.IsSpannable, T1 : @AndroidView.IsKeyEvent] LinkMovementMethod::get_movement_meta_state(
  self : LinkMovementMethod,
  buffer : T0,
  event : T1,
) -> Int32 {
  self.as_base_movement_method().get_movement_meta_state(buffer, event)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#previousParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::previous_paragraph(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  self.as_base_movement_method().previous_paragraph(widget, buffer)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/method/BaseMovementMethod#nextParagraph(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] LinkMovementMethod::next_paragraph(
  self : LinkMovementMethod,
  widget : T0,
  buffer : T1,
) -> Bool raise @JniRuntime.JniError {
  self.as_base_movement_method().next_paragraph(widget, buffer)
}
