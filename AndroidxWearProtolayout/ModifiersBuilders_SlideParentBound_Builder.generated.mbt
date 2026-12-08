///|
/// Builder for `SlideParentBound`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideParentBound$Builder
pub struct ModifiersBuilders_SlideParentBound_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideParentBound_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentBound_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound$Builder")
}

///|
pub impl Eq for ModifiersBuilders_SlideParentBound_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideParentBound_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideParentBound_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideParentBound_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideParentBound_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_SlideParentBound_Builder {
  fn as_modifiers_builders_slide_parent_bound_builder(Self) -> ModifiersBuilders_SlideParentBound_Builder
}

///|
pub impl IsModifiersBuilders_SlideParentBound_Builder for ModifiersBuilders_SlideParentBound_Builder with fn as_modifiers_builders_slide_parent_bound_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with IsModifiersBuilders_SlideParentBound_Builder::{
  as_modifiers_builders_slide_parent_bound_builder,
}

///|
pub impl IsModifiersBuilders_SlideBound_Builder for ModifiersBuilders_SlideParentBound_Builder with fn as_modifiers_builders_slide_bound_builder(
  self,
) {
  ModifiersBuilders_SlideBound_Builder::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with IsModifiersBuilders_SlideBound_Builder::{
  as_modifiers_builders_slide_bound_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideParentBound_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentBound_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_slide_parent_bound_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideParentBound;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound.Builder#build()>
pub fn ModifiersBuilders_SlideParentBound_Builder::build(
  self : ModifiersBuilders_SlideParentBound_Builder,
) -> ModifiersBuilders_SlideParentBound {
  let value = m_modifiers_builders_slide_parent_bound_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideParentBound::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideParentBound::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_parent_bound_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound.Builder#Builder()>
pub fn ModifiersBuilders_SlideParentBound_Builder::new() -> ModifiersBuilders_SlideParentBound_Builder {
  let made = m_modifiers_builders_slide_parent_bound_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_SlideParentBound_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideParentBound_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_slide_parent_bound_builder__set_snap_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideParentBound$Builder", b"setSnapTo",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$SlideParentBound$Builder;", false,
)

///|
/// Sets the snap options to use when sliding using parent boundaries.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentBound.Builder#setSnapTo(int)>
pub fn ModifiersBuilders_SlideParentBound_Builder::set_snap_to(
  self : ModifiersBuilders_SlideParentBound_Builder,
  snap_to : Int32,
) -> ModifiersBuilders_SlideParentBound_Builder {
  let value = m_modifiers_builders_slide_parent_bound_builder__set_snap_to.invoke_obj_i32(
    self.0,
    snap_to,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideParentBound_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideParentBound_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideParentBound_Builder::cast(
  obj : T,
) -> ModifiersBuilders_SlideParentBound_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
