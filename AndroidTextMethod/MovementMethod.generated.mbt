/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod>
/// java: android.text.method.MovementMethod
pub struct MovementMethod(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MovementMethod with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MovementMethod with from_jobject(obj) {
  MovementMethod(obj)
}

pub impl @JniRuntime.JavaObject for MovementMethod with static_class_name() {
  Some(b"android/text/method/MovementMethod")
}

pub impl Eq for MovementMethod with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MovementMethod with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MovementMethod with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MovementMethod with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MovementMethod with Eq::{equal, not_equal}

pub extend MovementMethod with Hash::{hash_combine, hash}

pub extend MovementMethod with Show::{output, to_string}

pub impl @debug.Debug for MovementMethod with to_repr(self) {
  @debug.Repr::opaque_("MovementMethod", @debug.Repr::literal(self.0.to_string()))
}

pub extend MovementMethod with @debug.Debug::{to_repr}

pub(open) trait IsMovementMethod {
  as_movement_method(Self) -> MovementMethod
}

pub impl IsMovementMethod for MovementMethod with as_movement_method(self) {
  self
}

pub extend MovementMethod with IsMovementMethod::{as_movement_method}

pub impl @JavaLang.IsObject for MovementMethod with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MovementMethod with @JavaLang.IsObject::{as_object}

let m_movement_method__can_select_arbitrarily : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"canSelectArbitrarily", b"()Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#canSelectArbitrarily()>
pub fn MovementMethod::can_select_arbitrarily(self : MovementMethod) -> Bool {
  let value = m_movement_method__can_select_arbitrarily.invoke_bool_0(self.0)
  value
}

let m_movement_method__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"initialize", b"(Landroid/widget/TextView;Landroid/text/Spannable;)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] MovementMethod::initialize(self : MovementMethod, arg0 : T0, arg1 : T1) -> Unit {
  let args = m_movement_method__initialize.borrow_args(2)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  m_movement_method__initialize.invoke_void(self.0, args)
  m_movement_method__initialize.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_movement_method__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onGenericMotionEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onGenericMotionEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T2 : @AndroidView.IsMotionEvent] MovementMethod::on_generic_motion_event(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : T2) -> Bool {
  let args = m_movement_method__on_generic_motion_event.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_movement_method__on_generic_motion_event.invoke_bool(self.0, args)
  m_movement_method__on_generic_motion_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_movement_method__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onKeyDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T3 : @AndroidView.IsKeyEvent] MovementMethod::on_key_down(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : Int, arg3 : T3) -> Bool {
  let args = m_movement_method__on_key_down.borrow_args(4)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_movement_method__on_key_down.invoke_bool(self.0, args)
  m_movement_method__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

let m_movement_method__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onKeyOther", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyOther(android.widget.TextView,%20android.text.Spannable,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T2 : @AndroidView.IsKeyEvent] MovementMethod::on_key_other(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : T2) -> Bool {
  let args = m_movement_method__on_key_other.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_movement_method__on_key_other.invoke_bool(self.0, args)
  m_movement_method__on_key_other.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_movement_method__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onKeyUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyUp(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T3 : @AndroidView.IsKeyEvent] MovementMethod::on_key_up(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : Int, arg3 : T3) -> Bool {
  let args = m_movement_method__on_key_up.borrow_args(4)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_movement_method__on_key_up.invoke_bool(self.0, args)
  m_movement_method__on_key_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

let m_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] MovementMethod::on_take_focus(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : Int) -> Unit {
  let args = m_movement_method__on_take_focus.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  m_movement_method__on_take_focus.invoke_void(self.0, args)
  m_movement_method__on_take_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T2 : @AndroidView.IsMotionEvent] MovementMethod::on_touch_event(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : T2) -> Bool {
  let args = m_movement_method__on_touch_event.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_movement_method__on_touch_event.invoke_bool(self.0, args)
  m_movement_method__on_touch_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_movement_method__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/method/MovementMethod", b"onTrackballEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z", false)
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTrackballEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable, T2 : @AndroidView.IsMotionEvent] MovementMethod::on_trackball_event(self : MovementMethod, arg0 : T0, arg1 : T1, arg2 : T2) -> Bool {
  let args = m_movement_method__on_trackball_event.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_movement_method__on_trackball_event.invoke_bool(self.0, args)
  m_movement_method__on_trackball_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

pub fn[T : @JniRuntime.JavaObject] MovementMethod::cast(obj : T) -> MovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

