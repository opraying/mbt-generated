///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener>
/// java: android.text.method.KeyListener
pub struct KeyListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyListener with fn from_jobject(obj) {
  KeyListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyListener with fn static_class_name() {
  Some(b"android/text/method/KeyListener")
}

///|
pub impl Eq for KeyListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyListener with Eq::{equal, not_equal}

///|
pub extend KeyListener with Hash::{hash_combine, hash}

///|
pub extend KeyListener with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyListener with fn to_repr(self) {
  @debug.Repr::opaque_("KeyListener", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyListener {
  fn as_key_listener(Self) -> KeyListener
}

///|
pub impl IsKeyListener for KeyListener with fn as_key_listener(self) {
  self
}

///|
pub extend KeyListener with IsKeyListener::{as_key_listener}

///|
pub impl @JavaLang.IsObject for KeyListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyListener with @JavaLang.IsObject::{as_object}

///|
let m_key_listener__clear_meta_key_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/KeyListener", b"clearMetaKeyState", b"(Landroid/view/View;Landroid/text/Editable;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#clearMetaKeyState(android.view.View,%20android.text.Editable,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidText.IsEditable] KeyListener::clear_meta_key_state(
  self : KeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
) -> Unit {
  let args = m_key_listener__clear_meta_key_state.borrow_args(3)
  let held0 = arg0.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  m_key_listener__clear_meta_key_state.invoke_void(self.0, args)
  m_key_listener__clear_meta_key_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_key_listener__input_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/KeyListener", b"getInputType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#getInputType()>
pub fn KeyListener::input_type(self : KeyListener) -> Int32 {
  let value = m_key_listener__input_type.invoke_i32_0(self.0)
  value
}

///|
let m_key_listener__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/KeyListener", b"onKeyDown", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyDown(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] KeyListener::on_key_down(
  self : KeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  let args = m_key_listener__on_key_down.borrow_args(4)
  let held0 = arg0.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_key_listener__on_key_down.invoke_bool(self.0, args)
  m_key_listener__on_key_down.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_key_listener__on_key_other : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/KeyListener", b"onKeyOther", b"(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyOther(android.view.View,%20android.text.Editable,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T2 : @AndroidView.IsKeyEvent,
] KeyListener::on_key_other(
  self : KeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Bool {
  let args = m_key_listener__on_key_other.borrow_args(3)
  let held0 = arg0.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_editable().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_key_listener__on_key_other.invoke_bool(self.0, args)
  m_key_listener__on_key_other.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_key_listener__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/method/KeyListener", b"onKeyUp", b"(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/method/KeyListener#onKeyUp(android.view.View,%20android.text.Editable,%20int,%20android.view.KeyEvent)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidText.IsEditable,
  T3 : @AndroidView.IsKeyEvent,
] KeyListener::on_key_up(
  self : KeyListener,
  arg0 : T0,
  arg1 : T1,
  arg2 : Int32,
  arg3 : T3,
) -> Bool {
  let args = m_key_listener__on_key_up.borrow_args(4)
  let held0 = arg0.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_editable().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_key_event().as_jobject()
  args.set_obj(3, held3)
  let value = m_key_listener__on_key_up.invoke_bool(self.0, args)
  m_key_listener__on_key_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyListener::cast(obj : T) -> KeyListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.method.KeyListener`.
pub fn KeyListener::implement(
  input_type? : () -> Int32 raise?,
  on_key_down? : (
    @AndroidView.View?,
    @AndroidText.Editable?,
    Int32,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  on_key_up? : (
    @AndroidView.View?,
    @AndroidText.Editable?,
    Int32,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  on_key_other? : (
    @AndroidView.View?,
    @AndroidText.Editable?,
    @AndroidView.KeyEvent?,
  ) -> Bool raise?,
  clear_meta_key_state? : (@AndroidView.View?, @AndroidText.Editable?, Int32) -> Unit raise?,
) -> KeyListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/method/KeyListener"],
    (__sig, __args) => {
      if __sig == "getInputType()I" {
        match input_type {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig ==
        "onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 4 {
        match on_key_down {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a1 : @AndroidText.Editable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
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
        "onKeyUp(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z" &&
        __args.length() >= 4 {
        match on_key_up {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a1 : @AndroidText.Editable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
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
        "onKeyOther(Landroid/view/View;Landroid/text/Editable;Landroid/view/KeyEvent;)Z" &&
        __args.length() >= 3 {
        match on_key_other {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a1 : @AndroidText.Editable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
            }
            let __a2 : @AndroidView.KeyEvent? = match __args[2] {
              None => None
              Some(obj) => Some(@AndroidView.KeyEvent::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
          }
        }
      } else if __sig ==
        "clearMetaKeyState(Landroid/view/View;Landroid/text/Editable;I)V" &&
        __args.length() >= 3 {
        match clear_meta_key_state {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.View? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.View::from_jobject(obj))
            }
            let __a1 : @AndroidText.Editable? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidText.Editable::from_jobject(obj))
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else {
        None
      }
    },
  )
  KeyListener::from_jobject(__proxy)
}
