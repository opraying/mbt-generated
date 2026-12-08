///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/PersistableBundleKt>
/// java: androidx.core.os.PersistableBundleKt
pub struct PersistableBundleKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PersistableBundleKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PersistableBundleKt with fn from_jobject(
  obj,
) {
  PersistableBundleKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PersistableBundleKt with fn static_class_name() {
  Some(b"androidx/core/os/PersistableBundleKt")
}

///|
pub impl Eq for PersistableBundleKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PersistableBundleKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PersistableBundleKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PersistableBundleKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PersistableBundleKt with Eq::{equal, not_equal}

///|
pub extend PersistableBundleKt with Hash::{hash_combine, hash}

///|
pub extend PersistableBundleKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PersistableBundleKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PersistableBundleKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PersistableBundleKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPersistableBundleKt {
  fn as_persistable_bundle_kt(Self) -> PersistableBundleKt
}

///|
pub impl IsPersistableBundleKt for PersistableBundleKt with fn as_persistable_bundle_kt(
  self,
) {
  self
}

///|
pub extend PersistableBundleKt with IsPersistableBundleKt::{
  as_persistable_bundle_kt,
}

///|
pub impl @JavaLang.IsObject for PersistableBundleKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PersistableBundleKt with @JavaLang.IsObject::{as_object}

///|
let m_persistable_bundle_kt__persistable_bundle_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/PersistableBundleKt", b"persistableBundleOf", b"()Landroid/os/PersistableBundle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/PersistableBundleKt#persistableBundleOf()>
pub fn PersistableBundleKt::persistable_bundle_of() -> @AndroidOs.PersistableBundle {
  let value = m_persistable_bundle_kt__persistable_bundle_of.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
let m_persistable_bundle_kt__persistable_bundle_of_array_pair : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/PersistableBundleKt", b"persistableBundleOf", b"([Lkotlin/Pair;)Landroid/os/PersistableBundle;",
  true,
)

///|
/// signature: ([Lkotlin/Pair<Ljava/lang/String;+Ljava/lang/Object;>;)Landroid/os/PersistableBundle;
/// Docs: <https://developer.android.com/reference/androidx/core/os/PersistableBundleKt#persistableBundleOf(kotlin.Pair[])>
pub fn PersistableBundleKt::persistable_bundle_of_array_pair(
  pairs : @JniRuntime.JObjectArray[
    @Kotlin.Pair[@JniRuntime.JObject, @JniRuntime.JObject],
  ],
) -> @AndroidOs.PersistableBundle {
  let value = m_persistable_bundle_kt__persistable_bundle_of_array_pair.invoke_static_obj_obj(
    pairs.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
let m_persistable_bundle_kt__to_persistable_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/PersistableBundleKt", b"toPersistableBundle", b"(Ljava/util/Map;)Landroid/os/PersistableBundle;",
  true,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;+Ljava/lang/Object;>;)Landroid/os/PersistableBundle;
/// Docs: <https://developer.android.com/reference/androidx/core/os/PersistableBundleKt#toPersistableBundle(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] PersistableBundleKt::to_persistable_bundle(
  receiver : T,
) -> @AndroidOs.PersistableBundle {
  let value = m_persistable_bundle_kt__to_persistable_bundle.invoke_static_obj_obj(
    receiver.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.PersistableBundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.PersistableBundle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PersistableBundleKt::cast(
  obj : T,
) -> PersistableBundleKt? {
  @JniRuntime.cast(obj.as_jobject())
}
