///|
/// Docs: <https://developer.android.com/reference/android/text/method/Touch>
/// java: android.text.method.Touch
pub struct Touch(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Touch with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Touch with fn from_jobject(obj) {
  Touch(obj)
}

///|
pub impl @JniRuntime.JavaObject for Touch with fn static_class_name() {
  Some(b"android/text/method/Touch")
}

///|
pub impl Eq for Touch with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Touch with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Touch with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Touch with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Touch with Eq::{equal, not_equal}

///|
pub extend Touch with Hash::{hash_combine, hash}

///|
pub extend Touch with Show::{output, to_string}

///|
pub impl @debug.Debug for Touch with fn to_repr(self) {
  @debug.Repr::opaque_("Touch", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Touch with @debug.Debug::{to_repr}

///|
pub(open) trait IsTouch {
  fn as_touch(Self) -> Touch
}

///|
pub impl IsTouch for Touch with fn as_touch(self) {
  self
}

///|
pub extend Touch with IsTouch::{as_touch}

///|
pub impl @JavaLang.IsObject for Touch with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Touch with @JavaLang.IsObject::{as_object}

///|
let m_touch__get_initial_scroll_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/Touch", b"getInitialScrollX", b"(Landroid/widget/TextView;Landroid/text/Spannable;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/Touch#getInitialScrollX(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] Touch::get_initial_scroll_x(
  widget : T0,
  buffer : T1,
) -> Int32 {
  let args = m_touch__get_initial_scroll_x.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_touch__get_initial_scroll_x.invoke_static_i32(args)
  m_touch__get_initial_scroll_x.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_touch__get_initial_scroll_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/Touch", b"getInitialScrollY", b"(Landroid/widget/TextView;Landroid/text/Spannable;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/Touch#getInitialScrollY(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] Touch::get_initial_scroll_y(
  widget : T0,
  buffer : T1,
) -> Int32 {
  let args = m_touch__get_initial_scroll_y.borrow_args(2)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let value = m_touch__get_initial_scroll_y.invoke_static_i32(args)
  m_touch__get_initial_scroll_y.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_touch__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/Touch", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/Touch#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] Touch::on_touch_event(
  widget : T0,
  buffer : T1,
  event : T2,
) -> Bool {
  let args = m_touch__on_touch_event.borrow_args(3)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = buffer.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = event.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_touch__on_touch_event.invoke_static_bool(args)
  m_touch__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_touch__scroll_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/Touch", b"scrollTo", b"(Landroid/widget/TextView;Landroid/text/Layout;II)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/Touch#scrollTo(android.widget.TextView,%20android.text.Layout,%20int,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsLayout] Touch::scroll_to(
  widget : T0,
  layout : T1,
  x : Int32,
  y : Int32,
) -> Unit {
  let args = m_touch__scroll_to.borrow_args(4)
  let held0 = widget.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = layout.as_layout().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  m_touch__scroll_to.invoke_static_void(args)
  m_touch__scroll_to.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] Touch::cast(obj : T) -> Touch? {
  @JniRuntime.cast(obj.as_jobject())
}
