///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.OnRequeryFactory>
/// java: androidx.lifecycle.ViewModelProvider$OnRequeryFactory
pub struct ViewModelProvider_OnRequeryFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_OnRequeryFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_OnRequeryFactory with fn from_jobject(
  obj,
) {
  ViewModelProvider_OnRequeryFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_OnRequeryFactory with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$OnRequeryFactory")
}

///|
pub impl Eq for ViewModelProvider_OnRequeryFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_OnRequeryFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_OnRequeryFactory with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_OnRequeryFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_OnRequeryFactory with Eq::{equal, not_equal}

///|
pub extend ViewModelProvider_OnRequeryFactory with Hash::{hash_combine, hash}

///|
pub extend ViewModelProvider_OnRequeryFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelProvider_OnRequeryFactory with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewModelProvider_OnRequeryFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_OnRequeryFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelProvider_OnRequeryFactory {
  fn as_view_model_provider_on_requery_factory(Self) -> ViewModelProvider_OnRequeryFactory
}

///|
pub impl IsViewModelProvider_OnRequeryFactory for ViewModelProvider_OnRequeryFactory with fn as_view_model_provider_on_requery_factory(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_OnRequeryFactory with IsViewModelProvider_OnRequeryFactory::{
  as_view_model_provider_on_requery_factory,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_OnRequeryFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_OnRequeryFactory with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_model_provider_on_requery_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$OnRequeryFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.OnRequeryFactory#OnRequeryFactory()>
pub fn ViewModelProvider_OnRequeryFactory::new() -> ViewModelProvider_OnRequeryFactory {
  let made = m_view_model_provider_on_requery_factory__new.invoke_new_0()
  match made {
    Some(obj) => ViewModelProvider_OnRequeryFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_OnRequeryFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_view_model_provider_on_requery_factory__on_requery : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$OnRequeryFactory", b"onRequery", b"(Landroidx/lifecycle/ViewModel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.OnRequeryFactory#onRequery(androidx.lifecycle.ViewModel)>
pub fn[T : IsViewModel] ViewModelProvider_OnRequeryFactory::on_requery(
  self : ViewModelProvider_OnRequeryFactory,
  view_model : T,
) -> Unit {
  m_view_model_provider_on_requery_factory__on_requery.invoke_void_obj(
    self.0,
    view_model.as_view_model().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_OnRequeryFactory::cast(
  obj : T,
) -> ViewModelProvider_OnRequeryFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
