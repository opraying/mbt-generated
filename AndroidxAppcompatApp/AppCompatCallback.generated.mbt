///|
/// Implemented this in order for AppCompat to be able to callback in certain situations.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatCallback>
/// java: androidx.appcompat.app.AppCompatCallback
pub struct AppCompatCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatCallback with fn from_jobject(obj) {
  AppCompatCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatCallback with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatCallback")
}

///|
pub impl Eq for AppCompatCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatCallback with Eq::{equal, not_equal}

///|
pub extend AppCompatCallback with Hash::{hash_combine, hash}

///|
pub extend AppCompatCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AppCompatCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppCompatCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatCallback {
  fn as_app_compat_callback(Self) -> AppCompatCallback
}

///|
pub impl IsAppCompatCallback for AppCompatCallback with fn as_app_compat_callback(
  self,
) {
  self
}

///|
pub extend AppCompatCallback with IsAppCompatCallback::{as_app_compat_callback}

///|
pub impl @JavaLang.IsObject for AppCompatCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatCallback with @JavaLang.IsObject::{as_object}

///|
let m_app_compat_callback__on_support_action_mode_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatCallback", b"onSupportActionModeFinished", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Called when a support action mode has finished.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatCallback#onSupportActionModeFinished(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatCallback::on_support_action_mode_finished(
  self : AppCompatCallback,
  mode : T,
) -> Unit {
  m_app_compat_callback__on_support_action_mode_finished.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_callback__on_support_action_mode_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatCallback", b"onSupportActionModeStarted", b"(Landroidx/appcompat/view/ActionMode;)V",
  false,
)

///|
/// Called when a support action mode has been started.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatCallback#onSupportActionModeStarted(androidx.appcompat.view.ActionMode)>
pub fn[T : @AndroidxAppcompatView.IsActionMode] AppCompatCallback::on_support_action_mode_started(
  self : AppCompatCallback,
  mode : T,
) -> Unit {
  m_app_compat_callback__on_support_action_mode_started.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_app_compat_callback__on_window_starting_support_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatCallback", b"onWindowStartingSupportActionMode",
  b"(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;",
  false,
)

///|
/// Called when a support action mode is being started for this window.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatCallback#onWindowStartingSupportActionMode(androidx.appcompat.view.ActionMode.Callback)>
pub fn[T : @AndroidxAppcompatView.IsActionMode_Callback] AppCompatCallback::on_window_starting_support_action_mode(
  self : AppCompatCallback,
  callback : T,
) -> @AndroidxAppcompatView.ActionMode? {
  let value = m_app_compat_callback__on_window_starting_support_action_mode.invoke_obj_obj(
    self.0,
    callback.as_action_mode_callback().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatCallback::cast(
  obj : T,
) -> AppCompatCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.AppCompatCallback`.
pub fn AppCompatCallback::implement(
  on_support_action_mode_started? : (@AndroidxAppcompatView.ActionMode?) -> Unit raise?,
  on_support_action_mode_finished? : (@AndroidxAppcompatView.ActionMode?) -> Unit raise?,
  on_window_starting_support_action_mode? : (
    @AndroidxAppcompatView.ActionMode_Callback?,
  ) -> @AndroidxAppcompatView.ActionMode? raise?,
) -> AppCompatCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/AppCompatCallback"],
    (__sig, __args) => {
      if __sig ==
        "onSupportActionModeStarted(Landroidx/appcompat/view/ActionMode;)V" &&
        __args.length() >= 1 {
        match on_support_action_mode_started {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatView.ActionMode? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onSupportActionModeFinished(Landroidx/appcompat/view/ActionMode;)V" &&
        __args.length() >= 1 {
        match on_support_action_mode_finished {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatView.ActionMode? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidxAppcompatView.ActionMode::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onWindowStartingSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;" &&
        __args.length() >= 1 {
        match on_window_starting_support_action_mode {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatView.ActionMode_Callback? = match
              __args[0] {
              None => None
              Some(obj) =>
                Some(
                  @AndroidxAppcompatView.ActionMode_Callback::from_jobject(obj),
                )
            }
            match __cb(__a0) {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
          }
        }
      } else {
        None
      }
    },
  )
  AppCompatCallback::from_jobject(__proxy)
}
