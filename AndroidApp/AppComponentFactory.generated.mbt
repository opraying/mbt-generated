///|
/// Interface used to control the instantiation of manifest elements.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory>
/// java: android.app.AppComponentFactory
pub struct AppComponentFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppComponentFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppComponentFactory with fn from_jobject(
  obj,
) {
  AppComponentFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppComponentFactory with fn static_class_name() {
  Some(b"android/app/AppComponentFactory")
}

///|
pub impl Eq for AppComponentFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppComponentFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppComponentFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppComponentFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppComponentFactory with Eq::{equal, not_equal}

///|
pub extend AppComponentFactory with Hash::{hash_combine, hash}

///|
pub extend AppComponentFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for AppComponentFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppComponentFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppComponentFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppComponentFactory {
  fn as_app_component_factory(Self) -> AppComponentFactory
}

///|
pub impl IsAppComponentFactory for AppComponentFactory with fn as_app_component_factory(
  self,
) {
  self
}

///|
pub extend AppComponentFactory with IsAppComponentFactory::{
  as_app_component_factory,
}

///|
pub impl @JavaLang.IsObject for AppComponentFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppComponentFactory with @JavaLang.IsObject::{as_object}

///|
let m_app_component_factory__instantiate_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateActivity", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Allows application to override the creation of activities.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateActivity(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] AppComponentFactory::instantiate_activity(
  self : AppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2?,
) -> Activity raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_app_component_factory__instantiate_activity.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_app_component_factory__instantiate_activity.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_component_factory__instantiate_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Activity::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Activity::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_activity_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_app_component_factory__instantiate_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateApplication", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/app/Application;",
  false,
)

///|
/// Allows application to override the creation of the application object.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateApplication(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] AppComponentFactory::instantiate_application(
  self : AppComponentFactory,
  cl : T,
  class_name : String,
) -> Application raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_app_component_factory__instantiate_application.borrow_args(2)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_app_component_factory__instantiate_application.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_component_factory__instantiate_application.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Application::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Application::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_application_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_app_component_factory__instantiate_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateClassLoader", b"(Ljava/lang/ClassLoader;Landroid/content/pm/ApplicationInfo;)Ljava/lang/ClassLoader;",
  false,
)

///|
/// Selects the class loader which will be used by the platform to instantiate app components.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateClassLoader(java.lang.ClassLoader,%20android.content.pm.ApplicationInfo)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @AndroidContentPm.IsApplicationInfo] AppComponentFactory::instantiate_class_loader(
  self : AppComponentFactory,
  cl : T0,
  a_info : T1,
) -> @JavaLang.ClassLoader raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_app_component_factory__instantiate_class_loader.invoke_obj_obj_obj(
    self.0,
    cl.as_class_loader().as_jobject(),
    a_info.as_application_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.ClassLoader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.ClassLoader::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_class_loader_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_app_component_factory__instantiate_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateProvider", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/content/ContentProvider;",
  false,
)

///|
/// Allows application to override the creation of providers.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateProvider(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] AppComponentFactory::instantiate_provider(
  self : AppComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidContent.ContentProvider raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_app_component_factory__instantiate_provider.borrow_args(2)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_app_component_factory__instantiate_provider.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_component_factory__instantiate_provider.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ContentProvider::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ContentProvider::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_provider_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_app_component_factory__instantiate_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateReceiver", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/content/BroadcastReceiver;",
  false,
)

///|
/// Allows application to override the creation of receivers.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateReceiver(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] AppComponentFactory::instantiate_receiver(
  self : AppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2?,
) -> @AndroidContent.BroadcastReceiver raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_app_component_factory__instantiate_receiver.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_app_component_factory__instantiate_receiver.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_component_factory__instantiate_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.BroadcastReceiver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.BroadcastReceiver::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_receiver_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_app_component_factory__instantiate_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"instantiateService", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Service;",
  false,
)

///|
/// Allows application to override the creation of services.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateService(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] AppComponentFactory::instantiate_service(
  self : AppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2?,
) -> Service raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_app_component_factory__instantiate_service.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_app_component_factory__instantiate_service.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_app_component_factory__instantiate_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      Service::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Service::from_jobject(obj)
  }
}

///|
pub fn AppComponentFactory::instantiate_service_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_app_component_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppComponentFactory", b"<init>", b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#AppComponentFactory()>
pub fn AppComponentFactory::new() -> AppComponentFactory raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_app_component_factory__new.invoke_new_0()
  match made {
    Some(obj) => AppComponentFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppComponentFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AppComponentFactory::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppComponentFactory::cast(
  obj : T,
) -> AppComponentFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
