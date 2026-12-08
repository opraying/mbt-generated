///|
/// Version of `android.app.AppComponentFactory` that works with androidx libraries.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory>
/// java: androidx.core.app.AppComponentFactory
pub struct CoreAppComponentFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoreAppComponentFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoreAppComponentFactory with fn from_jobject(
  obj,
) {
  CoreAppComponentFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoreAppComponentFactory with fn static_class_name() {
  Some(b"androidx/core/app/AppComponentFactory")
}

///|
pub impl Eq for CoreAppComponentFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoreAppComponentFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoreAppComponentFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoreAppComponentFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoreAppComponentFactory with Eq::{equal, not_equal}

///|
pub extend CoreAppComponentFactory with Hash::{hash_combine, hash}

///|
pub extend CoreAppComponentFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for CoreAppComponentFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoreAppComponentFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoreAppComponentFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoreAppComponentFactory {
  fn as_core_app_component_factory(Self) -> CoreAppComponentFactory
}

///|
pub impl IsCoreAppComponentFactory for CoreAppComponentFactory with fn as_core_app_component_factory(
  self,
) {
  self
}

///|
pub extend CoreAppComponentFactory with IsCoreAppComponentFactory::{
  as_core_app_component_factory,
}

///|
pub impl @AndroidApp.IsAppComponentFactory for CoreAppComponentFactory with fn as_app_component_factory(
  self,
) {
  @AndroidApp.AppComponentFactory::from_jobject(self.0)
}

///|
pub extend CoreAppComponentFactory with @AndroidApp.IsAppComponentFactory::{
  as_app_component_factory,
}

///|
pub impl @JavaLang.IsObject for CoreAppComponentFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoreAppComponentFactory with @JavaLang.IsObject::{as_object}

///|
let m_core_app_component_factory__instantiate_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateActivity", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateActivity(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_activity(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Activity? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_activity.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_activity.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Activity::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_activity_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateActivityCompat", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Allows application to override the creation of activities.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateActivityCompat(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_activity_compat(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Activity? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_activity_compat.borrow_args(
    3,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_activity_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_activity_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Activity::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateApplication", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/app/Application;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateApplication(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreAppComponentFactory::instantiate_application(
  self : CoreAppComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidApp.Application? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_application.borrow_args(
    2,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_app_component_factory__instantiate_application.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_application.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Application::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_application_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateApplicationCompat", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/app/Application;",
  false,
)

///|
/// Allows application to override the creation of the application object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateApplicationCompat(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreAppComponentFactory::instantiate_application_compat(
  self : CoreAppComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidApp.Application? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_application_compat.borrow_args(
    2,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_app_component_factory__instantiate_application_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_application_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Application::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateProvider", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/content/ContentProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateProvider(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreAppComponentFactory::instantiate_provider(
  self : CoreAppComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidContent.ContentProvider? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_provider.borrow_args(2)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_app_component_factory__instantiate_provider.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_provider.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ContentProvider::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_provider_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateProviderCompat", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/content/ContentProvider;",
  false,
)

///|
/// Allows application to override the creation of providers.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateProviderCompat(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreAppComponentFactory::instantiate_provider_compat(
  self : CoreAppComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidContent.ContentProvider? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_provider_compat.borrow_args(
    2,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_app_component_factory__instantiate_provider_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_provider_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ContentProvider::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateReceiver", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/content/BroadcastReceiver;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateReceiver(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_receiver(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidContent.BroadcastReceiver? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_receiver.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_receiver.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.BroadcastReceiver::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_receiver_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateReceiverCompat", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/content/BroadcastReceiver;",
  false,
)

///|
/// Allows application to override the creation of receivers.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateReceiverCompat(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_receiver_compat(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidContent.BroadcastReceiver? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_receiver_compat.borrow_args(
    3,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_receiver_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_receiver_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.BroadcastReceiver::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateService", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Service;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateService(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_service(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Service? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_service.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_service.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Service::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__instantiate_service_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"instantiateServiceCompat", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Service;",
  false,
)

///|
/// Allows application to override the creation of services.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#instantiateServiceCompat(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreAppComponentFactory::instantiate_service_compat(
  self : CoreAppComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Service? raise @JniRuntime.JniError {
  let args = m_core_app_component_factory__instantiate_service_compat.borrow_args(
    3,
  )
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_app_component_factory__instantiate_service_compat.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_app_component_factory__instantiate_service_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Service::from_jobject(obj))
  }
}

///|
let m_core_app_component_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppComponentFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppComponentFactory#AppComponentFactory()>
pub fn CoreAppComponentFactory::new() -> CoreAppComponentFactory {
  let made = m_core_app_component_factory__new.invoke_new_0()
  match made {
    Some(obj) => CoreAppComponentFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CoreAppComponentFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CoreAppComponentFactory::cast(
  obj : T,
) -> CoreAppComponentFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Selects the class loader which will be used by the platform to instantiate app components.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateClassLoader(java.lang.ClassLoader,%20android.content.pm.ApplicationInfo)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @AndroidContentPm.IsApplicationInfo] CoreAppComponentFactory::instantiate_class_loader(
  self : CoreAppComponentFactory,
  cl : T0,
  a_info : T1,
) -> @JavaLang.ClassLoader raise @JniRuntime.JniError {
  self.as_app_component_factory().instantiate_class_loader(cl, a_info)
}
