///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/adapter/FragmentStateAdapter.ExperimentalFragmentStateAdapterApi>
/// java: androidx.viewpager2.adapter.FragmentStateAdapter$ExperimentalFragmentStateAdapterApi
pub struct FragmentStateAdapter_ExperimentalFragmentStateAdapterApi(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn from_jobject(
  obj,
) {
  FragmentStateAdapter_ExperimentalFragmentStateAdapterApi(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn static_class_name() {
  Some(
    b"androidx/viewpager2/adapter/FragmentStateAdapter$ExperimentalFragmentStateAdapterApi",
  )
}

///|
pub impl Eq for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with Eq::{
  equal,
  not_equal,
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FragmentStateAdapter_ExperimentalFragmentStateAdapterApi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsFragmentStateAdapter_ExperimentalFragmentStateAdapterApi {
  fn as_fragment_state_adapter_experimental_fragment_state_adapter_api(Self) -> FragmentStateAdapter_ExperimentalFragmentStateAdapterApi
}

///|
pub impl IsFragmentStateAdapter_ExperimentalFragmentStateAdapterApi for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn as_fragment_state_adapter_experimental_fragment_state_adapter_api(
  self,
) {
  self
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with IsFragmentStateAdapter_ExperimentalFragmentStateAdapterApi::{
  as_fragment_state_adapter_experimental_fragment_state_adapter_api,
}

///|
pub impl @JavaLang.IsObject for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend FragmentStateAdapter_ExperimentalFragmentStateAdapterApi with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentStateAdapter_ExperimentalFragmentStateAdapterApi::cast(
  obj : T,
) -> FragmentStateAdapter_ExperimentalFragmentStateAdapterApi? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.viewpager2.adapter.FragmentStateAdapter$ExperimentalFragmentStateAdapterApi.annotationType`.
pub fn FragmentStateAdapter_ExperimentalFragmentStateAdapterApi::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> FragmentStateAdapter_ExperimentalFragmentStateAdapterApi raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/viewpager2/adapter/FragmentStateAdapter$ExperimentalFragmentStateAdapterApi",
    ],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  FragmentStateAdapter_ExperimentalFragmentStateAdapterApi::from_jobject(
    __proxy,
  )
}
