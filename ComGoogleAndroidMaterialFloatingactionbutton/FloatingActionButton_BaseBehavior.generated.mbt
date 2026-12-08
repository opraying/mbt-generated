///|
/// Behavior designed for use with `FloatingActionButton` instances.
/// signature: <T:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;>Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<TT;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior>
/// java: com.google.android.material.floatingactionbutton.FloatingActionButton$BaseBehavior
pub struct FloatingActionButton_BaseBehavior[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for FloatingActionButton_BaseBehavior[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatingActionButton_BaseBehavior[T] with fn from_jobject(
  obj,
) {
  FloatingActionButton_BaseBehavior(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for FloatingActionButton_BaseBehavior[T] with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  )
}

///|
pub impl[T] Eq for FloatingActionButton_BaseBehavior[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for FloatingActionButton_BaseBehavior[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for FloatingActionButton_BaseBehavior[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatingActionButton_BaseBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatingActionButton_BaseBehavior with Eq::{equal, not_equal}

///|
pub extend FloatingActionButton_BaseBehavior with Hash::{hash_combine, hash}

///|
pub extend FloatingActionButton_BaseBehavior with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for FloatingActionButton_BaseBehavior[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FloatingActionButton_BaseBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatingActionButton_BaseBehavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatingActionButton_BaseBehavior {
  fn as_floating_action_button_base_behavior(Self) -> FloatingActionButton_BaseBehavior[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsFloatingActionButton_BaseBehavior for FloatingActionButton_BaseBehavior[
  T,
] with fn as_floating_action_button_base_behavior(self) {
  FloatingActionButton_BaseBehavior::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_BaseBehavior with IsFloatingActionButton_BaseBehavior::{
  as_floating_action_button_base_behavior,
}

///|
pub impl[T] @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for FloatingActionButton_BaseBehavior[
  T,
] with fn as_coordinator_layout_behavior(self) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend FloatingActionButton_BaseBehavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl[T] @JavaLang.IsObject for FloatingActionButton_BaseBehavior[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_BaseBehavior with @JavaLang.IsObject::{
  as_object,
}

///|
let m_floating_action_button_base_behavior__get_inset_dodge_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"getInsetDodgeRect", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/graphics/Rect;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#getInsetDodgeRect(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.FloatingActionButton,%20android.graphics.Rect)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsFloatingActionButton,
  T2 : @AndroidGraphics.IsRect,
] FloatingActionButton_BaseBehavior::get_inset_dodge_rect(
  self : FloatingActionButton_BaseBehavior[T],
  parent : T0,
  child : T1,
  rect : T2,
) -> Bool {
  let args = m_floating_action_button_base_behavior__get_inset_dodge_rect.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  let held2 = rect.as_rect().as_jobject()
  args.set_obj(2, held2)
  let value = m_floating_action_button_base_behavior__get_inset_dodge_rect.invoke_bool(
    self.0,
    args,
  )
  m_floating_action_button_base_behavior__get_inset_dodge_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_floating_action_button_base_behavior__is_auto_hide_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"isAutoHideEnabled", b"()Z", false,
)

///|
/// Returns whether the associated FloatingActionButton automatically hides when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#isAutoHideEnabled()>
pub fn[T] FloatingActionButton_BaseBehavior::is_auto_hide_enabled(
  self : FloatingActionButton_BaseBehavior[T],
) -> Bool {
  let value = m_floating_action_button_base_behavior__is_auto_hide_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button_base_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#BaseBehavior()>
pub fn[T] FloatingActionButton_BaseBehavior::new() -> FloatingActionButton_BaseBehavior[
  T,
] {
  let made = m_floating_action_button_base_behavior__new.invoke_new_0()
  match made {
    Some(obj) => FloatingActionButton_BaseBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton_BaseBehavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button_base_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#BaseBehavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T, T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] FloatingActionButton_BaseBehavior::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> FloatingActionButton_BaseBehavior[T] {
  let args = m_floating_action_button_base_behavior__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_floating_action_button_base_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_floating_action_button_base_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FloatingActionButton_BaseBehavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton_BaseBehavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button_base_behavior__on_attached_to_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"onAttachedToLayoutParams", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#onAttachedToLayoutParams(androidx.coordinatorlayout.widget.CoordinatorLayout.LayoutParams)>
pub fn[T, W : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_LayoutParams] FloatingActionButton_BaseBehavior::on_attached_to_layout_params(
  self : FloatingActionButton_BaseBehavior[T],
  lp : W,
) -> Unit {
  m_floating_action_button_base_behavior__on_attached_to_layout_params.invoke_void_obj(
    self.0,
    lp.as_coordinator_layout_layout_params().as_jobject(),
  )
}

///|
let m_floating_action_button_base_behavior__on_dependent_view_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"onDependentViewChanged", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/view/View;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#onDependentViewChanged(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.FloatingActionButton,%20android.view.View)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsFloatingActionButton,
  T2 : @AndroidView.IsView,
] FloatingActionButton_BaseBehavior::on_dependent_view_changed(
  self : FloatingActionButton_BaseBehavior[T],
  parent : T0,
  child : T1,
  dependency : T2,
) -> Bool {
  let args = m_floating_action_button_base_behavior__on_dependent_view_changed.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  let held2 = dependency.as_view().as_jobject()
  args.set_obj(2, held2)
  let value = m_floating_action_button_base_behavior__on_dependent_view_changed.invoke_bool(
    self.0,
    args,
  )
  m_floating_action_button_base_behavior__on_dependent_view_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_floating_action_button_base_behavior__on_layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"onLayoutChild", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#onLayoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20com.google.android.material.floatingactionbutton.FloatingActionButton,%20int)>
pub fn[
  T,
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : IsFloatingActionButton,
] FloatingActionButton_BaseBehavior::on_layout_child(
  self : FloatingActionButton_BaseBehavior[T],
  parent : T0,
  child : T1,
  layout_direction : Int32,
) -> Bool {
  let args = m_floating_action_button_base_behavior__on_layout_child.borrow_args(
    3,
  )
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_floating_action_button().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  let value = m_floating_action_button_base_behavior__on_layout_child.invoke_bool(
    self.0,
    args,
  )
  m_floating_action_button_base_behavior__on_layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_floating_action_button_base_behavior__set_auto_hide_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"setAutoHideEnabled", b"(Z)V", false,
)

///|
/// Sets whether the associated FloatingActionButton automatically hides when there is not enough space to be displayed.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#setAutoHideEnabled(boolean)>
pub fn[T] FloatingActionButton_BaseBehavior::set_auto_hide_enabled(
  self : FloatingActionButton_BaseBehavior[T],
  auto_hide : Bool,
) -> Unit {
  m_floating_action_button_base_behavior__set_auto_hide_enabled.invoke_void_bool(
    self.0,
    auto_hide,
  )
}

///|
let m_floating_action_button_base_behavior__set_internal_auto_hide_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior",
  b"setInternalAutoHideListener", b"(Lcom/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.BaseBehavior#setInternalAutoHideListener(com.google.android.material.floatingactionbutton.FloatingActionButton.OnVisibilityChangedListener)>
pub fn[T, W : IsFloatingActionButton_OnVisibilityChangedListener] FloatingActionButton_BaseBehavior::set_internal_auto_hide_listener(
  self : FloatingActionButton_BaseBehavior[T],
  listener : W,
) -> Unit {
  m_floating_action_button_base_behavior__set_internal_auto_hide_listener.invoke_void_obj(
    self.0,
    listener
    .as_floating_action_button_on_visibility_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T] FloatingActionButton_BaseBehavior::cast(
  obj : W,
) -> FloatingActionButton_BaseBehavior[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
