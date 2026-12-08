///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod>
/// java: android.text.method.MovementMethod
pub struct MovementMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MovementMethod with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MovementMethod with fn from_jobject(obj) {
  MovementMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for MovementMethod with fn static_class_name() {
  Some(b"android/text/method/MovementMethod")
}

///|
pub impl Eq for MovementMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MovementMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MovementMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MovementMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MovementMethod with Eq::{equal, not_equal}

///|
pub extend MovementMethod with Hash::{hash_combine, hash}

///|
pub extend MovementMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for MovementMethod with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MovementMethod",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MovementMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsMovementMethod {
  fn as_movement_method(Self) -> MovementMethod
}

///|
pub impl IsMovementMethod for MovementMethod with fn as_movement_method(self) {
  self
}

///|
pub extend MovementMethod with IsMovementMethod::{as_movement_method}

///|
pub impl @JavaLang.IsObject for MovementMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MovementMethod with @JavaLang.IsObject::{as_object}

///|
let m_movement_method__can_select_arbitrarily : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"canSelectArbitrarily", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#canSelectArbitrarily()>
pub fn MovementMethod::can_select_arbitrarily(self : MovementMethod) -> Bool {
  let value = m_movement_method__can_select_arbitrarily.invoke_bool_0(self.0)
  value
}

///|
let m_movement_method__initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"initialize", b"(Landroid/widget/TextView;Landroid/text/Spannable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#initialize(android.widget.TextView,%20android.text.Spannable)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] MovementMethod::initialize(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_movement_method__initialize.invoke_void_obj_obj(
    self.0,
    arg0.as_text_view().as_jobject(),
    arg1.as_spannable().as_jobject(),
  )
}

///|
let m_movement_method__on_generic_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onGenericMotionEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onGenericMotionEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] MovementMethod::on_generic_motion_event(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
  let args = m_movement_method__on_generic_motion_event.borrow_args(3)
  let held0 = arg0.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_spannable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_motion_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_movement_method__on_generic_motion_event.invoke_bool(
    self.0,
    args,
  )
  m_movement_method__on_generic_motion_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_movement_method__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onKeyDown", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyDown(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] MovementMethod::on_key_down(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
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

///|
let m_movement_method__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onKeyOther", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyOther(android.widget.TextView,%20android.text.Spannable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsKeyEvent,
] MovementMethod::on_key_other(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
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

///|
let m_movement_method__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onKeyUp", b"(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onKeyUp(android.widget.TextView,%20android.text.Spannable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T3 : @AndroidView.IsKeyEvent,
] MovementMethod::on_key_up(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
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

///|
let m_movement_method__on_take_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onTakeFocus", b"(Landroid/widget/TextView;Landroid/text/Spannable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTakeFocus(android.widget.TextView,%20android.text.Spannable,%20int)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidText.IsSpannable] MovementMethod::on_take_focus(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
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

///|
let m_movement_method__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onTouchEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTouchEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] MovementMethod::on_touch_event(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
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

///|
let m_movement_method__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/MovementMethod", b"onTrackballEvent", b"(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/MovementMethod#onTrackballEvent(android.widget.TextView,%20android.text.Spannable,%20android.view.MotionEvent)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidText.IsSpannable,
  T2 : @AndroidView.IsMotionEvent,
] MovementMethod::on_trackball_event(
  self : MovementMethod,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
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

///|
pub fn[T : @JniRuntime.JavaObject] MovementMethod::cast(
  obj : T,
) -> MovementMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.method.MovementMethod`.
pub fn MovementMethod::implement(
  initialize? : (@AndroidWidget.TextView?, @AndroidText.Spannable?) -> Unit raise?,
  on_key_down? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    Int32,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  on_key_up? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    Int32,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  on_key_other? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  on_take_focus? : (@AndroidWidget.TextView?, @AndroidText.Spannable?, Int32) -> Unit raise?,
  on_trackball_event? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    @AndroidView.MotionEvent?,
  ) -> Bool raise?,
  on_touch_event? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    @AndroidView.MotionEvent?,
  ) -> Bool raise?,
  on_generic_motion_event? : (
    @AndroidWidget.TextView?,
    @AndroidText.Spannable?,
    @AndroidView.MotionEvent?,
  ) -> Bool raise?,
  can_select_arbitrarily? : () -> Bool raise?,
) -> MovementMethod raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/method/MovementMethod"],
    (__sig, __args) => {
      if __sig ==
        "initialize(Landroid/widget/TextView;Landroid/text/Spannable;)V" &&
        __args.length() >= 2 {
        match initialize {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onKeyDown(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 4 {
        match on_key_down {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 : @AndroidView.KeyEvent? = match __args[3] {
              None => None
              Some(obj) => Some(@AndroidView.KeyEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig ==
        "onKeyUp(Landroid/widget/TextView;Landroid/text/Spannable;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 4 {
        match on_key_up {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 : @AndroidView.KeyEvent? = match __args[3] {
              None => None
              Some(obj) => Some(@AndroidView.KeyEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2, __a3)))
          }
        }
      } else if __sig ==
        "onKeyOther(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/KeyEvent;)Z" &&
        __args.length() >= 3 {
        match on_key_other {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 : @AndroidView.KeyEvent? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.KeyEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "onTakeFocus(Landroid/widget/TextView;Landroid/text/Spannable;I)V" &&
        __args.length() >= 3 {
        match on_take_focus {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onTrackballEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 3 {
        match on_trackball_event {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 : @AndroidView.MotionEvent? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.MotionEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "onTouchEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 3 {
        match on_touch_event {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 : @AndroidView.MotionEvent? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.MotionEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "onGenericMotionEvent(Landroid/widget/TextView;Landroid/text/Spannable;Landroid/view/MotionEvent;)Z" &&
        __args.length() >= 3 {
        match on_generic_motion_event {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidWidget.TextView? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidWidget.TextView::from_jobject(obj))
            }
            let __a1 : @AndroidText.Spannable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Spannable::from_jobject(obj))
            }
            let __a2 : @AndroidView.MotionEvent? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.MotionEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig == "canSelectArbitrarily()Z" {
        match can_select_arbitrarily {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  MovementMethod::from_jobject(__proxy)
}
