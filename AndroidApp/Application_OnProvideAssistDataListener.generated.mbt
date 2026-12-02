/// Callback interface for use with `Application#registerOnProvideAssistDataListener` and `Application#unregisterOnProvideAssistDataListener`.
/// Docs: <https://developer.android.com/reference/android/app/Application.OnProvideAssistDataListener>
/// java: android.app.Application$OnProvideAssistDataListener
pub struct Application_OnProvideAssistDataListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Application_OnProvideAssistDataListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Application_OnProvideAssistDataListener with from_jobject(obj) {
  Application_OnProvideAssistDataListener(obj)
}

pub impl @JniRuntime.JavaObject for Application_OnProvideAssistDataListener with static_class_name() {
  Some(b"android/app/Application$OnProvideAssistDataListener")
}

pub impl Eq for Application_OnProvideAssistDataListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Application_OnProvideAssistDataListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Application_OnProvideAssistDataListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Application_OnProvideAssistDataListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Application_OnProvideAssistDataListener with Eq::{equal, not_equal}

pub extend Application_OnProvideAssistDataListener with Hash::{hash_combine, hash}

pub extend Application_OnProvideAssistDataListener with Show::{output, to_string}

pub impl @debug.Debug for Application_OnProvideAssistDataListener with to_repr(self) {
  @debug.Repr::opaque_("Application_OnProvideAssistDataListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend Application_OnProvideAssistDataListener with @debug.Debug::{to_repr}

pub(open) trait IsApplication_OnProvideAssistDataListener {
  as_application_on_provide_assist_data_listener(Self) -> Application_OnProvideAssistDataListener
}

pub impl IsApplication_OnProvideAssistDataListener for Application_OnProvideAssistDataListener with as_application_on_provide_assist_data_listener(self) {
  self
}

pub extend Application_OnProvideAssistDataListener with IsApplication_OnProvideAssistDataListener::{as_application_on_provide_assist_data_listener}

pub impl @JavaLang.IsObject for Application_OnProvideAssistDataListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Application_OnProvideAssistDataListener with @JavaLang.IsObject::{as_object}

let m_application_on_provide_assist_data_listener__on_provide_assist_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/app/Application$OnProvideAssistDataListener", b"onProvideAssistData", b"(Landroid/app/Activity;Landroid/os/Bundle;)V", false)
/// This is called when the user is requesting an assist, to build a full `Intent#ACTION_ASSIST` Intent with all of the context of the current application.
/// Docs: <https://developer.android.com/reference/android/app/Application.OnProvideAssistDataListener#onProvideAssistData(android.app.Activity,%20android.os.Bundle)>
pub fn[T0 : IsActivity, T1 : @AndroidOs.IsBundle] Application_OnProvideAssistDataListener::on_provide_assist_data(self : Application_OnProvideAssistDataListener, activity : T0, data : T1) -> Unit {
  let args = m_application_on_provide_assist_data_listener__on_provide_assist_data.borrow_args(2)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_application_on_provide_assist_data_listener__on_provide_assist_data.invoke_void(self.0, args)
  m_application_on_provide_assist_data_listener__on_provide_assist_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] Application_OnProvideAssistDataListener::cast(obj : T) -> Application_OnProvideAssistDataListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.app.Application$OnProvideAssistDataListener.onProvideAssistData`.
pub fn Application_OnProvideAssistDataListener::implement(on_provide_assist_data : (Activity?, @AndroidOs.Bundle?) -> Unit raise?) -> Application_OnProvideAssistDataListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/app/Application$OnProvideAssistDataListener"], (__sig, __args) => {
    if __sig == "onProvideAssistData(Landroid/app/Activity;Landroid/os/Bundle;)V" && __args.length() >= 2 {
      let __a0 : Activity? = match __args[0] {
        None => None
        Some(obj) => Some(Activity::from_jobject(obj))
      }
      let __a1 : @AndroidOs.Bundle? = match __args[1] {
        None => None
        Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
      }
      on_provide_assist_data(__a0, __a1)
      None
    } else {
      None
    }
  })
  Application_OnProvideAssistDataListener::from_jobject(__proxy)
}

