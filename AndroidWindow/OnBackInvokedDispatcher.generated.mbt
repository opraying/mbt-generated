///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedDispatcher>
/// java: android.window.OnBackInvokedDispatcher
pub struct OnBackInvokedDispatcher(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedDispatcher with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedDispatcher with fn from_jobject(
  obj,
) {
  OnBackInvokedDispatcher(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackInvokedDispatcher with fn static_class_name() {
  Some(b"android/window/OnBackInvokedDispatcher")
}

///|
pub impl Eq for OnBackInvokedDispatcher with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackInvokedDispatcher with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackInvokedDispatcher with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackInvokedDispatcher with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackInvokedDispatcher with Eq::{equal, not_equal}

///|
pub extend OnBackInvokedDispatcher with Hash::{hash_combine, hash}

///|
pub extend OnBackInvokedDispatcher with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackInvokedDispatcher with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackInvokedDispatcher",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackInvokedDispatcher with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackInvokedDispatcher {
  fn as_on_back_invoked_dispatcher(Self) -> OnBackInvokedDispatcher
}

///|
pub impl IsOnBackInvokedDispatcher for OnBackInvokedDispatcher with fn as_on_back_invoked_dispatcher(
  self,
) {
  self
}

///|
pub extend OnBackInvokedDispatcher with IsOnBackInvokedDispatcher::{
  as_on_back_invoked_dispatcher,
}

///|
pub impl @JavaLang.IsObject for OnBackInvokedDispatcher with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackInvokedDispatcher with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedDispatcher#PRIORITY_DEFAULT>
pub const OnBackInvokedDispatcher_PRIORITY_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedDispatcher#PRIORITY_OVERLAY>
pub const OnBackInvokedDispatcher_PRIORITY_OVERLAY : Int32 = 1000000

///|
let m_on_back_invoked_dispatcher__register_on_back_invoked_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackInvokedDispatcher", b"registerOnBackInvokedCallback", b"(ILandroid/window/OnBackInvokedCallback;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedDispatcher#registerOnBackInvokedCallback(int,%20android.window.OnBackInvokedCallback)>
pub fn[T : IsOnBackInvokedCallback] OnBackInvokedDispatcher::register_on_back_invoked_callback(
  self : OnBackInvokedDispatcher,
  arg0 : Int32,
  arg1 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_on_back_invoked_dispatcher__register_on_back_invoked_callback.invoke_void_i32_obj(
    self.0,
    arg0,
    arg1.as_on_back_invoked_callback().as_jobject(),
  )
}

///|
pub fn OnBackInvokedDispatcher::register_on_back_invoked_callback_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_on_back_invoked_dispatcher__unregister_on_back_invoked_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackInvokedDispatcher", b"unregisterOnBackInvokedCallback",
  b"(Landroid/window/OnBackInvokedCallback;)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedDispatcher#unregisterOnBackInvokedCallback(android.window.OnBackInvokedCallback)>
pub fn[T : IsOnBackInvokedCallback] OnBackInvokedDispatcher::unregister_on_back_invoked_callback(
  self : OnBackInvokedDispatcher,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_on_back_invoked_dispatcher__unregister_on_back_invoked_callback.invoke_void_obj(
    self.0,
    arg0.as_on_back_invoked_callback().as_jobject(),
  )
}

///|
pub fn OnBackInvokedDispatcher::unregister_on_back_invoked_callback_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackInvokedDispatcher::cast(
  obj : T,
) -> OnBackInvokedDispatcher? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.window.OnBackInvokedDispatcher`.
pub fn OnBackInvokedDispatcher::implement(
  register_on_back_invoked_callback? : (Int32, OnBackInvokedCallback) -> Unit raise?,
  unregister_on_back_invoked_callback? : (OnBackInvokedCallback) -> Unit raise?,
) -> OnBackInvokedDispatcher raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/window/OnBackInvokedDispatcher"],
    (__sig, __args) => {
      if __sig ==
        "registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V" &&
        __args.length() >= 2 {
        match register_on_back_invoked_callback {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : OnBackInvokedCallback = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                OnBackInvokedCallback::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => OnBackInvokedCallback::from_jobject(obj)
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V" &&
        __args.length() >= 1 {
        match unregister_on_back_invoked_callback {
          None => None
          Some(__cb) => {
            let __a0 : OnBackInvokedCallback = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                OnBackInvokedCallback::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => OnBackInvokedCallback::from_jobject(obj)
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
  OnBackInvokedDispatcher::from_jobject(__proxy)
}
