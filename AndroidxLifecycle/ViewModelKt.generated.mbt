///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelKt>
/// java: androidx.lifecycle.ViewModelKt
pub struct ViewModelKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelKt with fn from_jobject(obj) {
  ViewModelKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelKt with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelKt")
}

///|
pub impl Eq for ViewModelKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelKt with Eq::{equal, not_equal}

///|
pub extend ViewModelKt with Hash::{hash_combine, hash}

///|
pub extend ViewModelKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelKt with fn to_repr(self) {
  @debug.Repr::opaque_("ViewModelKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewModelKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelKt {
  fn as_view_model_kt(Self) -> ViewModelKt
}

///|
pub impl IsViewModelKt for ViewModelKt with fn as_view_model_kt(self) {
  self
}

///|
pub extend ViewModelKt with IsViewModelKt::{as_view_model_kt}

///|
pub impl @JavaLang.IsObject for ViewModelKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelKt with @JavaLang.IsObject::{as_object}

///|
let m_view_model_kt__get_view_model_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelKt", b"getViewModelScope", b"(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelKt#getViewModelScope(androidx.lifecycle.ViewModel)>
pub fn[T : IsViewModel] ViewModelKt::get_view_model_scope(
  receiver : T,
) -> @KotlinxCoroutines.CoroutineScope {
  let value = m_view_model_kt__get_view_model_scope.invoke_static_obj_obj(
    receiver.as_view_model().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CoroutineScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.CoroutineScope::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelKt::cast(obj : T) -> ViewModelKt? {
  @JniRuntime.cast(obj.as_jobject())
}
