///|
/// Builder for `StateInstantSource`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.StateInstantSource.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$StateInstantSource$Builder
pub struct DynamicBuilders_StateInstantSource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_StateInstantSource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_StateInstantSource_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_StateInstantSource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_StateInstantSource_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_StateInstantSource_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_StateInstantSource_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_StateInstantSource_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_StateInstantSource_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_StateInstantSource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_StateInstantSource_Builder {
  fn as_dynamic_builders_state_instant_source_builder(Self) -> DynamicBuilders_StateInstantSource_Builder
}

///|
pub impl IsDynamicBuilders_StateInstantSource_Builder for DynamicBuilders_StateInstantSource_Builder with fn as_dynamic_builders_state_instant_source_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with IsDynamicBuilders_StateInstantSource_Builder::{
  as_dynamic_builders_state_instant_source_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInstant_Builder for DynamicBuilders_StateInstantSource_Builder with fn as_dynamic_builders_dynamic_instant_builder(
  self,
) {
  DynamicBuilders_DynamicInstant_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with IsDynamicBuilders_DynamicInstant_Builder::{
  as_dynamic_builders_dynamic_instant_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_StateInstantSource_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_StateInstantSource_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_state_instant_source_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder",
  b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.StateInstantSource.Builder#Builder()>
pub fn DynamicBuilders_StateInstantSource_Builder::new() -> DynamicBuilders_StateInstantSource_Builder {
  let made = m_dynamic_builders_state_instant_source_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_StateInstantSource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_StateInstantSource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_state_instant_source_builder__set_source_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder",
  b"setSourceKey", b"(Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder;",
  false,
)

///|
/// Sets the key in the state to bind to.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.StateInstantSource.Builder#setSourceKey(java.lang.String)>
pub fn DynamicBuilders_StateInstantSource_Builder::set_source_key(
  self : DynamicBuilders_StateInstantSource_Builder,
  source_key : String,
) -> DynamicBuilders_StateInstantSource_Builder {
  let args = m_dynamic_builders_state_instant_source_builder__set_source_key.borrow_args(
    1,
  )
  args.set_string(0, source_key)
  let value = m_dynamic_builders_state_instant_source_builder__set_source_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_dynamic_builders_state_instant_source_builder__set_source_key.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_StateInstantSource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_StateInstantSource_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_state_instant_source_builder__set_source_namespace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder",
  b"setSourceNamespace", b"(Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicBuilders$StateInstantSource$Builder;",
  false,
)

///|
/// Sets the namespace for the state key.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.StateInstantSource.Builder#setSourceNamespace(java.lang.String)>
pub fn DynamicBuilders_StateInstantSource_Builder::set_source_namespace(
  self : DynamicBuilders_StateInstantSource_Builder,
  source_namespace : String,
) -> DynamicBuilders_StateInstantSource_Builder {
  let args = m_dynamic_builders_state_instant_source_builder__set_source_namespace.borrow_args(
    1,
  )
  args.set_string(0, source_namespace)
  let value = m_dynamic_builders_state_instant_source_builder__set_source_namespace.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_dynamic_builders_state_instant_source_builder__set_source_namespace.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_StateInstantSource_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_StateInstantSource_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_StateInstantSource_Builder::cast(
  obj : T,
) -> DynamicBuilders_StateInstantSource_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
