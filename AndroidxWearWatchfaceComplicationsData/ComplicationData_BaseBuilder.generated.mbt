///|
/// signature: <BuilderT:Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder<TBuilderT;TBuiltT;>;BuiltT:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder>
/// java: androidx.wear.watchface.complications.data.ComplicationData$BaseBuilder
pub struct ComplicationData_BaseBuilder[TBuilderT, TBuiltT](@JniRuntime.JObject)

///|
pub impl[TBuilderT, TBuiltT] @JniRuntime.JavaObject for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[TBuilderT, TBuiltT] @JniRuntime.JavaObject for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn from_jobject(obj) {
  ComplicationData_BaseBuilder(obj)
}

///|
pub impl[TBuilderT, TBuiltT] @JniRuntime.JavaObject for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn static_class_name() {
  Some(
    b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder",
  )
}

///|
pub impl[TBuilderT, TBuiltT] Eq for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[TBuilderT, TBuiltT] Hash for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[TBuilderT, TBuiltT] Show for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationData_BaseBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationData_BaseBuilder with Eq::{equal, not_equal}

///|
pub extend ComplicationData_BaseBuilder with Hash::{hash_combine, hash}

///|
pub extend ComplicationData_BaseBuilder with Show::{output, to_string}

///|
pub impl[TBuilderT, TBuiltT] @debug.Debug for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationData_BaseBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationData_BaseBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationData_BaseBuilder {
  fn as_complication_data_base_builder(Self) -> ComplicationData_BaseBuilder[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[TBuilderT, TBuiltT] IsComplicationData_BaseBuilder for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn as_complication_data_base_builder(self) {
  ComplicationData_BaseBuilder::from_jobject(self.0)
}

///|
pub extend ComplicationData_BaseBuilder with IsComplicationData_BaseBuilder::{
  as_complication_data_base_builder,
}

///|
pub impl[TBuilderT, TBuiltT] @JavaLang.IsObject for ComplicationData_BaseBuilder[
  TBuilderT,
  TBuiltT,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationData_BaseBuilder with @JavaLang.IsObject::{as_object}

///|
let m_complication_data_base_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder", b"build",
  b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TBuiltT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#build()>
pub fn[TBuilderT, TBuiltT : @JniRuntime.JavaObject] ComplicationData_BaseBuilder::build(
  self : ComplicationData_BaseBuilder[TBuilderT, TBuiltT],
) -> TBuiltT? {
  let value = m_complication_data_base_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TBuiltT::from_jobject(obj))
  }
}

///|
let m_complication_data_base_builder__set_data_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder", b"setDataSource",
  b"(Landroid/content/ComponentName;)Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder;",
  false,
)

///|
/// signature: (Landroid/content/ComponentName;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDataSource(android.content.ComponentName)>
pub fn[
  TBuilderT : @JniRuntime.JavaObject,
  TBuiltT,
  T : @AndroidContent.IsComponentName,
] ComplicationData_BaseBuilder::set_data_source(
  self : ComplicationData_BaseBuilder[TBuilderT, TBuiltT],
  data_source : T?,
) -> TBuilderT {
  let held0 = match data_source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_component_name().as_jobject()
  }
  let value = m_complication_data_base_builder__set_data_source.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TBuilderT::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TBuilderT::from_jobject(obj)
  }
}

///|
let m_complication_data_base_builder__set_display_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder", b"setDisplayPolicy",
  b"(I)Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder;",
  false,
)

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDisplayPolicy(int)>
pub fn[TBuilderT : @JniRuntime.JavaObject, TBuiltT] ComplicationData_BaseBuilder::set_display_policy(
  self : ComplicationData_BaseBuilder[TBuilderT, TBuiltT],
  display_policy : Int32,
) -> TBuilderT {
  let value = m_complication_data_base_builder__set_display_policy.invoke_obj_i32(
    self.0,
    display_policy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TBuilderT::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TBuilderT::from_jobject(obj)
  }
}

///|
let m_complication_data_base_builder__set_dynamic_value_invalidation_fallback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder", b"setDynamicValueInvalidationFallback",
  b"(Ljava/lang/Object;)Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder;",
  false,
)

///|
/// signature: (TBuiltT;)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setDynamicValueInvalidationFallback(java.lang.Object)>
pub fn[TBuilderT : @JniRuntime.JavaObject, TBuiltT : @JniRuntime.JavaObject] ComplicationData_BaseBuilder::set_dynamic_value_invalidation_fallback(
  self : ComplicationData_BaseBuilder[TBuilderT, TBuiltT],
  fallback : TBuiltT?,
) -> TBuilderT {
  let held0 = match fallback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_complication_data_base_builder__set_dynamic_value_invalidation_fallback.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TBuilderT::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TBuilderT::from_jobject(obj)
  }
}

///|
let m_complication_data_base_builder__set_persistence_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationData$BaseBuilder", b"setPersistencePolicy",
  b"(I)Landroidx/wear/watchface/complications/data/ComplicationData$BaseBuilder;",
  false,
)

///|
/// signature: (I)TBuilderT;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationData.BaseBuilder#setPersistencePolicy(int)>
pub fn[TBuilderT : @JniRuntime.JavaObject, TBuiltT] ComplicationData_BaseBuilder::set_persistence_policy(
  self : ComplicationData_BaseBuilder[TBuilderT, TBuiltT],
  persistence_policy : Int32,
) -> TBuilderT {
  let value = m_complication_data_base_builder__set_persistence_policy.invoke_obj_i32(
    self.0,
    persistence_policy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TBuilderT::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TBuilderT::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, TBuilderT, TBuiltT] ComplicationData_BaseBuilder::cast(
  obj : T,
) -> ComplicationData_BaseBuilder[TBuilderT, TBuiltT]? {
  @JniRuntime.cast(obj.as_jobject())
}
