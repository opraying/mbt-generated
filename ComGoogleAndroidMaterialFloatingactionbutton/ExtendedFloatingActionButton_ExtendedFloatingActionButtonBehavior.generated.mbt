///|
/// Behavior designed for use with `ExtendedFloatingActionButton` instances.
/// signature: <T:Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;>Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<TT;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior>
/// java: com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior
pub struct ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T](
  @JniRuntime.JObject,
)

///|
pub impl[T] @JniRuntime.JavaObject for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn from_jobject(obj) {
  ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  )
}

///|
pub impl[T] Eq for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with Eq::{
  equal,
  not_equal,
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with Show::{
  output,
  to_string,
}

///|
pub impl[T] @debug.Debug for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior {
  fn as_extended_floating_action_button_extended_floating_action_button_behavior(
    Self,
  ) -> ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn as_extended_floating_action_button_extended_floating_action_button_behavior(
  self,
) {
  ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::from_jobject(
    self.0,
  )
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with IsExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::{
  as_extended_floating_action_button_extended_floating_action_button_behavior,
}

///|
pub impl[T] @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn as_coordinator_layout_behavior(self) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl[T] @JavaLang.IsObject for ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior with @JavaLang.IsObject::{
  as_object,
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__extend_or_show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"extendOrShow", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Extends the Extended FAB, in case auto-shrink is enabled, or show it in case auto-hide is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#extendOrShow(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T, W : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::extend_or_show(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  fab : W,
) -> Unit {
  m_extended_floating_action_button_extended_floating_action_button_behavior__extend_or_show.invoke_void_obj(
    self.0,
    fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__get_inset_dodge_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"getInsetDodgeRect", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#getInsetDodgeRect(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton,%20android.graphics.Rect)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsExtendedFloatingActionButton,
  T2 : @AndroidGraphics.IsRect,
] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::get_inset_dodge_rect(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  parent : T0,
  child : T1,
  rect : T2,
) -> Bool {
  let args = m_extended_floating_action_button_extended_floating_action_button_behavior__get_inset_dodge_rect.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_extended_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  let held2 = rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  let value = m_extended_floating_action_button_extended_floating_action_button_behavior__get_inset_dodge_rect.invoke_bool(
    self.0,
    args,
  )
  m_extended_floating_action_button_extended_floating_action_button_behavior__get_inset_dodge_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__is_auto_hide_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"isAutoHideEnabled", b"()Z", false,
)

///|
/// Returns whether the associated ExtendedFloatingActionButton automatically hides when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#isAutoHideEnabled()>
pub fn[T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::is_auto_hide_enabled(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
) -> Bool {
  let value = m_extended_floating_action_button_extended_floating_action_button_behavior__is_auto_hide_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__is_auto_shrink_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"isAutoShrinkEnabled", b"()Z", false,
)

///|
/// Returns whether the associated ExtendedFloatingActionButton automatically shrinks when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#isAutoShrinkEnabled()>
pub fn[T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::is_auto_shrink_enabled(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
) -> Bool {
  let value = m_extended_floating_action_button_extended_floating_action_button_behavior__is_auto_shrink_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#ExtendedFloatingActionButtonBehavior()>
pub fn[T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::new() -> ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[
  T,
] {
  let made = m_extended_floating_action_button_extended_floating_action_button_behavior__new.invoke_new_0()
  match made {
    Some(obj) =>
      ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#ExtendedFloatingActionButtonBehavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T, T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::new_context_attribute_set(
  context : T0,
  attrs : T1?,
) -> ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T] {
  let args = m_extended_floating_action_button_extended_floating_action_button_behavior__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_extended_floating_action_button_extended_floating_action_button_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_extended_floating_action_button_extended_floating_action_button_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__on_attached_to_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"onAttachedToLayoutParams", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#onAttachedToLayoutParams(androidx.coordinatorlayout.widget.CoordinatorLayout.LayoutParams)>
pub fn[T, W : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_LayoutParams] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::on_attached_to_layout_params(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  lp : W,
) -> Unit {
  m_extended_floating_action_button_extended_floating_action_button_behavior__on_attached_to_layout_params.invoke_void_obj(
    self.0,
    lp.as_coordinator_layout_layout_params().as_jobject(),
  )
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__on_dependent_view_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"onDependentViewChanged", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#onDependentViewChanged(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton,%20android.view.View)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsExtendedFloatingActionButton,
  T2 : @AndroidView.IsView,
] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::on_dependent_view_changed(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  parent : T0,
  child : T1,
  dependency : T2,
) -> Bool {
  let args = m_extended_floating_action_button_extended_floating_action_button_behavior__on_dependent_view_changed.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_extended_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  let held2 = dependency.as_view().as_jobject()
  args.set_obj(2, held2)
  let value = m_extended_floating_action_button_extended_floating_action_button_behavior__on_dependent_view_changed.invoke_bool(
    self.0,
    args,
  )
  m_extended_floating_action_button_extended_floating_action_button_behavior__on_dependent_view_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__on_layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"onLayoutChild", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#onLayoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton,%20int)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsExtendedFloatingActionButton,
] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::on_layout_child(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  parent : T0,
  child : T1,
  layout_direction : Int32,
) -> Bool {
  let args = m_extended_floating_action_button_extended_floating_action_button_behavior__on_layout_child.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_extended_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  let value = m_extended_floating_action_button_extended_floating_action_button_behavior__on_layout_child.invoke_bool(
    self.0,
    args,
  )
  m_extended_floating_action_button_extended_floating_action_button_behavior__on_layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__set_auto_hide_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"setAutoHideEnabled", b"(Z)V", false,
)

///|
/// Sets whether the associated ExtendedFloatingActionButton automatically hides when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#setAutoHideEnabled(boolean)>
pub fn[T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::set_auto_hide_enabled(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  auto_hide : Bool,
) -> Unit {
  m_extended_floating_action_button_extended_floating_action_button_behavior__set_auto_hide_enabled.invoke_void_bool(
    self.0,
    auto_hide,
  )
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__set_auto_shrink_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"setAutoShrinkEnabled", b"(Z)V", false,
)

///|
/// Sets whether the associated ExtendedFloatingActionButton automatically shrink when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#setAutoShrinkEnabled(boolean)>
pub fn[T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::set_auto_shrink_enabled(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  auto_shrink : Bool,
) -> Unit {
  m_extended_floating_action_button_extended_floating_action_button_behavior__set_auto_shrink_enabled.invoke_void_bool(
    self.0,
    auto_shrink,
  )
}

///|
let m_extended_floating_action_button_extended_floating_action_button_behavior__shrink_or_hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior",
  b"shrinkOrHide", b"(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V",
  false,
)

///|
/// Shrinks the Extended FAB, in case auto-shrink is enabled, or hides it in case auto-hide is enabled.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/ExtendedFloatingActionButton.ExtendedFloatingActionButtonBehavior#shrinkOrHide(com.google.android.material.floatingactionbutton.ExtendedFloatingActionButton)>
pub fn[T, W : IsExtendedFloatingActionButton] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::shrink_or_hide(
  self : ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T],
  fab : W,
) -> Unit {
  m_extended_floating_action_button_extended_floating_action_button_behavior__shrink_or_hide.invoke_void_obj(
    self.0,
    fab.as_extended_floating_action_button().as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior::cast(
  obj : W,
) -> ExtendedFloatingActionButton_ExtendedFloatingActionButtonBehavior[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
