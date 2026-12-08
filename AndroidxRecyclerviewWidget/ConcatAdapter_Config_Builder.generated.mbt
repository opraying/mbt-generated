///|
/// The builder for `Config` class.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.Builder>
/// java: androidx.recyclerview.widget.ConcatAdapter$Config$Builder
pub struct ConcatAdapter_Config_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_Builder with fn from_jobject(
  obj,
) {
  ConcatAdapter_Config_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConcatAdapter_Config_Builder with fn static_class_name() {
  Some(b"androidx/recyclerview/widget/ConcatAdapter$Config$Builder")
}

///|
pub impl Eq for ConcatAdapter_Config_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConcatAdapter_Config_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConcatAdapter_Config_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConcatAdapter_Config_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConcatAdapter_Config_Builder with Eq::{equal, not_equal}

///|
pub extend ConcatAdapter_Config_Builder with Hash::{hash_combine, hash}

///|
pub extend ConcatAdapter_Config_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ConcatAdapter_Config_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConcatAdapter_Config_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConcatAdapter_Config_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsConcatAdapter_Config_Builder {
  fn as_concat_adapter_config_builder(Self) -> ConcatAdapter_Config_Builder
}

///|
pub impl IsConcatAdapter_Config_Builder for ConcatAdapter_Config_Builder with fn as_concat_adapter_config_builder(
  self,
) {
  self
}

///|
pub extend ConcatAdapter_Config_Builder with IsConcatAdapter_Config_Builder::{
  as_concat_adapter_config_builder,
}

///|
pub impl @JavaLang.IsObject for ConcatAdapter_Config_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConcatAdapter_Config_Builder with @JavaLang.IsObject::{as_object}

///|
let m_concat_adapter_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$Builder", b"build", b"()Landroidx/recyclerview/widget/ConcatAdapter$Config;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.Builder#build()>
pub fn ConcatAdapter_Config_Builder::build(
  self : ConcatAdapter_Config_Builder,
) -> ConcatAdapter_Config {
  let value = m_concat_adapter_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config::from_jobject(obj)
  }
}

///|
let m_concat_adapter_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$Builder", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.Builder#Builder()>
pub fn ConcatAdapter_Config_Builder::new() -> ConcatAdapter_Config_Builder {
  let made = m_concat_adapter_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => ConcatAdapter_Config_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concat_adapter_config_builder__set_isolate_view_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$Builder", b"setIsolateViewTypes",
  b"(Z)Landroidx/recyclerview/widget/ConcatAdapter$Config$Builder;", false,
)

///|
/// Sets whether `ConcatAdapter` should isolate view types of nested adapters from each other.
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.Builder#setIsolateViewTypes(boolean)>
pub fn ConcatAdapter_Config_Builder::set_isolate_view_types(
  self : ConcatAdapter_Config_Builder,
  isolate_view_types : Bool,
) -> ConcatAdapter_Config_Builder {
  let args = m_concat_adapter_config_builder__set_isolate_view_types.borrow_args(
    1,
  )
  args.set_bool(0, isolate_view_types)
  let value = m_concat_adapter_config_builder__set_isolate_view_types.invoke_obj(
    self.0,
    args,
  )
  m_concat_adapter_config_builder__set_isolate_view_types.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_Builder::from_jobject(obj)
  }
}

///|
let m_concat_adapter_config_builder__set_stable_id_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/recyclerview/widget/ConcatAdapter$Config$Builder", b"setStableIdMode",
  b"(Landroidx/recyclerview/widget/ConcatAdapter$Config$StableIdMode;)Landroidx/recyclerview/widget/ConcatAdapter$Config$Builder;",
  false,
)

///|
/// Sets how the `ConcatAdapter` should handle stable ids (`Adapter#hasStableIds()`).
/// Docs: <https://developer.android.com/reference/androidx/recyclerview/widget/ConcatAdapter.Config.Builder#setStableIdMode(androidx.recyclerview.widget.ConcatAdapter.Config.StableIdMode)>
pub fn[T : IsConcatAdapter_Config_StableIdMode] ConcatAdapter_Config_Builder::set_stable_id_mode(
  self : ConcatAdapter_Config_Builder,
  stable_id_mode : T,
) -> ConcatAdapter_Config_Builder {
  let value = m_concat_adapter_config_builder__set_stable_id_mode.invoke_obj_obj(
    self.0,
    stable_id_mode.as_concat_adapter_config_stable_id_mode().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConcatAdapter_Config_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConcatAdapter_Config_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConcatAdapter_Config_Builder::cast(
  obj : T,
) -> ConcatAdapter_Config_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
