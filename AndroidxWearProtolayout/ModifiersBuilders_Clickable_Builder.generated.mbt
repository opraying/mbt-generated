///|
/// Builder for `Clickable`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$Clickable$Builder
pub struct ModifiersBuilders_Clickable_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Clickable_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder")
}

///|
pub impl Eq for ModifiersBuilders_Clickable_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Clickable_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Clickable_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Clickable_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Clickable_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Clickable_Builder with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Clickable_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Clickable_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Clickable_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Clickable_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Clickable_Builder {
  fn as_modifiers_builders_clickable_builder(Self) -> ModifiersBuilders_Clickable_Builder
}

///|
pub impl IsModifiersBuilders_Clickable_Builder for ModifiersBuilders_Clickable_Builder with fn as_modifiers_builders_clickable_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Clickable_Builder with IsModifiersBuilders_Clickable_Builder::{
  as_modifiers_builders_clickable_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Clickable_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Clickable_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_clickable_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"build", b"()Landroidx/wear/protolayout/ModifiersBuilders$Clickable;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#build()>
pub fn ModifiersBuilders_Clickable_Builder::build(
  self : ModifiersBuilders_Clickable_Builder,
) -> ModifiersBuilders_Clickable {
  let value = m_modifiers_builders_clickable_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_Clickable::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_clickable_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#Builder()>
pub fn ModifiersBuilders_Clickable_Builder::new() -> ModifiersBuilders_Clickable_Builder {
  let made = m_modifiers_builders_clickable_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_clickable_builder__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"setId", b"(Ljava/lang/String;)Landroidx/wear/protolayout/ModifiersBuilders$Clickable$Builder;",
  false,
)

///|
/// Sets the ID associated with this action.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#setId(java.lang.String)>
pub fn ModifiersBuilders_Clickable_Builder::set_id(
  self : ModifiersBuilders_Clickable_Builder,
  id : String,
) -> ModifiersBuilders_Clickable_Builder {
  let args = m_modifiers_builders_clickable_builder__set_id.borrow_args(1)
  args.set_string(0, id)
  let value = m_modifiers_builders_clickable_builder__set_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_modifiers_builders_clickable_builder__set_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_clickable_builder__set_minimum_clickable_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"setMinimumClickableHeight",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Clickable$Builder;",
  false,
)

///|
/// Sets the minimum height of the clickable area.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#setMinimumClickableHeight(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Clickable_Builder::set_minimum_clickable_height(
  self : ModifiersBuilders_Clickable_Builder,
  minimum_clickable_height : T,
) -> ModifiersBuilders_Clickable_Builder {
  let value = m_modifiers_builders_clickable_builder__set_minimum_clickable_height.invoke_obj_obj(
    self.0,
    minimum_clickable_height.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_clickable_builder__set_minimum_clickable_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"setMinimumClickableWidth",
  b"(Landroidx/wear/protolayout/DimensionBuilders$DpProp;)Landroidx/wear/protolayout/ModifiersBuilders$Clickable$Builder;",
  false,
)

///|
/// Sets the minimum width of the clickable area.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#setMinimumClickableWidth(androidx.wear.protolayout.DimensionBuilders.DpProp)>
pub fn[T : IsDimensionBuilders_DpProp] ModifiersBuilders_Clickable_Builder::set_minimum_clickable_width(
  self : ModifiersBuilders_Clickable_Builder,
  minimum_clickable_width : T,
) -> ModifiersBuilders_Clickable_Builder {
  let value = m_modifiers_builders_clickable_builder__set_minimum_clickable_width.invoke_obj_obj(
    self.0,
    minimum_clickable_width.as_dimension_builders_dp_prop().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_clickable_builder__set_on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"setOnClick",
  b"(Landroidx/wear/protolayout/ActionBuilders$Action;)Landroidx/wear/protolayout/ModifiersBuilders$Clickable$Builder;",
  false,
)

///|
/// Sets the action to perform when the element this modifier is attached to is clicked.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#setOnClick(androidx.wear.protolayout.ActionBuilders.Action)>
pub fn[T : IsActionBuilders_Action] ModifiersBuilders_Clickable_Builder::set_on_click(
  self : ModifiersBuilders_Clickable_Builder,
  on_click : T,
) -> ModifiersBuilders_Clickable_Builder {
  let value = m_modifiers_builders_clickable_builder__set_on_click.invoke_obj_obj(
    self.0,
    on_click.as_action_builders_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_clickable_builder__set_visual_feedback_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$Clickable$Builder", b"setVisualFeedbackEnabled",
  b"(Z)Landroidx/wear/protolayout/ModifiersBuilders$Clickable$Builder;", false,
)

///|
/// Sets whether the click visual feedback (such as a ripple) should be enabled.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.Clickable.Builder#setVisualFeedbackEnabled(boolean)>
pub fn ModifiersBuilders_Clickable_Builder::set_visual_feedback_enabled(
  self : ModifiersBuilders_Clickable_Builder,
  visual_feedback_enabled : Bool,
) -> ModifiersBuilders_Clickable_Builder {
  let args = m_modifiers_builders_clickable_builder__set_visual_feedback_enabled.borrow_args(
    1,
  )
  args.set_bool(0, visual_feedback_enabled)
  let value = m_modifiers_builders_clickable_builder__set_visual_feedback_enabled.invoke_obj(
    self.0,
    args,
  )
  m_modifiers_builders_clickable_builder__set_visual_feedback_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_Clickable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_Clickable_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Clickable_Builder::cast(
  obj : T,
) -> ModifiersBuilders_Clickable_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
