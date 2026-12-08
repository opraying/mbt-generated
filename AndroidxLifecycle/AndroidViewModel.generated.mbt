///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AndroidViewModel>
/// java: androidx.lifecycle.AndroidViewModel
pub struct AndroidViewModel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel with fn from_jobject(obj) {
  AndroidViewModel(obj)
}

///|
pub impl @JniRuntime.JavaObject for AndroidViewModel with fn static_class_name() {
  Some(b"androidx/lifecycle/AndroidViewModel")
}

///|
pub impl Eq for AndroidViewModel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AndroidViewModel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AndroidViewModel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AndroidViewModel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AndroidViewModel with Eq::{equal, not_equal}

///|
pub extend AndroidViewModel with Hash::{hash_combine, hash}

///|
pub extend AndroidViewModel with Show::{output, to_string}

///|
pub impl @debug.Debug for AndroidViewModel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AndroidViewModel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AndroidViewModel with @debug.Debug::{to_repr}

///|
pub(open) trait IsAndroidViewModel {
  fn as_android_view_model(Self) -> AndroidViewModel
}

///|
pub impl IsAndroidViewModel for AndroidViewModel with fn as_android_view_model(
  self,
) {
  self
}

///|
pub extend AndroidViewModel with IsAndroidViewModel::{as_android_view_model}

///|
pub impl IsViewModel for AndroidViewModel with fn as_view_model(self) {
  ViewModel::from_jobject(self.0)
}

///|
pub extend AndroidViewModel with IsViewModel::{as_view_model}

///|
pub impl @JavaLang.IsObject for AndroidViewModel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AndroidViewModel with @JavaLang.IsObject::{as_object}

///|
let m_android_view_model__application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AndroidViewModel", b"getApplication", b"()Landroid/app/Application;",
  false,
)

///|
/// signature: <T:Landroid/app/Application;>()TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AndroidViewModel#getApplication()>
pub fn AndroidViewModel::application(
  self : AndroidViewModel,
) -> @AndroidApp.Application {
  let value = m_android_view_model__application.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidApp.Application::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidApp.Application::from_jobject(obj)
  }
}

///|
let m_android_view_model__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/AndroidViewModel", b"<init>", b"(Landroid/app/Application;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/AndroidViewModel#AndroidViewModel(android.app.Application)>
pub fn[T : @AndroidApp.IsApplication] AndroidViewModel::new(
  application : T,
) -> AndroidViewModel {
  let made = m_android_view_model__new.invoke_new_obj(
    application.as_application().as_jobject(),
  )
  match made {
    Some(obj) => AndroidViewModel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidViewModel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AndroidViewModel::cast(
  obj : T,
) -> AndroidViewModel? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#onCleared()>
pub fn AndroidViewModel::on_cleared(self : AndroidViewModel) -> Unit {
  self.as_view_model().on_cleared()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.String,%20java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] AndroidViewModel::add_closeable_string_auto_closeable(
  self : AndroidViewModel,
  key : String,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable_string_auto_closeable(key, closeable)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#addCloseable(java.lang.AutoCloseable)>
pub fn[T : @JavaLang.IsAutoCloseable] AndroidViewModel::add_closeable(
  self : AndroidViewModel,
  closeable : T,
) -> Unit {
  self.as_view_model().add_closeable(closeable)
}

///|
/// signature: <T::Ljava/lang/AutoCloseable;>(Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModel#getCloseable(java.lang.String)>
pub fn AndroidViewModel::get_closeable(
  self : AndroidViewModel,
  key : String,
) -> @JavaLang.AutoCloseable? {
  self.as_view_model().get_closeable(key)
}
