///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod>
/// java: android.view.inputmethod.InputMethod
pub struct InputMethod(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethod with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethod with fn from_jobject(obj) {
  InputMethod(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethod with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethod")
}

///|
pub impl Eq for InputMethod with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethod with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethod with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethod with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethod with Eq::{equal, not_equal}

///|
pub extend InputMethod with Hash::{hash_combine, hash}

///|
pub extend InputMethod with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethod with fn to_repr(self) {
  @debug.Repr::opaque_("InputMethod", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputMethod with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethod {
  fn as_input_method(Self) -> InputMethod
}

///|
pub impl IsInputMethod for InputMethod with fn as_input_method(self) {
  self
}

///|
pub extend InputMethod with IsInputMethod::{as_input_method}

///|
pub impl @JavaLang.IsObject for InputMethod with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethod with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#SERVICE_INTERFACE>
pub const InputMethod_SERVICE_INTERFACE : String = "android.view.InputMethod"

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#SERVICE_META_DATA>
pub const InputMethod_SERVICE_META_DATA : String = "android.view.im"

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#SHOW_EXPLICIT>
pub const InputMethod_SHOW_EXPLICIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#SHOW_FORCED>
pub const InputMethod_SHOW_FORCED : Int32 = 2

///|
let m_input_method__attach_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"attachToken", b"(Landroid/os/IBinder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#attachToken(android.os.IBinder)>
pub fn[T : @AndroidOs.IsIBinder] InputMethod::attach_token(
  self : InputMethod,
  arg0 : T,
) -> Unit {
  m_input_method__attach_token.invoke_void_obj(
    self.0,
    arg0.as_i_binder().as_jobject(),
  )
}

///|
let m_input_method__bind_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"bindInput", b"(Landroid/view/inputmethod/InputBinding;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#bindInput(android.view.inputmethod.InputBinding)>
pub fn[T : IsInputBinding] InputMethod::bind_input(
  self : InputMethod,
  arg0 : T,
) -> Unit {
  m_input_method__bind_input.invoke_void_obj(
    self.0,
    arg0.as_input_binding().as_jobject(),
  )
}

///|
let m_input_method__change_input_method_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"changeInputMethodSubtype", b"(Landroid/view/inputmethod/InputMethodSubtype;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#changeInputMethodSubtype(android.view.inputmethod.InputMethodSubtype)>
pub fn[T : IsInputMethodSubtype] InputMethod::change_input_method_subtype(
  self : InputMethod,
  arg0 : T,
) -> Unit {
  m_input_method__change_input_method_subtype.invoke_void_obj(
    self.0,
    arg0.as_input_method_subtype().as_jobject(),
  )
}

///|
let m_input_method__create_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"createSession", b"(Landroid/view/inputmethod/InputMethod$SessionCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#createSession(android.view.inputmethod.InputMethod.SessionCallback)>
pub fn[T : IsInputMethod_SessionCallback] InputMethod::create_session(
  self : InputMethod,
  arg0 : T,
) -> Unit {
  m_input_method__create_session.invoke_void_obj(
    self.0,
    arg0.as_input_method_session_callback().as_jobject(),
  )
}

///|
let m_input_method__hide_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"hideSoftInput", b"(ILandroid/os/ResultReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#hideSoftInput(int,%20android.os.ResultReceiver)>
pub fn[T : @AndroidOs.IsResultReceiver] InputMethod::hide_soft_input(
  self : InputMethod,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_input_method__hide_soft_input.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_result_receiver().as_jobject(),
  )
}

///|
let m_input_method__restart_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"restartInput", b"(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#restartInput(android.view.inputmethod.InputConnection,%20android.view.inputmethod.EditorInfo)>
pub fn[T0 : IsInputConnection, T1 : IsEditorInfo] InputMethod::restart_input(
  self : InputMethod,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_input_method__restart_input.invoke_void_obj_obj(
    self.0,
    arg0.as_input_connection().as_jobject(),
    arg1.as_editor_info().as_jobject(),
  )
}

///|
let m_input_method__revoke_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"revokeSession", b"(Landroid/view/inputmethod/InputMethodSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#revokeSession(android.view.inputmethod.InputMethodSession)>
pub fn[T : IsInputMethodSession] InputMethod::revoke_session(
  self : InputMethod,
  arg0 : T,
) -> Unit {
  m_input_method__revoke_session.invoke_void_obj(
    self.0,
    arg0.as_input_method_session().as_jobject(),
  )
}

///|
let m_input_method__set_session_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"setSessionEnabled", b"(Landroid/view/inputmethod/InputMethodSession;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#setSessionEnabled(android.view.inputmethod.InputMethodSession,%20boolean)>
pub fn[T : IsInputMethodSession] InputMethod::set_session_enabled(
  self : InputMethod,
  arg0 : T,
  arg1 : Bool,
) -> Unit {
  let args = m_input_method__set_session_enabled.borrow_args(2)
  let held0 = arg0.as_input_method_session().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, arg1)
  m_input_method__set_session_enabled.invoke_void(self.0, args)
  m_input_method__set_session_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_input_method__show_soft_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"showSoftInput", b"(ILandroid/os/ResultReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#showSoftInput(int,%20android.os.ResultReceiver)>
pub fn[T : @AndroidOs.IsResultReceiver] InputMethod::show_soft_input(
  self : InputMethod,
  arg0 : Int32,
  arg1 : T,
) -> Unit {
  m_input_method__show_soft_input.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_result_receiver().as_jobject(),
  )
}

///|
let m_input_method__start_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"startInput", b"(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#startInput(android.view.inputmethod.InputConnection,%20android.view.inputmethod.EditorInfo)>
pub fn[T0 : IsInputConnection, T1 : IsEditorInfo] InputMethod::start_input(
  self : InputMethod,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_input_method__start_input.invoke_void_obj_obj(
    self.0,
    arg0.as_input_connection().as_jobject(),
    arg1.as_editor_info().as_jobject(),
  )
}

///|
let m_input_method__unbind_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod", b"unbindInput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod#unbindInput()>
pub fn InputMethod::unbind_input(self : InputMethod) -> Unit {
  m_input_method__unbind_input.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethod::cast(obj : T) -> InputMethod? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.inputmethod.InputMethod`.
pub fn InputMethod::implement(
  attach_token? : (@AndroidOs.IBinder?) -> Unit raise?,
  bind_input? : (InputBinding?) -> Unit raise?,
  unbind_input? : () -> Unit raise?,
  start_input? : (InputConnection?, EditorInfo?) -> Unit raise?,
  restart_input? : (InputConnection?, EditorInfo?) -> Unit raise?,
  create_session? : (InputMethod_SessionCallback?) -> Unit raise?,
  set_session_enabled? : (InputMethodSession?, Bool) -> Unit raise?,
  revoke_session? : (InputMethodSession?) -> Unit raise?,
  show_soft_input? : (Int32, @AndroidOs.ResultReceiver?) -> Unit raise?,
  hide_soft_input? : (Int32, @AndroidOs.ResultReceiver?) -> Unit raise?,
  change_input_method_subtype? : (InputMethodSubtype?) -> Unit raise?,
) -> InputMethod raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/inputmethod/InputMethod"],
    (__sig, __args) => {
      if __sig == "attachToken(Landroid/os/IBinder;)V" && __args.length() >= 1 {
        match attach_token {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidOs.IBinder? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "bindInput(Landroid/view/inputmethod/InputBinding;)V" &&
        __args.length() >= 1 {
        match bind_input {
          None => None
          Some(__cb) => {
            let __a0 : InputBinding? = match __args[0] {
              None => None
              Some(obj) => Some(InputBinding::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "unbindInput()V" {
        match unbind_input {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig ==
        "startInput(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V" &&
        __args.length() >= 2 {
        match start_input {
          None => None
          Some(__cb) => {
            let __a0 : InputConnection? = match __args[0] {
              None => None
              Some(obj) => Some(InputConnection::from_jobject(obj))
            }
            let __a1 : EditorInfo? = match __args[1] {
              None => None
              Some(obj) => Some(EditorInfo::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "restartInput(Landroid/view/inputmethod/InputConnection;Landroid/view/inputmethod/EditorInfo;)V" &&
        __args.length() >= 2 {
        match restart_input {
          None => None
          Some(__cb) => {
            let __a0 : InputConnection? = match __args[0] {
              None => None
              Some(obj) => Some(InputConnection::from_jobject(obj))
            }
            let __a1 : EditorInfo? = match __args[1] {
              None => None
              Some(obj) => Some(EditorInfo::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "createSession(Landroid/view/inputmethod/InputMethod$SessionCallback;)V" &&
        __args.length() >= 1 {
        match create_session {
          None => None
          Some(__cb) => {
            let __a0 : InputMethod_SessionCallback? = match __args[0] {
              None => None
              Some(obj) => Some(InputMethod_SessionCallback::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "setSessionEnabled(Landroid/view/inputmethod/InputMethodSession;Z)V" &&
        __args.length() >= 2 {
        match set_session_enabled {
          None => None
          Some(__cb) => {
            let __a0 : InputMethodSession? = match __args[0] {
              None => None
              Some(obj) => Some(InputMethodSession::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_bool(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "revokeSession(Landroid/view/inputmethod/InputMethodSession;)V" &&
        __args.length() >= 1 {
        match revoke_session {
          None => None
          Some(__cb) => {
            let __a0 : InputMethodSession? = match __args[0] {
              None => None
              Some(obj) => Some(InputMethodSession::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "showSoftInput(ILandroid/os/ResultReceiver;)V" &&
        __args.length() >= 2 {
        match show_soft_input {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : @AndroidOs.ResultReceiver? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.ResultReceiver::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "hideSoftInput(ILandroid/os/ResultReceiver;)V" &&
        __args.length() >= 2 {
        match hide_soft_input {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : @AndroidOs.ResultReceiver? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.ResultReceiver::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "changeInputMethodSubtype(Landroid/view/inputmethod/InputMethodSubtype;)V" &&
        __args.length() >= 1 {
        match change_input_method_subtype {
          None => None
          Some(__cb) => {
            let __a0 : InputMethodSubtype? = match __args[0] {
              None => None
              Some(obj) => Some(InputMethodSubtype::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  InputMethod::from_jobject(__proxy)
}
