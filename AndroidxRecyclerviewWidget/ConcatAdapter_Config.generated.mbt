///|
/// The configuration object for a `ConcatAdapter`.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config>
/// java: androidx.recyclerview.widget.ConcatAdapter$Config
pub struct ConcatAdapter_Config(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config with fn from_jobject(
  obj,
) {
  ConcatAdapter_Config(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ConcatAdapter$Config")
}

///|
pub impl Eq for ConcatAdapter_Config with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConcatAdapter_Config with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConcatAdapter_Config with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConcatAdapter_Config with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConcatAdapter_Config with Eq::{equal, not_equal}

///|
pub extend ConcatAdapter_Config with Hash::{hash_combine, hash}

///|
pub extend ConcatAdapter_Config with Show::{output, to_string}

///|
pub impl @debug.Debug for ConcatAdapter_Config with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConcatAdapter_Config",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConcatAdapter_Config with @debug.Debug::{to_repr}

///|
pub(open) trait IsConcatAdapter_Config {
  fn as_concat_adapter_config(Self) -> ConcatAdapter_Config
}

///|
pub impl IsConcatAdapter_Config for ConcatAdapter_Config with fn as_concat_adapter_config(
  self,
) {
  self
}

///|
pub extend ConcatAdapter_Config with IsConcatAdapter_Config::{
  as_concat_adapter_config,
}

///|
pub impl @JavaLang.IsObject for ConcatAdapter_Config with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config with @JavaLang.IsObject::{as_object}

///|
let f_concat_adapter_config__default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config", b"DEFAULT", b"Landroidx/recyclerview/widget/ConcatAdapter$Config;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config#DEFAULT>
pub fn ConcatAdapter_Config::get_default() -> ConcatAdapter_Config {
  match f_concat_adapter_config__default.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config::from_jobject(obj)
  }
}

///|
let f_concat_adapter_config__isolate_view_types : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config", b"isolateViewTypes", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config#isolateViewTypes>
pub fn ConcatAdapter_Config::get_isolate_view_types(
  self : ConcatAdapter_Config,
) -> Bool {
  f_concat_adapter_config__isolate_view_types.get_bool(self.0)
}

///|
let f_concat_adapter_config__stable_id_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config", b"stableIdMode", b"Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config#stableIdMode>
pub fn ConcatAdapter_Config::get_stable_id_mode(
  self : ConcatAdapter_Config,
) -> ConcatAdapter_Config_StableIdMode {
  match f_concat_adapter_config__stable_id_mode.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_StableIdMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_StableIdMode::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConcatAdapter_Config::cast(
  obj : T,
) -> ConcatAdapter_Config? {
  @JniRuntime.cast(obj.as_jobject())
}
