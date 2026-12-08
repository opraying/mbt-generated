///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BundleKt>
/// java: androidx.core.os.BundleKt
pub struct BundleKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BundleKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BundleKt with fn from_jobject(obj) {
  BundleKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for BundleKt with fn static_class_name() {
  Some(b"androidx/core/os/BundleKt")
}

///|
pub impl Eq for BundleKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BundleKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BundleKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BundleKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BundleKt with Eq::{equal, not_equal}

///|
pub extend BundleKt with Hash::{hash_combine, hash}

///|
pub extend BundleKt with Show::{output, to_string}

///|
pub impl @debug.Debug for BundleKt with fn to_repr(self) {
  @debug.Repr::opaque_("BundleKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BundleKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsBundleKt {
  fn as_bundle_kt(Self) -> BundleKt
}

///|
pub impl IsBundleKt for BundleKt with fn as_bundle_kt(self) {
  self
}

///|
pub extend BundleKt with IsBundleKt::{as_bundle_kt}

///|
pub impl @JavaLang.IsObject for BundleKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BundleKt with @JavaLang.IsObject::{as_object}

///|
let m_bundle_kt__bundle_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BundleKt", b"bundleOf", b"()Landroid/os/Bundle;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/BundleKt#bundleOf()>
pub fn BundleKt::bundle_of() -> @AndroidOs.Bundle {
  let value = m_bundle_kt__bundle_of.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_bundle_kt__bundle_of_array_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/BundleKt", b"bundleOf", b"([Lkotlin/Pair;)Landroid/os/Bundle;",
  true,
)

///|
/// signature: ([Lkotlin/Pair<Ljava/lang/String;+Ljava/lang/Object;>;)Landroid/os/Bundle;
/// Docs: <https://developer.android.com/reference/androidx/core/os/BundleKt#bundleOf(kotlin.Pair[])>
pub fn BundleKt::bundle_of_array_pair(
  pairs : @JniRuntime.JObjectArray[
    @Kotlin.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> @AndroidOs.Bundle {
  let value = m_bundle_kt__bundle_of_array_pair.invoke_static_obj_obj(
    pairs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BundleKt::cast(obj : T) -> BundleKt? {
  @JniRuntime.cast(obj.as_jobject())
}
