///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.Callback>
/// java: android.view.KeyEvent$Callback
pub struct KeyEvent_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyEvent_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent_Callback with fn from_jobject(obj) {
  KeyEvent_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent_Callback with fn static_class_name() {
  Some(b"android/view/KeyEvent$Callback")
}

///|
pub impl Eq for KeyEvent_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyEvent_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyEvent_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyEvent_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyEvent_Callback with Eq::{equal, not_equal}

///|
pub extend KeyEvent_Callback with Hash::{hash_combine, hash}

///|
pub extend KeyEvent_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyEvent_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyEvent_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyEvent_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyEvent_Callback {
  fn as_key_event_callback(Self) -> KeyEvent_Callback
}

///|
pub impl IsKeyEvent_Callback for KeyEvent_Callback with fn as_key_event_callback(
  self,
) {
  self
}

///|
pub extend KeyEvent_Callback with IsKeyEvent_Callback::{as_key_event_callback}

///|
pub impl @JavaLang.IsObject for KeyEvent_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyEvent_Callback with @JavaLang.IsObject::{as_object}

///|
let m_key_event_callback__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$Callback", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a key down event has occurred.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.Callback#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_Callback::on_key_down(
  self : KeyEvent_Callback,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_key_event_callback__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_event_callback__on_key_down.invoke_bool(self.0, args)
  m_key_event_callback__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_event_callback__on_key_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$Callback", b"onKeyLongPress", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a long press has occurred.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.Callback#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_Callback::on_key_long_press(
  self : KeyEvent_Callback,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_key_event_callback__on_key_long_press.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_event_callback__on_key_long_press.invoke_bool(self.0, args)
  m_key_event_callback__on_key_long_press.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_key_event_callback__on_key_multiple : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$Callback", b"onKeyMultiple", b"(IILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a user's interaction with an analog control, such as flinging a trackball, generates simulated down/up events for the same key multiple times in quick succession.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.Callback#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_Callback::on_key_multiple(
  self : KeyEvent_Callback,
  key_code : Int32,
  count : Int32,
  event : T,
) -> Bool {
  let args = m_key_event_callback__on_key_multiple.borrow_args(3)
  args.set_i32(0, key_code)
  args.set_i32(1, count)
  let held2 = event.as_key_event().as_jobject()
  args.set_obj(2, held2)
  let value = m_key_event_callback__on_key_multiple.invoke_bool(self.0, args)
  m_key_event_callback__on_key_multiple.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_key_event_callback__on_key_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$Callback", b"onKeyUp", b"(ILandroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a key up event has occurred.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.Callback#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_Callback::on_key_up(
  self : KeyEvent_Callback,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_key_event_callback__on_key_up.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_key_event_callback__on_key_up.invoke_bool(self.0, args)
  m_key_event_callback__on_key_up.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyEvent_Callback::cast(
  obj : T,
) -> KeyEvent_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.KeyEvent$Callback`.
pub fn KeyEvent_Callback::implement(
  on_key_down? : (Int32, KeyEvent?) -> Bool raise?,
  on_key_long_press? : (Int32, KeyEvent?) -> Bool raise?,
  on_key_up? : (Int32, KeyEvent?) -> Bool raise?,
  on_key_multiple? : (Int32, Int32, KeyEvent?) -> Bool raise?,
) -> KeyEvent_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/view/KeyEvent$Callback"], (
    __sig,
    __args,
  ) => {
    if __sig == "onKeyDown(ILandroid/view/KeyEvent;)Z" && __args.length() >= 2 {
      match on_key_down {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : KeyEvent? = match __args[1] {
            None => None
            Some(obj) => Some(KeyEvent::from_jobject(obj))
          }
          Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
        }
      }
    } else if __sig == "onKeyLongPress(ILandroid/view/KeyEvent;)Z" &&
      __args.length() >= 2 {
      match on_key_long_press {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : KeyEvent? = match __args[1] {
            None => None
            Some(obj) => Some(KeyEvent::from_jobject(obj))
          }
          Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
        }
      }
    } else if __sig == "onKeyUp(ILandroid/view/KeyEvent;)Z" &&
      __args.length() >= 2 {
      match on_key_up {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 : KeyEvent? = match __args[1] {
            None => None
            Some(obj) => Some(KeyEvent::from_jobject(obj))
          }
          Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
        }
      }
    } else if __sig == "onKeyMultiple(IILandroid/view/KeyEvent;)Z" &&
      __args.length() >= 3 {
      match on_key_multiple {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => {
          let __a0 = @JniRuntime.unbox_int(__args[0])
          let __a1 = @JniRuntime.unbox_int(__args[1])
          let __a2 : KeyEvent? = match __args[2] {
            None => None
            Some(obj) => Some(KeyEvent::from_jobject(obj))
          }
          Some(@JniRuntime.box_bool(__cb(__a0, __a1, __a2)))
        }
      }
    } else {
      None
    }
  })
  KeyEvent_Callback::from_jobject(__proxy)
}
