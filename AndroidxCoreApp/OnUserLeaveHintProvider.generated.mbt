///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnUserLeaveHintProvider>
/// java: androidx.core.app.OnUserLeaveHintProvider
pub struct OnUserLeaveHintProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnUserLeaveHintProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnUserLeaveHintProvider with fn from_jobject(
  obj,
) {
  OnUserLeaveHintProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnUserLeaveHintProvider with fn static_class_name() {
  Some(b"androidx/core/app/OnUserLeaveHintProvider")
}

///|
pub impl Eq for OnUserLeaveHintProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnUserLeaveHintProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnUserLeaveHintProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnUserLeaveHintProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnUserLeaveHintProvider with Eq::{equal, not_equal}

///|
pub extend OnUserLeaveHintProvider with Hash::{hash_combine, hash}

///|
pub extend OnUserLeaveHintProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnUserLeaveHintProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnUserLeaveHintProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnUserLeaveHintProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnUserLeaveHintProvider {
  fn as_on_user_leave_hint_provider(Self) -> OnUserLeaveHintProvider
}

///|
pub impl IsOnUserLeaveHintProvider for OnUserLeaveHintProvider with fn as_on_user_leave_hint_provider(
  self,
) {
  self
}

///|
pub extend OnUserLeaveHintProvider with IsOnUserLeaveHintProvider::{
  as_on_user_leave_hint_provider,
}

///|
pub impl @JavaLang.IsObject for OnUserLeaveHintProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnUserLeaveHintProvider with @JavaLang.IsObject::{as_object}

///|
let m_on_user_leave_hint_provider__add_on_user_leave_hint_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnUserLeaveHintProvider", b"addOnUserLeaveHintListener", b"(Ljava/lang/Runnable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnUserLeaveHintProvider#addOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] OnUserLeaveHintProvider::add_on_user_leave_hint_listener(
  self : OnUserLeaveHintProvider,
  listener : T,
) -> Unit {
  m_on_user_leave_hint_provider__add_on_user_leave_hint_listener.invoke_void_obj(
    self.0,
    listener.as_runnable().as_jobject(),
  )
}

///|
let m_on_user_leave_hint_provider__remove_on_user_leave_hint_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnUserLeaveHintProvider", b"removeOnUserLeaveHintListener",
  b"(Ljava/lang/Runnable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnUserLeaveHintProvider#removeOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] OnUserLeaveHintProvider::remove_on_user_leave_hint_listener(
  self : OnUserLeaveHintProvider,
  listener : T,
) -> Unit {
  m_on_user_leave_hint_provider__remove_on_user_leave_hint_listener.invoke_void_obj(
    self.0,
    listener.as_runnable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnUserLeaveHintProvider::cast(
  obj : T,
) -> OnUserLeaveHintProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.OnUserLeaveHintProvider`.
pub fn OnUserLeaveHintProvider::implement(
  add_on_user_leave_hint_listener? : (@JavaLang.Runnable) -> Unit raise?,
  remove_on_user_leave_hint_listener? : (@JavaLang.Runnable) -> Unit raise?,
) -> OnUserLeaveHintProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/OnUserLeaveHintProvider"],
    (__sig, __args) => {
      if __sig == "addOnUserLeaveHintListener(Ljava/lang/Runnable;)V" &&
        __args.length() >= 1 {
        match add_on_user_leave_hint_listener {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.Runnable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaLang.Runnable::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "removeOnUserLeaveHintListener(Ljava/lang/Runnable;)V" &&
        __args.length() >= 1 {
        match remove_on_user_leave_hint_listener {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.Runnable = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaLang.Runnable::from_jobject(obj)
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
  OnUserLeaveHintProvider::from_jobject(__proxy)
}
