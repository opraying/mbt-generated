///|
/// Instance of AppComponentFactory for support libraries.
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory>
/// java: androidx.core.app.CoreComponentFactory
pub struct CoreComponentFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory with fn from_jobject(
  obj,
) {
  CoreComponentFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for CoreComponentFactory with fn static_class_name() {
  Some(b"androidx/core/app/CoreComponentFactory")
}

///|
pub impl Eq for CoreComponentFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CoreComponentFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CoreComponentFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CoreComponentFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CoreComponentFactory with Eq::{equal, not_equal}

///|
pub extend CoreComponentFactory with Hash::{hash_combine, hash}

///|
pub extend CoreComponentFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for CoreComponentFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CoreComponentFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CoreComponentFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsCoreComponentFactory {
  fn as_core_component_factory(Self) -> CoreComponentFactory
}

///|
pub impl IsCoreComponentFactory for CoreComponentFactory with fn as_core_component_factory(
  self,
) {
  self
}

///|
pub extend CoreComponentFactory with IsCoreComponentFactory::{
  as_core_component_factory,
}

///|
pub impl @AndroidApp.IsAppComponentFactory for CoreComponentFactory with fn as_app_component_factory(
  self,
) {
  @AndroidApp.AppComponentFactory::from_jobject(self.0)
}

///|
pub extend CoreComponentFactory with @AndroidApp.IsAppComponentFactory::{
  as_app_component_factory,
}

///|
pub impl @JavaLang.IsObject for CoreComponentFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CoreComponentFactory with @JavaLang.IsObject::{as_object}

///|
let m_core_component_factory__instantiate_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"instantiateActivity", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Activity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#instantiateActivity(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreComponentFactory::instantiate_activity(
  self : CoreComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Activity? raise @JniRuntime.JniError {
  let args = m_core_component_factory__instantiate_activity.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_component_factory__instantiate_activity.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_component_factory__instantiate_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Activity::from_jobject(obj))
  }
}

///|
let m_core_component_factory__instantiate_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"instantiateApplication", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/app/Application;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#instantiateApplication(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreComponentFactory::instantiate_application(
  self : CoreComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidApp.Application? raise @JniRuntime.JniError {
  let args = m_core_component_factory__instantiate_application.borrow_args(2)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_component_factory__instantiate_application.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_component_factory__instantiate_application.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Application::from_jobject(obj))
  }
}

///|
let m_core_component_factory__instantiate_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"instantiateProvider", b"(Ljava/lang/ClassLoader;Ljava/lang/String;)Landroid/content/ContentProvider;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#instantiateProvider(java.lang.ClassLoader,%20java.lang.String)>
pub fn[T : @JavaLang.IsClassLoader] CoreComponentFactory::instantiate_provider(
  self : CoreComponentFactory,
  cl : T,
  class_name : String,
) -> @AndroidContent.ContentProvider? raise @JniRuntime.JniError {
  let args = m_core_component_factory__instantiate_provider.borrow_args(2)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let value = m_core_component_factory__instantiate_provider.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_component_factory__instantiate_provider.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.ContentProvider::from_jobject(obj))
  }
}

///|
let m_core_component_factory__instantiate_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"instantiateReceiver", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/content/BroadcastReceiver;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#instantiateReceiver(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreComponentFactory::instantiate_receiver(
  self : CoreComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidContent.BroadcastReceiver? raise @JniRuntime.JniError {
  let args = m_core_component_factory__instantiate_receiver.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_component_factory__instantiate_receiver.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_component_factory__instantiate_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.BroadcastReceiver::from_jobject(obj))
  }
}

///|
let m_core_component_factory__instantiate_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"instantiateService", b"(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Intent;)Landroid/app/Service;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#instantiateService(java.lang.ClassLoader,%20java.lang.String,%20android.content.Intent)>
pub fn[T0 : @JavaLang.IsClassLoader, T2 : @AndroidContent.IsIntent] CoreComponentFactory::instantiate_service(
  self : CoreComponentFactory,
  cl : T0,
  class_name : String,
  intent : T2,
) -> @AndroidApp.Service? raise @JniRuntime.JniError {
  let args = m_core_component_factory__instantiate_service.borrow_args(3)
  let held0 = cl.as_class_loader().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, class_name)
  let held2 = intent.as_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_core_component_factory__instantiate_service.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_core_component_factory__instantiate_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.Service::from_jobject(obj))
  }
}

///|
let m_core_component_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/CoreComponentFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/CoreComponentFactory#CoreComponentFactory()>
pub fn CoreComponentFactory::new() -> CoreComponentFactory {
  let made = m_core_component_factory__new.invoke_new_0()
  match made {
    Some(obj) => CoreComponentFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CoreComponentFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CoreComponentFactory::cast(
  obj : T,
) -> CoreComponentFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Selects the class loader which will be used by the platform to instantiate app components.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppComponentFactory#instantiateClassLoader(java.lang.ClassLoader,%20android.content.pm.ApplicationInfo)>
pub fn[T0 : @JavaLang.IsClassLoader, T1 : @AndroidContentPm.IsApplicationInfo] CoreComponentFactory::instantiate_class_loader(
  self : CoreComponentFactory,
  cl : T0,
  a_info : T1,
) -> @JavaLang.ClassLoader raise @JniRuntime.JniError {
  self.as_app_component_factory().instantiate_class_loader(cl, a_info)
}
