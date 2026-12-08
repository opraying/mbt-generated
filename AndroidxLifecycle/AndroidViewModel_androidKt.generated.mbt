///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AndroidViewModel_androidKt>
/// java: androidx.lifecycle.AndroidViewModel_androidKt
pub struct AndroidViewModel_androidKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel_androidKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel_androidKt with fn from_jobject(
  obj,
) {
  AndroidViewModel_androidKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel_androidKt with fn static_class_name() {
  Some(b"androidx/lifecycle/AndroidViewModel_androidKt")
}

///|
pub impl Eq for AndroidViewModel_androidKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AndroidViewModel_androidKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AndroidViewModel_androidKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AndroidViewModel_androidKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AndroidViewModel_androidKt with Eq::{equal, not_equal}

///|
pub extend AndroidViewModel_androidKt with Hash::{hash_combine, hash}

///|
pub extend AndroidViewModel_androidKt with Show::{output, to_string}

///|
pub impl @debug.Debug for AndroidViewModel_androidKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AndroidViewModel_androidKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AndroidViewModel_androidKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsAndroidViewModel_androidKt {
  fn as_android_view_model_android_kt(Self) -> AndroidViewModel_androidKt
}

///|
pub impl IsAndroidViewModel_androidKt for AndroidViewModel_androidKt with fn as_android_view_model_android_kt(
  self,
) {
  self
}

///|
pub extend AndroidViewModel_androidKt with IsAndroidViewModel_androidKt::{
  as_android_view_model_android_kt,
}

///|
pub impl @JavaLang.IsObject for AndroidViewModel_androidKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AndroidViewModel_androidKt with @JavaLang.IsObject::{as_object}

///|
let m_android_view_model_android_kt__get_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AndroidViewModel_androidKt", b"getApplication", b"(Landroidx/lifecycle/AndroidViewModel;)Landroid/app/Application;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AndroidViewModel_androidKt#getApplication(androidx.lifecycle.AndroidViewModel)>
pub fn[T : IsAndroidViewModel] AndroidViewModel_androidKt::get_application(
  receiver : T,
) -> @AndroidApp.Application {
  let value = m_android_view_model_android_kt__get_application.invoke_static_obj_obj(
    receiver.as_android_view_model().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Application::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Application::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AndroidViewModel_androidKt::cast(
  obj : T,
) -> AndroidViewModel_androidKt? {
  @JniRuntime.cast(obj.as_jobject())
}
