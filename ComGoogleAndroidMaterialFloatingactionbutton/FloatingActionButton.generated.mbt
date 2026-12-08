///|
/// Floating action buttons are used for a special type of promoted action.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton>
/// java: com.google.android.material.floatingactionbutton.FloatingActionButton
pub struct FloatingActionButton(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton with fn from_jobject(
  obj,
) {
  FloatingActionButton(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton with fn static_class_name() {
  Some(b"com/google/android/material/floatingactionbutton/FloatingActionButton")
}

///|
pub impl Eq for FloatingActionButton with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatingActionButton with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatingActionButton with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatingActionButton with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatingActionButton with Eq::{equal, not_equal}

///|
pub extend FloatingActionButton with Hash::{hash_combine, hash}

///|
pub extend FloatingActionButton with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatingActionButton with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatingActionButton",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatingActionButton with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatingActionButton {
  fn as_floating_action_button(Self) -> FloatingActionButton
}

///|
pub impl IsFloatingActionButton for FloatingActionButton with fn as_floating_action_button(
  self,
) {
  self
}

///|
pub extend FloatingActionButton with IsFloatingActionButton::{
  as_floating_action_button,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for FloatingActionButton with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for FloatingActionButton with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for FloatingActionButton with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for FloatingActionButton with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsImageButton for FloatingActionButton with fn as_image_button(
  self,
) {
  @AndroidWidget.ImageButton::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidWidget.IsImageButton::{
  as_image_button,
}

///|
pub impl @AndroidWidget.IsImageView for FloatingActionButton with fn as_image_view(
  self,
) {
  @AndroidWidget.ImageView::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidWidget.IsImageView::{as_image_view}

///|
pub impl @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_AttachedBehavior for FloatingActionButton with fn as_coordinator_layout_attached_behavior(
  self,
) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_AttachedBehavior::from_jobject(
    self.0,
  )
}

///|
pub extend FloatingActionButton with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_AttachedBehavior::{
  as_coordinator_layout_attached_behavior,
}

///|
pub impl @AndroidxCoreView.IsTintableBackgroundView for FloatingActionButton with fn as_tintable_background_view(
  self,
) {
  @AndroidxCoreView.TintableBackgroundView::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidxCoreView.IsTintableBackgroundView::{
  as_tintable_background_view,
}

///|
pub impl @AndroidxCoreWidget.IsTintableImageSourceView for FloatingActionButton with fn as_tintable_image_source_view(
  self,
) {
  @AndroidxCoreWidget.TintableImageSourceView::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @AndroidxCoreWidget.IsTintableImageSourceView::{
  as_tintable_image_source_view,
}

///|
pub impl @ComGoogleAndroidMaterialExpandable.IsExpandableTransformationWidget for FloatingActionButton with fn as_expandable_transformation_widget(
  self,
) {
  @ComGoogleAndroidMaterialExpandable.ExpandableTransformationWidget::from_jobject(
    self.0,
  )
}

///|
pub extend FloatingActionButton with @ComGoogleAndroidMaterialExpandable.IsExpandableTransformationWidget::{
  as_expandable_transformation_widget,
}

///|
pub impl @ComGoogleAndroidMaterialExpandable.IsExpandableWidget for FloatingActionButton with fn as_expandable_widget(
  self,
) {
  @ComGoogleAndroidMaterialExpandable.ExpandableWidget::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @ComGoogleAndroidMaterialExpandable.IsExpandableWidget::{
  as_expandable_widget,
}

///|
pub impl @ComGoogleAndroidMaterialInternal.IsVisibilityAwareImageButton for FloatingActionButton with fn as_visibility_aware_image_button(
  self,
) {
  @ComGoogleAndroidMaterialInternal.VisibilityAwareImageButton::from_jobject(
    self.0,
  )
}

///|
pub extend FloatingActionButton with @ComGoogleAndroidMaterialInternal.IsVisibilityAwareImageButton::{
  as_visibility_aware_image_button,
}

///|
pub impl @ComGoogleAndroidMaterialShape.IsShapeable for FloatingActionButton with fn as_shapeable(
  self,
) {
  @ComGoogleAndroidMaterialShape.Shapeable::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @ComGoogleAndroidMaterialShape.IsShapeable::{
  as_shapeable,
}

///|
pub impl @JavaLang.IsObject for FloatingActionButton with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatingActionButton with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#NO_CUSTOM_SIZE>
pub const FloatingActionButton_NO_CUSTOM_SIZE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#SIZE_AUTO>
pub const FloatingActionButton_SIZE_AUTO : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#SIZE_MINI>
pub const FloatingActionButton_SIZE_MINI : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#SIZE_NORMAL>
pub const FloatingActionButton_SIZE_NORMAL : Int32 = 0

///|
let m_floating_action_button__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getAccessibilityClassName",
  b"()Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getAccessibilityClassName()>
pub fn FloatingActionButton::accessibility_class_name(
  self : FloatingActionButton,
) -> @JavaLang.CharSequence? {
  let value = m_floating_action_button__accessibility_class_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_floating_action_button__add_on_hide_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"addOnHideAnimationListener",
  b"(Landroid/animation/Animator$AnimatorListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#addOnHideAnimationListener(android.animation.Animator.AnimatorListener)>
pub fn[T : @AndroidAnimation.IsAnimator_AnimatorListener] FloatingActionButton::add_on_hide_animation_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__add_on_hide_animation_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_floating_action_button__add_on_show_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"addOnShowAnimationListener",
  b"(Landroid/animation/Animator$AnimatorListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#addOnShowAnimationListener(android.animation.Animator.AnimatorListener)>
pub fn[T : @AndroidAnimation.IsAnimator_AnimatorListener] FloatingActionButton::add_on_show_animation_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__add_on_show_animation_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_floating_action_button__add_transformation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"addTransformationCallback",
  b"(Lcom/google/android/material/animation/TransformationCallback;)V", false,
)

///|
/// Add a `TransformationCallback` which can watch for changes to this view.
/// signature: (Lcom/google/android/material/animation/TransformationCallback<+Lcom/google/android/material/floatingactionbutton/FloatingActionButton;>;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#addTransformationCallback(com.google.android.material.animation.TransformationCallback)>
pub fn[T : @ComGoogleAndroidMaterialAnimation.IsTransformationCallback] FloatingActionButton::add_transformation_callback(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__add_transformation_callback.invoke_void_obj(
    self.0,
    listener.as_transformation_callback().as_jobject(),
  )
}

///|
let m_floating_action_button__background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getBackgroundTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getBackgroundTintList()>
pub fn FloatingActionButton::background_tint_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_floating_action_button__background_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_floating_action_button__background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getBackgroundTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Returns the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getBackgroundTintMode()>
pub fn FloatingActionButton::background_tint_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_floating_action_button__background_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_floating_action_button__behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getBehavior",
  b"()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;", false,
)

///|
/// signature: ()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<Lcom/google/android/material/floatingactionbutton/FloatingActionButton;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getBehavior()>
pub fn FloatingActionButton::behavior(
  self : FloatingActionButton,
) -> @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior[
  FloatingActionButton,
] {
  let value = m_floating_action_button__behavior.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
        obj,
      )
  }
}

///|
let m_floating_action_button__clear_custom_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"clearCustomSize",
  b"()V", false,
)

///|
/// Clears the custom size for this `FloatingActionButton`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#clearCustomSize()>
pub fn FloatingActionButton::clear_custom_size(
  self : FloatingActionButton,
) -> Unit {
  m_floating_action_button__clear_custom_size.invoke_void_0(self.0)
}

///|
let m_floating_action_button__compat_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getCompatElevation",
  b"()F", false,
)

///|
/// Returns the backward compatible elevation of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getCompatElevation()>
pub fn FloatingActionButton::compat_elevation(
  self : FloatingActionButton,
) -> Float {
  let value = m_floating_action_button__compat_elevation.invoke_f32_0(self.0)
  value
}

///|
let m_floating_action_button__compat_hovered_focused_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getCompatHoveredFocusedTranslationZ",
  b"()F", false,
)

///|
/// Returns the backward compatible hovered/focused translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getCompatHoveredFocusedTranslationZ()>
pub fn FloatingActionButton::compat_hovered_focused_translation_z(
  self : FloatingActionButton,
) -> Float {
  let value = m_floating_action_button__compat_hovered_focused_translation_z.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__compat_pressed_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getCompatPressedTranslationZ",
  b"()F", false,
)

///|
/// Returns the backward compatible pressed translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getCompatPressedTranslationZ()>
pub fn FloatingActionButton::compat_pressed_translation_z(
  self : FloatingActionButton,
) -> Float {
  let value = m_floating_action_button__compat_pressed_translation_z.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__content_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getContentBackground",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the FloatingActionButton's background, minus any compatible shadow implementation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getContentBackground()>
pub fn FloatingActionButton::content_background(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_floating_action_button__content_background.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_floating_action_button__custom_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getCustomSize",
  b"()I", false,
)

///|
/// Returns the custom size for this `FloatingActionButton`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getCustomSize()>
pub fn FloatingActionButton::custom_size(self : FloatingActionButton) -> Int32 {
  let value = m_floating_action_button__custom_size.invoke_i32_0(self.0)
  value
}

///|
let m_floating_action_button__drawable_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"drawableStateChanged",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#drawableStateChanged()>
pub fn FloatingActionButton::drawable_state_changed(
  self : FloatingActionButton,
) -> Unit {
  m_floating_action_button__drawable_state_changed.invoke_void_0(self.0)
}

///|
let m_floating_action_button__expanded_component_id_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getExpandedComponentIdHint",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getExpandedComponentIdHint()>
pub fn FloatingActionButton::expanded_component_id_hint(
  self : FloatingActionButton,
) -> Int32 {
  let value = m_floating_action_button__expanded_component_id_hint.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__get_content_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getContentRect",
  b"(Landroid/graphics/Rect;)Z", false,
)

///|
/// Return in `rect` the bounds of the actual floating action button content in view-local coordinates.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getContentRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_content_rect(
  self : FloatingActionButton,
  rect : T,
) -> Bool {
  let value = m_floating_action_button__get_content_rect.invoke_bool_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
  value
}

///|
let m_floating_action_button__get_measured_content_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getMeasuredContentRect",
  b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Return in `rect` the bounds of the actual floating action button content in view-local coordinates.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getMeasuredContentRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_measured_content_rect(
  self : FloatingActionButton,
  rect : T,
) -> Unit {
  m_floating_action_button__get_measured_content_rect.invoke_void_obj(
    self.0,
    rect.as_rect().as_jobject(),
  )
}

///|
let m_floating_action_button__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"hide",
  b"()V", false,
)

///|
/// Hides the button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#hide()>
pub fn FloatingActionButton::hide(self : FloatingActionButton) -> Unit {
  m_floating_action_button__hide.invoke_void_0(self.0)
}

///|
let m_floating_action_button__hide_motion_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getHideMotionSpec",
  b"()Lcom/google/android/material/animation/MotionSpec;", false,
)

///|
/// Returns the motion spec for the hide animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getHideMotionSpec()>
pub fn FloatingActionButton::hide_motion_spec(
  self : FloatingActionButton,
) -> @ComGoogleAndroidMaterialAnimation.MotionSpec? {
  let value = m_floating_action_button__hide_motion_spec.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidMaterialAnimation.MotionSpec::from_jobject(obj))
  }
}

///|
let m_floating_action_button__hide_on_visibility_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"hide",
  b"(Lcom/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener;)V",
  false,
)

///|
/// Hides the button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#hide(com.google.android.material.floatingactionbutton.FloatingActionButton.OnVisibilityChangedListener)>
pub fn[T : IsFloatingActionButton_OnVisibilityChangedListener] FloatingActionButton::hide_on_visibility_changed_listener(
  self : FloatingActionButton,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_floating_action_button_on_visibility_changed_listener()
      .as_jobject()
  }
  m_floating_action_button__hide_on_visibility_changed_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__is_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"isExpanded",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#isExpanded()>
pub fn FloatingActionButton::is_expanded(self : FloatingActionButton) -> Bool {
  let value = m_floating_action_button__is_expanded.invoke_bool_0(self.0)
  value
}

///|
let m_floating_action_button__is_or_will_be_hidden : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"isOrWillBeHidden",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#isOrWillBeHidden()>
pub fn FloatingActionButton::is_or_will_be_hidden(
  self : FloatingActionButton,
) -> Bool {
  let value = m_floating_action_button__is_or_will_be_hidden.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__is_or_will_be_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"isOrWillBeShown",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#isOrWillBeShown()>
pub fn FloatingActionButton::is_or_will_be_shown(
  self : FloatingActionButton,
) -> Bool {
  let value = m_floating_action_button__is_or_will_be_shown.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__jump_drawables_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"jumpDrawablesToCurrentState",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#jumpDrawablesToCurrentState()>
pub fn FloatingActionButton::jump_drawables_to_current_state(
  self : FloatingActionButton,
) -> Unit {
  m_floating_action_button__jump_drawables_to_current_state.invoke_void_0(
    self.0,
  )
}

///|
let m_floating_action_button__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"<init>",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#FloatingActionButton(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] FloatingActionButton::new(
  context : T,
) -> FloatingActionButton {
  let made = m_floating_action_button__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => FloatingActionButton::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#FloatingActionButton(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] FloatingActionButton::new_attribute_set(
  context : T0,
  attrs : T1?,
) -> FloatingActionButton {
  let args = m_floating_action_button__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_floating_action_button__new_attribute_set.invoke_new(args)
  m_floating_action_button__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FloatingActionButton::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#FloatingActionButton(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] FloatingActionButton::new_attribute_set_int(
  context : T0,
  attrs : T1?,
  def_style_attr : Int32,
) -> FloatingActionButton {
  let args = m_floating_action_button__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_floating_action_button__new_attribute_set_int.invoke_new(args)
  m_floating_action_button__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FloatingActionButton::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onAttachedToWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onAttachedToWindow()>
pub fn FloatingActionButton::on_attached_to_window(
  self : FloatingActionButton,
) -> Unit {
  m_floating_action_button__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_floating_action_button__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onDetachedFromWindow",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onDetachedFromWindow()>
pub fn FloatingActionButton::on_detached_from_window(
  self : FloatingActionButton,
) -> Unit {
  m_floating_action_button__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_floating_action_button__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onMeasure",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onMeasure(int,%20int)>
pub fn FloatingActionButton::on_measure(
  self : FloatingActionButton,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_floating_action_button__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_floating_action_button__on_restore_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onRestoreInstanceState",
  b"(Landroid/os/Parcelable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] FloatingActionButton::on_restore_instance_state(
  self : FloatingActionButton,
  state : T,
) -> Unit {
  m_floating_action_button__on_restore_instance_state.invoke_void_obj(
    self.0,
    state.as_parcelable().as_jobject(),
  )
}

///|
let m_floating_action_button__on_save_instance_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onSaveInstanceState",
  b"()Landroid/os/Parcelable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onSaveInstanceState()>
pub fn FloatingActionButton::on_save_instance_state(
  self : FloatingActionButton,
) -> @AndroidOs.Parcelable? {
  let value = m_floating_action_button__on_save_instance_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Parcelable::from_jobject(obj))
  }
}

///|
let m_floating_action_button__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"onTouchEvent",
  b"(Landroid/view/MotionEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_touch_event(
  self : FloatingActionButton,
  ev : T,
) -> Bool {
  let value = m_floating_action_button__on_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_floating_action_button__remove_on_hide_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"removeOnHideAnimationListener",
  b"(Landroid/animation/Animator$AnimatorListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#removeOnHideAnimationListener(android.animation.Animator.AnimatorListener)>
pub fn[T : @AndroidAnimation.IsAnimator_AnimatorListener] FloatingActionButton::remove_on_hide_animation_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__remove_on_hide_animation_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_floating_action_button__remove_on_show_animation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"removeOnShowAnimationListener",
  b"(Landroid/animation/Animator$AnimatorListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#removeOnShowAnimationListener(android.animation.Animator.AnimatorListener)>
pub fn[T : @AndroidAnimation.IsAnimator_AnimatorListener] FloatingActionButton::remove_on_show_animation_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__remove_on_show_animation_listener.invoke_void_obj(
    self.0,
    listener.as_animator_animator_listener().as_jobject(),
  )
}

///|
let m_floating_action_button__remove_transformation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"removeTransformationCallback",
  b"(Lcom/google/android/material/animation/TransformationCallback;)V", false,
)

///|
/// Remove the `TransformationCallback` from this view.
/// signature: (Lcom/google/android/material/animation/TransformationCallback<+Lcom/google/android/material/floatingactionbutton/FloatingActionButton;>;)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#removeTransformationCallback(com.google.android.material.animation.TransformationCallback)>
pub fn[T : @ComGoogleAndroidMaterialAnimation.IsTransformationCallback] FloatingActionButton::remove_transformation_callback(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  m_floating_action_button__remove_transformation_callback.invoke_void_obj(
    self.0,
    listener.as_transformation_callback().as_jobject(),
  )
}

///|
let m_floating_action_button__ripple_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getRippleColor",
  b"()I", false,
)

///|
/// Returns the ripple color for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getRippleColor()>
pub fn FloatingActionButton::ripple_color(self : FloatingActionButton) -> Int32 {
  let value = m_floating_action_button__ripple_color.invoke_i32_0(self.0)
  value
}

///|
let m_floating_action_button__ripple_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getRippleColorStateList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the ripple color for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getRippleColorStateList()>
pub fn FloatingActionButton::ripple_color_state_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_floating_action_button__ripple_color_state_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_floating_action_button__set_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setBackgroundColor",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setBackgroundColor(int)>
pub fn FloatingActionButton::set_background_color(
  self : FloatingActionButton,
  color : Int32,
) -> Unit {
  m_floating_action_button__set_background_color.invoke_void_i32(self.0, color)
}

///|
let m_floating_action_button__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setBackgroundDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_background_drawable(
  self : FloatingActionButton,
  background : T,
) -> Unit {
  m_floating_action_button__set_background_drawable.invoke_void_obj(
    self.0,
    background.as_drawable().as_jobject(),
  )
}

///|
let m_floating_action_button__set_background_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setBackgroundResource",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setBackgroundResource(int)>
pub fn FloatingActionButton::set_background_resource(
  self : FloatingActionButton,
  resid : Int32,
) -> Unit {
  m_floating_action_button__set_background_resource.invoke_void_i32(
    self.0,
    resid,
  )
}

///|
let m_floating_action_button__set_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setBackgroundTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_background_tint_list(
  self : FloatingActionButton,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_floating_action_button__set_background_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setBackgroundTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Specifies the blending mode used to apply the tint specified by #setBackgroundTintList(ColorStateList)}} to the background drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_background_tint_mode(
  self : FloatingActionButton,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_floating_action_button__set_background_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setClickable",
  b"(Z)V", false,
)

///|
/// Sets the clickable state of this view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setClickable(boolean)>
pub fn FloatingActionButton::set_clickable(
  self : FloatingActionButton,
  clickable : Bool,
) -> Unit {
  m_floating_action_button__set_clickable.invoke_void_bool(self.0, clickable)
}

///|
let m_floating_action_button__set_compat_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatElevation",
  b"(F)V", false,
)

///|
/// Updates the backward compatible elevation of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatElevation(float)>
pub fn FloatingActionButton::set_compat_elevation(
  self : FloatingActionButton,
  elevation : Float,
) -> Unit {
  m_floating_action_button__set_compat_elevation.invoke_void_f32(
    self.0,
    elevation,
  )
}

///|
let m_floating_action_button__set_compat_elevation_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatElevationResource",
  b"(I)V", false,
)

///|
/// Updates the backward compatible elevation of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatElevationResource(int)>
pub fn FloatingActionButton::set_compat_elevation_resource(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  m_floating_action_button__set_compat_elevation_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_floating_action_button__set_compat_hovered_focused_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatHoveredFocusedTranslationZ",
  b"(F)V", false,
)

///|
/// Updates the backward compatible hovered/focused translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatHoveredFocusedTranslationZ(float)>
pub fn FloatingActionButton::set_compat_hovered_focused_translation_z(
  self : FloatingActionButton,
  translation_z : Float,
) -> Unit {
  m_floating_action_button__set_compat_hovered_focused_translation_z.invoke_void_f32(
    self.0,
    translation_z,
  )
}

///|
let m_floating_action_button__set_compat_hovered_focused_translation_z_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatHoveredFocusedTranslationZResource",
  b"(I)V", false,
)

///|
/// Updates the backward compatible hovered/focused translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatHoveredFocusedTranslationZResource(int)>
pub fn FloatingActionButton::set_compat_hovered_focused_translation_z_resource(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  m_floating_action_button__set_compat_hovered_focused_translation_z_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_floating_action_button__set_compat_pressed_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatPressedTranslationZ",
  b"(F)V", false,
)

///|
/// Updates the backward compatible pressed translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatPressedTranslationZ(float)>
pub fn FloatingActionButton::set_compat_pressed_translation_z(
  self : FloatingActionButton,
  translation_z : Float,
) -> Unit {
  m_floating_action_button__set_compat_pressed_translation_z.invoke_void_f32(
    self.0,
    translation_z,
  )
}

///|
let m_floating_action_button__set_compat_pressed_translation_z_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCompatPressedTranslationZResource",
  b"(I)V", false,
)

///|
/// Updates the backward compatible pressed translationZ of the FloatingActionButton.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCompatPressedTranslationZResource(int)>
pub fn FloatingActionButton::set_compat_pressed_translation_z_resource(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  m_floating_action_button__set_compat_pressed_translation_z_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_floating_action_button__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setContentDescription",
  b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// Sets the content description for this view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FloatingActionButton::set_content_description(
  self : FloatingActionButton,
  content_description : T,
) -> Unit {
  m_floating_action_button__set_content_description.invoke_void_obj(
    self.0,
    content_description.to_char_sequence(),
  )
}

///|
let m_floating_action_button__set_custom_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setCustomSize",
  b"(I)V", false,
)

///|
/// Sets the size of the button to be a custom value in pixels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setCustomSize(int)>
pub fn FloatingActionButton::set_custom_size(
  self : FloatingActionButton,
  size : Int32,
) -> Unit {
  m_floating_action_button__set_custom_size.invoke_void_i32(self.0, size)
}

///|
let m_floating_action_button__set_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setElevation",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setElevation(float)>
pub fn FloatingActionButton::set_elevation(
  self : FloatingActionButton,
  elevation : Float,
) -> Unit {
  m_floating_action_button__set_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_floating_action_button__set_ensure_min_touch_target_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setEnsureMinTouchTargetSize",
  b"(Z)V", false,
)

///|
/// Sets whether this FloatingActionButton should expand its bounds (if needed) to meet the minimum touch target size.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setEnsureMinTouchTargetSize(boolean)>
pub fn FloatingActionButton::set_ensure_min_touch_target_size(
  self : FloatingActionButton,
  flag : Bool,
) -> Unit {
  m_floating_action_button__set_ensure_min_touch_target_size.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_floating_action_button__set_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setExpanded",
  b"(Z)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setExpanded(boolean)>
pub fn FloatingActionButton::set_expanded(
  self : FloatingActionButton,
  expanded : Bool,
) -> Bool {
  let args = m_floating_action_button__set_expanded.borrow_args(1)
  args.set_bool(0, expanded)
  let value = m_floating_action_button__set_expanded.invoke_bool(self.0, args)
  m_floating_action_button__set_expanded.release_args()
  value
}

///|
let m_floating_action_button__set_expanded_component_id_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setExpandedComponentIdHint",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setExpandedComponentIdHint(int)>
pub fn FloatingActionButton::set_expanded_component_id_hint(
  self : FloatingActionButton,
  expanded_component_id_hint : Int32,
) -> Unit {
  m_floating_action_button__set_expanded_component_id_hint.invoke_void_i32(
    self.0,
    expanded_component_id_hint,
  )
}

///|
let m_floating_action_button__set_hide_motion_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setHideMotionSpec",
  b"(Lcom/google/android/material/animation/MotionSpec;)V", false,
)

///|
/// Updates the motion spec for the hide animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setHideMotionSpec(com.google.android.material.animation.MotionSpec)>
pub fn[T : @ComGoogleAndroidMaterialAnimation.IsMotionSpec] FloatingActionButton::set_hide_motion_spec(
  self : FloatingActionButton,
  spec : T?,
) -> Unit {
  let held0 = match spec {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_spec().as_jobject()
  }
  m_floating_action_button__set_hide_motion_spec.invoke_void_obj(self.0, held0)
}

///|
let m_floating_action_button__set_hide_motion_spec_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setHideMotionSpecResource",
  b"(I)V", false,
)

///|
/// Updates the motion spec for the hide animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setHideMotionSpecResource(int)>
pub fn FloatingActionButton::set_hide_motion_spec_resource(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  m_floating_action_button__set_hide_motion_spec_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_floating_action_button__set_image_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setImageDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setImageDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_image_drawable(
  self : FloatingActionButton,
  drawable : T?,
) -> Unit {
  let held0 = match drawable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_floating_action_button__set_image_drawable.invoke_void_obj(self.0, held0)
}

///|
let m_floating_action_button__set_image_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setImageResource",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setImageResource(int)>
pub fn FloatingActionButton::set_image_resource(
  self : FloatingActionButton,
  res_id : Int32,
) -> Unit {
  m_floating_action_button__set_image_resource.invoke_void_i32(self.0, res_id)
}

///|
let m_floating_action_button__set_max_image_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setMaxImageSize",
  b"(I)V", false,
)

///|
/// Sets the max image size for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setMaxImageSize(int)>
pub fn FloatingActionButton::set_max_image_size(
  self : FloatingActionButton,
  image_size : Int32,
) -> Unit {
  m_floating_action_button__set_max_image_size.invoke_void_i32(
    self.0,
    image_size,
  )
}

///|
let m_floating_action_button__set_ripple_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setRippleColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the ripple color for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setRippleColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_ripple_color(
  self : FloatingActionButton,
  color : T?,
) -> Unit {
  let held0 = match color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_floating_action_button__set_ripple_color.invoke_void_obj(self.0, held0)
}

///|
let m_floating_action_button__set_ripple_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setRippleColor",
  b"(I)V", false,
)

///|
/// Sets the ripple color for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setRippleColor(int)>
pub fn FloatingActionButton::set_ripple_color_int(
  self : FloatingActionButton,
  color : Int32,
) -> Unit {
  m_floating_action_button__set_ripple_color_int.invoke_void_i32(self.0, color)
}

///|
let m_floating_action_button__set_scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setScaleX",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setScaleX(float)>
pub fn FloatingActionButton::set_scale_x(
  self : FloatingActionButton,
  scale_x : Float,
) -> Unit {
  m_floating_action_button__set_scale_x.invoke_void_f32(self.0, scale_x)
}

///|
let m_floating_action_button__set_scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setScaleY",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setScaleY(float)>
pub fn FloatingActionButton::set_scale_y(
  self : FloatingActionButton,
  scale_y : Float,
) -> Unit {
  m_floating_action_button__set_scale_y.invoke_void_f32(self.0, scale_y)
}

///|
let m_floating_action_button__set_shadow_padding_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setShadowPaddingEnabled",
  b"(Z)V", false,
)

///|
/// Set whether padding to show compat shadows should be added.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setShadowPaddingEnabled(boolean)>
pub fn FloatingActionButton::set_shadow_padding_enabled(
  self : FloatingActionButton,
  shadow_padding_enabled : Bool,
) -> Unit {
  m_floating_action_button__set_shadow_padding_enabled.invoke_void_bool(
    self.0,
    shadow_padding_enabled,
  )
}

///|
let m_floating_action_button__set_shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setShapeAppearanceModel",
  b"(Lcom/google/android/material/shape/ShapeAppearanceModel;)V", false,
)

///|
/// Sets the `ShapeAppearanceModel` for this `FloatingActionButton`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setShapeAppearanceModel(com.google.android.material.shape.ShapeAppearanceModel)>
pub fn[T : @ComGoogleAndroidMaterialShape.IsShapeAppearanceModel] FloatingActionButton::set_shape_appearance_model(
  self : FloatingActionButton,
  shape_appearance : T,
) -> Unit {
  m_floating_action_button__set_shape_appearance_model.invoke_void_obj(
    self.0,
    shape_appearance.as_shape_appearance_model().as_jobject(),
  )
}

///|
let m_floating_action_button__set_show_motion_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setShowMotionSpec",
  b"(Lcom/google/android/material/animation/MotionSpec;)V", false,
)

///|
/// Updates the motion spec for the show animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setShowMotionSpec(com.google.android.material.animation.MotionSpec)>
pub fn[T : @ComGoogleAndroidMaterialAnimation.IsMotionSpec] FloatingActionButton::set_show_motion_spec(
  self : FloatingActionButton,
  spec : T?,
) -> Unit {
  let held0 = match spec {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_motion_spec().as_jobject()
  }
  m_floating_action_button__set_show_motion_spec.invoke_void_obj(self.0, held0)
}

///|
let m_floating_action_button__set_show_motion_spec_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setShowMotionSpecResource",
  b"(I)V", false,
)

///|
/// Updates the motion spec for the show animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setShowMotionSpecResource(int)>
pub fn FloatingActionButton::set_show_motion_spec_resource(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  m_floating_action_button__set_show_motion_spec_resource.invoke_void_i32(
    self.0,
    id,
  )
}

///|
let m_floating_action_button__set_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setSize",
  b"(I)V", false,
)

///|
/// Sets the size of the button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setSize(int)>
pub fn FloatingActionButton::set_size(
  self : FloatingActionButton,
  size : Int32,
) -> Unit {
  m_floating_action_button__set_size.invoke_void_i32(self.0, size)
}

///|
let m_floating_action_button__set_support_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setSupportBackgroundTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Compat method to support `TintableBackgroundView`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setSupportBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_support_background_tint_list(
  self : FloatingActionButton,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_floating_action_button__set_support_background_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_support_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setSupportBackgroundTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Compat method to support `TintableBackgroundView`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setSupportBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_support_background_tint_mode(
  self : FloatingActionButton,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_floating_action_button__set_support_background_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_support_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setSupportImageTintList",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setSupportImageTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_support_image_tint_list(
  self : FloatingActionButton,
  tint : T?,
) -> Unit {
  let held0 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_floating_action_button__set_support_image_tint_list.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_support_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setSupportImageTintMode",
  b"(Landroid/graphics/PorterDuff$Mode;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setSupportImageTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_support_image_tint_mode(
  self : FloatingActionButton,
  tint_mode : T?,
) -> Unit {
  let held0 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  m_floating_action_button__set_support_image_tint_mode.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__set_translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setTranslationX",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setTranslationX(float)>
pub fn FloatingActionButton::set_translation_x(
  self : FloatingActionButton,
  translation_x : Float,
) -> Unit {
  m_floating_action_button__set_translation_x.invoke_void_f32(
    self.0,
    translation_x,
  )
}

///|
let m_floating_action_button__set_translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setTranslationY",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setTranslationY(float)>
pub fn FloatingActionButton::set_translation_y(
  self : FloatingActionButton,
  translation_y : Float,
) -> Unit {
  m_floating_action_button__set_translation_y.invoke_void_f32(
    self.0,
    translation_y,
  )
}

///|
let m_floating_action_button__set_translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setTranslationZ",
  b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setTranslationZ(float)>
pub fn FloatingActionButton::set_translation_z(
  self : FloatingActionButton,
  translation_z : Float,
) -> Unit {
  m_floating_action_button__set_translation_z.invoke_void_f32(
    self.0,
    translation_z,
  )
}

///|
let m_floating_action_button__set_use_compat_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setUseCompatPadding",
  b"(Z)V", false,
)

///|
/// Set whether FloatingActionButton should add inner padding on platforms Lollipop and after, to ensure consistent dimensions on all platforms.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setUseCompatPadding(boolean)>
pub fn FloatingActionButton::set_use_compat_padding(
  self : FloatingActionButton,
  use_compat_padding : Bool,
) -> Unit {
  m_floating_action_button__set_use_compat_padding.invoke_void_bool(
    self.0,
    use_compat_padding,
  )
}

///|
let m_floating_action_button__set_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"setVisibility",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#setVisibility(int)>
pub fn FloatingActionButton::set_visibility(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit {
  m_floating_action_button__set_visibility.invoke_void_i32(self.0, visibility)
}

///|
let m_floating_action_button__shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getShapeAppearanceModel",
  b"()Lcom/google/android/material/shape/ShapeAppearanceModel;", false,
)

///|
/// Returns the `ShapeAppearanceModel` for this `FloatingActionButton`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getShapeAppearanceModel()>
pub fn FloatingActionButton::shape_appearance_model(
  self : FloatingActionButton,
) -> @ComGoogleAndroidMaterialShape.ShapeAppearanceModel {
  let value = m_floating_action_button__shape_appearance_model.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(obj)
  }
}

///|
let m_floating_action_button__should_ensure_min_touch_target_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"shouldEnsureMinTouchTargetSize",
  b"()Z", false,
)

///|
/// Returns whether this fab will expand its bounds (if needed) to meet the minimum touch target size.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#shouldEnsureMinTouchTargetSize()>
pub fn FloatingActionButton::should_ensure_min_touch_target_size(
  self : FloatingActionButton,
) -> Bool {
  let value = m_floating_action_button__should_ensure_min_touch_target_size.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_floating_action_button__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"show",
  b"()V", false,
)

///|
/// Shows the button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#show()>
pub fn FloatingActionButton::show(self : FloatingActionButton) -> Unit {
  m_floating_action_button__show.invoke_void_0(self.0)
}

///|
let m_floating_action_button__show_motion_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getShowMotionSpec",
  b"()Lcom/google/android/material/animation/MotionSpec;", false,
)

///|
/// Returns the motion spec for the show animation.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getShowMotionSpec()>
pub fn FloatingActionButton::show_motion_spec(
  self : FloatingActionButton,
) -> @ComGoogleAndroidMaterialAnimation.MotionSpec? {
  let value = m_floating_action_button__show_motion_spec.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidMaterialAnimation.MotionSpec::from_jobject(obj))
  }
}

///|
let m_floating_action_button__show_on_visibility_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"show",
  b"(Lcom/google/android/material/floatingactionbutton/FloatingActionButton$OnVisibilityChangedListener;)V",
  false,
)

///|
/// Shows the button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#show(com.google.android.material.floatingactionbutton.FloatingActionButton.OnVisibilityChangedListener)>
pub fn[T : IsFloatingActionButton_OnVisibilityChangedListener] FloatingActionButton::show_on_visibility_changed_listener(
  self : FloatingActionButton,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_floating_action_button_on_visibility_changed_listener()
      .as_jobject()
  }
  m_floating_action_button__show_on_visibility_changed_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_floating_action_button__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getSize",
  b"()I", false,
)

///|
/// Returns the chosen size for this button.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getSize()>
pub fn FloatingActionButton::size(self : FloatingActionButton) -> Int32 {
  let value = m_floating_action_button__size.invoke_i32_0(self.0)
  value
}

///|
let m_floating_action_button__support_background_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getSupportBackgroundTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Compat method to support `TintableBackgroundView`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getSupportBackgroundTintList()>
pub fn FloatingActionButton::support_background_tint_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_floating_action_button__support_background_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_floating_action_button__support_background_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getSupportBackgroundTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Compat method to support `TintableBackgroundView`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getSupportBackgroundTintMode()>
pub fn FloatingActionButton::support_background_tint_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_floating_action_button__support_background_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_floating_action_button__support_image_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getSupportImageTintList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getSupportImageTintList()>
pub fn FloatingActionButton::support_image_tint_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_floating_action_button__support_image_tint_list.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_floating_action_button__support_image_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getSupportImageTintMode",
  b"()Landroid/graphics/PorterDuff$Mode;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getSupportImageTintMode()>
pub fn FloatingActionButton::support_image_tint_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_floating_action_button__support_image_tint_mode.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_floating_action_button__use_compat_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton", b"getUseCompatPadding",
  b"()Z", false,
)

///|
/// Returns whether FloatingActionButton will add inner padding on platforms Lollipop and after.
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton#getUseCompatPadding()>
pub fn FloatingActionButton::use_compat_padding(
  self : FloatingActionButton,
) -> Bool {
  let value = m_floating_action_button__use_compat_padding.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatingActionButton::cast(
  obj : T,
) -> FloatingActionButton? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageButton#onSetAlpha(int)>
pub fn FloatingActionButton::on_set_alpha(
  self : FloatingActionButton,
  alpha : Int32,
) -> Bool {
  self.as_image_button().on_set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageButton#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_resolve_pointer_icon(
  self : FloatingActionButton,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_image_button().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::verify_drawable(
  self : FloatingActionButton,
  dr : T,
) -> Bool {
  self.as_image_view().verify_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::invalidate_drawable(
  self : FloatingActionButton,
  dr : T,
) -> Unit {
  self.as_image_view().invalidate_drawable(dr)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#hasOverlappingRendering()>
pub fn FloatingActionButton::has_overlapping_rendering(
  self : FloatingActionButton,
) -> Bool {
  self.as_image_view().has_overlapping_rendering()
}

///|
/// True when ImageView is adjusting its bounds to preserve the aspect ratio of its drawable
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getAdjustViewBounds()>
pub fn FloatingActionButton::adjust_view_bounds(
  self : FloatingActionButton,
) -> Bool {
  self.as_image_view().adjust_view_bounds()
}

///|
/// Set this to true if you want the ImageView to adjust its bounds to preserve the aspect ratio of its drawable.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setAdjustViewBounds(boolean)>
pub fn FloatingActionButton::set_adjust_view_bounds(
  self : FloatingActionButton,
  adjust_view_bounds : Bool,
) -> Unit {
  self.as_image_view().set_adjust_view_bounds(adjust_view_bounds)
}

///|
/// The maximum width of this view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getMaxWidth()>
pub fn FloatingActionButton::max_width(self : FloatingActionButton) -> Int32 {
  self.as_image_view().max_width()
}

///|
/// An optional argument to supply a maximum width for this view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setMaxWidth(int)>
pub fn FloatingActionButton::set_max_width(
  self : FloatingActionButton,
  max_width : Int32,
) -> Unit {
  self.as_image_view().set_max_width(max_width)
}

///|
/// The maximum height of this view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getMaxHeight()>
pub fn FloatingActionButton::max_height(self : FloatingActionButton) -> Int32 {
  self.as_image_view().max_height()
}

///|
/// An optional argument to supply a maximum height for this view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setMaxHeight(int)>
pub fn FloatingActionButton::set_max_height(
  self : FloatingActionButton,
  max_height : Int32,
) -> Unit {
  self.as_image_view().set_max_height(max_height)
}

///|
/// Gets the current Drawable, or null if no Drawable has been assigned.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getDrawable()>
pub fn FloatingActionButton::drawable(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_image_view().drawable()
}

///|
/// Sets the content of this ImageView to the specified Uri.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageURI(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] FloatingActionButton::set_image_uri(
  self : FloatingActionButton,
  uri : T?,
) -> Unit {
  self.as_image_view().set_image_uri(uri)
}

///|
/// Sets the content of this ImageView to the specified Icon.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageIcon(android.graphics.drawable.Icon)>
pub fn[T : @AndroidGraphicsDrawable.IsIcon] FloatingActionButton::set_image_icon(
  self : FloatingActionButton,
  icon : T?,
) -> Unit {
  self.as_image_view().set_image_icon(icon)
}

///|
/// Applies a tint to the image drawable.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_image_tint_list(
  self : FloatingActionButton,
  tint : T?,
) -> Unit {
  self.as_image_view().set_image_tint_list(tint)
}

///|
/// Get the current `android.content.res.ColorStateList` used to tint the image Drawable, or null if no tint is applied.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getImageTintList()>
pub fn FloatingActionButton::image_tint_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  self.as_image_view().image_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setImageTintList(ColorStateList)`} to the image drawable.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_image_tint_mode(
  self : FloatingActionButton,
  tint_mode : T?,
) -> Unit {
  self.as_image_view().set_image_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setImageTintList(ColorStateList)`} to the image drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] FloatingActionButton::set_image_tint_blend_mode(
  self : FloatingActionButton,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_image_view().set_image_tint_blend_mode(blend_mode)
}

///|
/// Gets the blending mode used to apply the tint to the image Drawable
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getImageTintMode()>
pub fn FloatingActionButton::image_tint_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_image_view().image_tint_mode()
}

///|
/// Gets the blending mode used to apply the tint to the image Drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getImageTintBlendMode()>
pub fn FloatingActionButton::image_tint_blend_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_image_view().image_tint_blend_mode()
}

///|
/// Sets a Bitmap as the content of this ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] FloatingActionButton::set_image_bitmap(
  self : FloatingActionButton,
  bm : T,
) -> Unit {
  self.as_image_view().set_image_bitmap(bm)
}

///|
/// Set the state of the current `android.graphics.drawable.StateListDrawable`.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageState(int[],%20boolean)>
pub fn FloatingActionButton::set_image_state(
  self : FloatingActionButton,
  state : @JniRuntime.JIntArray,
  merge : Bool,
) -> Unit {
  self.as_image_view().set_image_state(state, merge)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setSelected(boolean)>
pub fn FloatingActionButton::set_selected(
  self : FloatingActionButton,
  selected : Bool,
) -> Unit {
  self.as_image_view().set_selected(selected)
}

///|
/// Sets the image level, when it is constructed from a `android.graphics.drawable.LevelListDrawable`.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageLevel(int)>
pub fn FloatingActionButton::set_image_level(
  self : FloatingActionButton,
  level : Int32,
) -> Unit {
  self.as_image_view().set_image_level(level)
}

///|
/// Controls how the image should be resized or moved to match the size of this ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setScaleType(android.widget.ImageView.ScaleType)>
pub fn[T : @AndroidWidget.IsImageView_ScaleType] FloatingActionButton::set_scale_type(
  self : FloatingActionButton,
  scale_type : T,
) -> Unit {
  self.as_image_view().set_scale_type(scale_type)
}

///|
/// Returns the current ScaleType that is used to scale the bounds of an image to the bounds of the ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getScaleType()>
pub fn FloatingActionButton::scale_type(
  self : FloatingActionButton,
) -> @AndroidWidget.ImageView_ScaleType? {
  self.as_image_view().scale_type()
}

///|
/// Returns the view's optional matrix.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getImageMatrix()>
pub fn FloatingActionButton::image_matrix(
  self : FloatingActionButton,
) -> @AndroidGraphics.Matrix? {
  self.as_image_view().image_matrix()
}

///|
/// Adds a transformation `Matrix` that is applied to the view's drawable when it is drawn.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] FloatingActionButton::set_image_matrix(
  self : FloatingActionButton,
  matrix : T,
) -> Unit {
  self.as_image_view().set_image_matrix(matrix)
}

///|
/// Return whether this ImageView crops to padding.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getCropToPadding()>
pub fn FloatingActionButton::crop_to_padding(
  self : FloatingActionButton,
) -> Bool {
  self.as_image_view().crop_to_padding()
}

///|
/// Sets whether this ImageView will crop to padding.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setCropToPadding(boolean)>
pub fn FloatingActionButton::set_crop_to_padding(
  self : FloatingActionButton,
  crop_to_padding : Bool,
) -> Unit {
  self.as_image_view().set_crop_to_padding(crop_to_padding)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#onCreateDrawableState(int)>
pub fn FloatingActionButton::on_create_drawable_state(
  self : FloatingActionButton,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_image_view().on_create_drawable_state(extra_space)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#onRtlPropertiesChanged(int)>
pub fn FloatingActionButton::on_rtl_properties_changed(
  self : FloatingActionButton,
  layout_direction : Int32,
) -> Unit {
  self.as_image_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setFrame(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::set_frame(
  self : FloatingActionButton,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Bool {
  self.as_image_view().set_frame(l, t, r, b)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#drawableHotspotChanged(float,%20float)>
pub fn FloatingActionButton::drawable_hotspot_changed(
  self : FloatingActionButton,
  x : Float,
  y : Float,
) -> Unit {
  self.as_image_view().drawable_hotspot_changed(x, y)
}

///|
/// Applies a temporary transformation `Matrix` to the view's drawable when it is drawn.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#animateTransform(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] FloatingActionButton::animate_transform(
  self : FloatingActionButton,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_image_view().animate_transform(matrix)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] FloatingActionButton::on_draw(
  self : FloatingActionButton,
  canvas : T,
) -> Unit {
  self.as_image_view().on_draw(canvas)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getBaseline()>
pub fn FloatingActionButton::baseline(self : FloatingActionButton) -> Int32 {
  self.as_image_view().baseline()
}

///|
/// Set the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setBaseline(int)>
pub fn FloatingActionButton::set_baseline(
  self : FloatingActionButton,
  baseline : Int32,
) -> Unit {
  self.as_image_view().set_baseline(baseline)
}

///|
/// Sets whether the baseline of this view to the bottom of the view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setBaselineAlignBottom(boolean)>
pub fn FloatingActionButton::set_baseline_align_bottom(
  self : FloatingActionButton,
  aligned : Bool,
) -> Unit {
  self.as_image_view().set_baseline_align_bottom(aligned)
}

///|
/// Checks whether this view's baseline is considered the bottom of the view.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getBaselineAlignBottom()>
pub fn FloatingActionButton::baseline_align_bottom(
  self : FloatingActionButton,
) -> Bool {
  self.as_image_view().baseline_align_bottom()
}

///|
/// Sets a tinting option for the image.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setColorFilter(int,%20android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_color_filter_int_mode(
  self : FloatingActionButton,
  color : Int32,
  mode : T,
) -> Unit {
  self.as_image_view().set_color_filter_int_mode(color, mode)
}

///|
/// Set a tinting option for the image.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setColorFilter(int)>
pub fn FloatingActionButton::set_color_filter_int(
  self : FloatingActionButton,
  color : Int32,
) -> Unit {
  self.as_image_view().set_color_filter_int(color)
}

///|
/// Removes the image's `android.graphics.ColorFilter`.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#clearColorFilter()>
pub fn FloatingActionButton::clear_color_filter(
  self : FloatingActionButton,
) -> Unit {
  self.as_image_view().clear_color_filter()
}

///|
/// Returns the active color filter for this ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getColorFilter()>
pub fn FloatingActionButton::color_filter(
  self : FloatingActionButton,
) -> @AndroidGraphics.ColorFilter? {
  self.as_image_view().color_filter()
}

///|
/// Apply an arbitrary colorfilter to the image.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setColorFilter(android.graphics.ColorFilter)>
pub fn[T : @AndroidGraphics.IsColorFilter] FloatingActionButton::set_color_filter(
  self : FloatingActionButton,
  cf : T,
) -> Unit {
  self.as_image_view().set_color_filter(cf)
}

///|
/// Returns the alpha that will be applied to the drawable of this ImageView.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#getImageAlpha()>
pub fn FloatingActionButton::image_alpha(self : FloatingActionButton) -> Int32 {
  self.as_image_view().image_alpha()
}

///|
/// Sets the alpha value that should be applied to the image.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setImageAlpha(int)>
pub fn FloatingActionButton::set_image_alpha(
  self : FloatingActionButton,
  alpha : Int32,
) -> Unit {
  self.as_image_view().set_image_alpha(alpha)
}

///|
/// Sets the alpha value that should be applied to the image.
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#setAlpha(int)>
pub fn FloatingActionButton::set_alpha(
  self : FloatingActionButton,
  alpha : Int32,
) -> Unit {
  self.as_image_view().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#isOpaque()>
pub fn FloatingActionButton::is_opaque(self : FloatingActionButton) -> Bool {
  self.as_image_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/ImageView#onVisibilityAggregated(boolean)>
pub fn FloatingActionButton::on_visibility_aggregated(
  self : FloatingActionButton,
  is_visible : Bool,
) -> Unit {
  self.as_image_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn FloatingActionButton::get_attribute_resolution_stack(
  self : FloatingActionButton,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn FloatingActionButton::attribute_source_resource_map(
  self : FloatingActionButton,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn FloatingActionButton::explicit_style(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn FloatingActionButton::is_showing_layout_bounds(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] FloatingActionButton::save_attribute_data_for_styleable(
  self : FloatingActionButton,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn FloatingActionButton::to_string_(self : FloatingActionButton) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn FloatingActionButton::vertical_fading_edge_length(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn FloatingActionButton::set_fading_edge_length(
  self : FloatingActionButton,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn FloatingActionButton::clear_pending_credential_request(
  self : FloatingActionButton,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] FloatingActionButton::set_pending_credential_request(
  self : FloatingActionButton,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn FloatingActionButton::horizontal_fading_edge_length(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn FloatingActionButton::vertical_scrollbar_width(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn FloatingActionButton::horizontal_scrollbar_height(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_vertical_scrollbar_thumb_drawable(
  self : FloatingActionButton,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_vertical_scrollbar_track_drawable(
  self : FloatingActionButton,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_horizontal_scrollbar_thumb_drawable(
  self : FloatingActionButton,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_horizontal_scrollbar_track_drawable(
  self : FloatingActionButton,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn FloatingActionButton::vertical_scrollbar_thumb_drawable(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn FloatingActionButton::vertical_scrollbar_track_drawable(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn FloatingActionButton::horizontal_scrollbar_thumb_drawable(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn FloatingActionButton::horizontal_scrollbar_track_drawable(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn FloatingActionButton::set_vertical_scrollbar_position(
  self : FloatingActionButton,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn FloatingActionButton::vertical_scrollbar_position(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn FloatingActionButton::set_scroll_indicators(
  self : FloatingActionButton,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn FloatingActionButton::set_scroll_indicators_int(
  self : FloatingActionButton,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn FloatingActionButton::scroll_indicators(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] FloatingActionButton::set_on_scroll_change_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] FloatingActionButton::set_on_focus_change_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] FloatingActionButton::add_on_layout_change_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] FloatingActionButton::remove_on_layout_change_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] FloatingActionButton::add_on_attach_state_change_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] FloatingActionButton::remove_on_attach_state_change_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn FloatingActionButton::on_focus_change_listener(
  self : FloatingActionButton,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] FloatingActionButton::set_on_click_listener(
  self : FloatingActionButton,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn FloatingActionButton::has_on_click_listeners(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] FloatingActionButton::set_on_long_click_listener(
  self : FloatingActionButton,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn FloatingActionButton::has_on_long_click_listeners(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] FloatingActionButton::set_on_context_click_listener(
  self : FloatingActionButton,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] FloatingActionButton::set_on_create_context_menu_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn FloatingActionButton::perform_click(self : FloatingActionButton) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn FloatingActionButton::call_on_click(self : FloatingActionButton) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn FloatingActionButton::perform_long_click(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn FloatingActionButton::perform_long_click_float_float(
  self : FloatingActionButton,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn FloatingActionButton::perform_context_click_float_float(
  self : FloatingActionButton,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn FloatingActionButton::perform_context_click(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn FloatingActionButton::show_context_menu(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn FloatingActionButton::show_context_menu_float_float(
  self : FloatingActionButton,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] FloatingActionButton::start_action_mode(
  self : FloatingActionButton,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] FloatingActionButton::start_action_mode_int(
  self : FloatingActionButton,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] FloatingActionButton::set_on_key_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] FloatingActionButton::set_on_touch_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] FloatingActionButton::set_on_generic_motion_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] FloatingActionButton::set_on_hover_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] FloatingActionButton::set_on_drag_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn FloatingActionButton::set_reveal_on_focus_hint(
  self : FloatingActionButton,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn FloatingActionButton::reveal_on_focus_hint(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::request_rectangle_on_screen(
  self : FloatingActionButton,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::request_rectangle_on_screen_bool(
  self : FloatingActionButton,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn FloatingActionButton::clear_focus(self : FloatingActionButton) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn FloatingActionButton::has_focus(self : FloatingActionButton) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn FloatingActionButton::has_focusable(self : FloatingActionButton) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn FloatingActionButton::has_explicit_focusable(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::on_focus_changed(
  self : FloatingActionButton,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FloatingActionButton::set_accessibility_pane_title(
  self : FloatingActionButton,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn FloatingActionButton::accessibility_pane_title(
  self : FloatingActionButton,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn FloatingActionButton::send_accessibility_event(
  self : FloatingActionButton,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FloatingActionButton::announce_for_accessibility(
  self : FloatingActionButton,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::on_provide_structure(
  self : FloatingActionButton,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::on_provide_autofill_structure(
  self : FloatingActionButton,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::on_provide_content_capture_structure(
  self : FloatingActionButton,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::on_provide_virtual_structure(
  self : FloatingActionButton,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::on_provide_autofill_virtual_structure(
  self : FloatingActionButton,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] FloatingActionButton::set_on_receive_content_listener(
  self : FloatingActionButton,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] FloatingActionButton::perform_receive_content(
  self : FloatingActionButton,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] FloatingActionButton::on_receive_content(
  self : FloatingActionButton,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn FloatingActionButton::receive_content_mime_types(
  self : FloatingActionButton,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] FloatingActionButton::autofill_autofill_value(
  self : FloatingActionButton,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] FloatingActionButton::autofill(
  self : FloatingActionButton,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn FloatingActionButton::autofill_id(
  self : FloatingActionButton,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn FloatingActionButton::pending_credential_request(
  self : FloatingActionButton,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn FloatingActionButton::pending_credential_callback(
  self : FloatingActionButton,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] FloatingActionButton::set_autofill_id(
  self : FloatingActionButton,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn FloatingActionButton::autofill_type(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn FloatingActionButton::autofill_hints(
  self : FloatingActionButton,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn FloatingActionButton::autofill_value(
  self : FloatingActionButton,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn FloatingActionButton::important_for_autofill(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn FloatingActionButton::set_important_for_autofill(
  self : FloatingActionButton,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn FloatingActionButton::is_important_for_autofill(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn FloatingActionButton::set_content_sensitivity(
  self : FloatingActionButton,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn FloatingActionButton::content_sensitivity(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn FloatingActionButton::is_content_sensitive(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn FloatingActionButton::important_for_content_capture(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn FloatingActionButton::set_important_for_content_capture(
  self : FloatingActionButton,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn FloatingActionButton::is_important_for_content_capture(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] FloatingActionButton::set_content_capture_session(
  self : FloatingActionButton,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn FloatingActionButton::content_capture_session(
  self : FloatingActionButton,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::dispatch_provide_structure(
  self : FloatingActionButton,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] FloatingActionButton::dispatch_provide_autofill_structure(
  self : FloatingActionButton,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn FloatingActionButton::is_visible_to_user_for_autofill(
  self : FloatingActionButton,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn FloatingActionButton::accessibility_delegate(
  self : FloatingActionButton,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] FloatingActionButton::set_accessibility_delegate(
  self : FloatingActionButton,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn FloatingActionButton::state_description(
  self : FloatingActionButton,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn FloatingActionButton::content_description(
  self : FloatingActionButton,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FloatingActionButton::set_state_description(
  self : FloatingActionButton,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn FloatingActionButton::set_accessibility_traversal_before(
  self : FloatingActionButton,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn FloatingActionButton::accessibility_traversal_before(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn FloatingActionButton::set_accessibility_traversal_after(
  self : FloatingActionButton,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn FloatingActionButton::accessibility_traversal_after(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn FloatingActionButton::label_for(self : FloatingActionButton) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn FloatingActionButton::set_label_for(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn FloatingActionButton::is_focused(self : FloatingActionButton) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn FloatingActionButton::find_focus(
  self : FloatingActionButton,
) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn FloatingActionButton::is_scroll_container(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn FloatingActionButton::set_scroll_container(
  self : FloatingActionButton,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn FloatingActionButton::drawing_cache_quality(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn FloatingActionButton::set_drawing_cache_quality(
  self : FloatingActionButton,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn FloatingActionButton::keep_screen_on(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn FloatingActionButton::set_keep_screen_on(
  self : FloatingActionButton,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn FloatingActionButton::next_focus_left_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn FloatingActionButton::set_next_focus_left_id(
  self : FloatingActionButton,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn FloatingActionButton::next_focus_right_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn FloatingActionButton::set_next_focus_right_id(
  self : FloatingActionButton,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn FloatingActionButton::next_focus_up_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn FloatingActionButton::set_next_focus_up_id(
  self : FloatingActionButton,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn FloatingActionButton::next_focus_down_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn FloatingActionButton::set_next_focus_down_id(
  self : FloatingActionButton,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn FloatingActionButton::next_focus_forward_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn FloatingActionButton::set_next_focus_forward_id(
  self : FloatingActionButton,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn FloatingActionButton::next_cluster_forward_id(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn FloatingActionButton::set_next_cluster_forward_id(
  self : FloatingActionButton,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn FloatingActionButton::is_shown(self : FloatingActionButton) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::fit_system_windows(
  self : FloatingActionButton,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] FloatingActionButton::on_apply_window_insets(
  self : FloatingActionButton,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] FloatingActionButton::set_on_apply_window_insets_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] FloatingActionButton::dispatch_apply_window_insets(
  self : FloatingActionButton,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] FloatingActionButton::set_window_insets_animation_callback(
  self : FloatingActionButton,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] FloatingActionButton::dispatch_window_insets_animation_prepare(
  self : FloatingActionButton,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onStart(WindowInsetsAnimation, Bounds)` when Window Insets animation is started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] FloatingActionButton::dispatch_window_insets_animation_start(
  self : FloatingActionButton,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onProgress(WindowInsets, List)` when Window Insets animation makes progress.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] FloatingActionButton::dispatch_window_insets_animation_progress(
  self : FloatingActionButton,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onEnd(WindowInsetsAnimation)` when Window Insets animation ends.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] FloatingActionButton::dispatch_window_insets_animation_end(
  self : FloatingActionButton,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] FloatingActionButton::set_system_gesture_exclusion_rects(
  self : FloatingActionButton,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn FloatingActionButton::system_gesture_exclusion_rects(
  self : FloatingActionButton,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn FloatingActionButton::set_prefer_keep_clear(
  self : FloatingActionButton,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn FloatingActionButton::is_prefer_keep_clear(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] FloatingActionButton::set_prefer_keep_clear_rects(
  self : FloatingActionButton,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn FloatingActionButton::prefer_keep_clear_rects(
  self : FloatingActionButton,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn FloatingActionButton::set_handwriting_bounds_offsets(
  self : FloatingActionButton,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn FloatingActionButton::handwriting_bounds_offset_left(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn FloatingActionButton::handwriting_bounds_offset_top(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn FloatingActionButton::handwriting_bounds_offset_right(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn FloatingActionButton::handwriting_bounds_offset_bottom(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::set_handwriting_delegator_callback(
  self : FloatingActionButton,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn FloatingActionButton::handwriting_delegator_callback(
  self : FloatingActionButton,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn FloatingActionButton::set_allowed_handwriting_delegate_package(
  self : FloatingActionButton,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn FloatingActionButton::allowed_handwriting_delegate_package_name(
  self : FloatingActionButton,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn FloatingActionButton::set_is_handwriting_delegate(
  self : FloatingActionButton,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn FloatingActionButton::is_handwriting_delegate(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn FloatingActionButton::set_allowed_handwriting_delegator_package(
  self : FloatingActionButton,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn FloatingActionButton::allowed_handwriting_delegator_package_name(
  self : FloatingActionButton,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn FloatingActionButton::set_handwriting_delegate_flags(
  self : FloatingActionButton,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn FloatingActionButton::handwriting_delegate_flags(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn FloatingActionButton::get_location_in_surface(
  self : FloatingActionButton,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn FloatingActionButton::root_window_insets(
  self : FloatingActionButton,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn FloatingActionButton::window_insets_controller(
  self : FloatingActionButton,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn FloatingActionButton::find_on_back_invoked_dispatcher(
  self : FloatingActionButton,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] FloatingActionButton::compute_system_window_insets(
  self : FloatingActionButton,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn FloatingActionButton::set_fits_system_windows(
  self : FloatingActionButton,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn FloatingActionButton::fits_system_windows(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn FloatingActionButton::request_fit_system_windows(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn FloatingActionButton::request_apply_insets(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn FloatingActionButton::visibility(self : FloatingActionButton) -> Int32 {
  self.as_view().visibility()
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn FloatingActionButton::is_enabled(self : FloatingActionButton) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn FloatingActionButton::set_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn FloatingActionButton::set_focusable(
  self : FloatingActionButton,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn FloatingActionButton::set_focusable_int(
  self : FloatingActionButton,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn FloatingActionButton::set_focusable_in_touch_mode(
  self : FloatingActionButton,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn FloatingActionButton::set_autofill_hints(
  self : FloatingActionButton,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn FloatingActionButton::set_sound_effects_enabled(
  self : FloatingActionButton,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn FloatingActionButton::is_sound_effects_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn FloatingActionButton::set_haptic_feedback_enabled(
  self : FloatingActionButton,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn FloatingActionButton::is_haptic_feedback_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn FloatingActionButton::set_layout_direction(
  self : FloatingActionButton,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn FloatingActionButton::layout_direction(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn FloatingActionButton::has_transient_state(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn FloatingActionButton::set_has_transient_state(
  self : FloatingActionButton,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn FloatingActionButton::is_attached_to_window(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn FloatingActionButton::is_laid_out(self : FloatingActionButton) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn FloatingActionButton::set_will_not_draw(
  self : FloatingActionButton,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn FloatingActionButton::will_not_draw(self : FloatingActionButton) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn FloatingActionButton::set_will_not_cache_drawing(
  self : FloatingActionButton,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn FloatingActionButton::will_not_cache_drawing(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn FloatingActionButton::is_clickable(self : FloatingActionButton) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn FloatingActionButton::set_allow_click_when_disabled(
  self : FloatingActionButton,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn FloatingActionButton::is_long_clickable(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn FloatingActionButton::set_long_clickable(
  self : FloatingActionButton,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn FloatingActionButton::is_context_clickable(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn FloatingActionButton::set_context_clickable(
  self : FloatingActionButton,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn FloatingActionButton::set_pressed(
  self : FloatingActionButton,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn FloatingActionButton::dispatch_set_pressed(
  self : FloatingActionButton,
  pressed : Bool,
) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn FloatingActionButton::is_pressed(self : FloatingActionButton) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn FloatingActionButton::is_save_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn FloatingActionButton::set_save_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn FloatingActionButton::filter_touches_when_obscured(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn FloatingActionButton::set_filter_touches_when_obscured(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn FloatingActionButton::is_save_from_parent_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn FloatingActionButton::set_save_from_parent_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn FloatingActionButton::is_focusable(self : FloatingActionButton) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn FloatingActionButton::focusable(self : FloatingActionButton) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn FloatingActionButton::is_focusable_in_touch_mode(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn FloatingActionButton::is_screen_reader_focusable(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn FloatingActionButton::set_screen_reader_focusable(
  self : FloatingActionButton,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn FloatingActionButton::is_accessibility_heading(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn FloatingActionButton::set_accessibility_heading(
  self : FloatingActionButton,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn FloatingActionButton::focus_search(
  self : FloatingActionButton,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn FloatingActionButton::is_keyboard_navigation_cluster(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn FloatingActionButton::set_keyboard_navigation_cluster(
  self : FloatingActionButton,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn FloatingActionButton::is_focused_by_default(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn FloatingActionButton::set_focused_by_default(
  self : FloatingActionButton,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] FloatingActionButton::keyboard_navigation_cluster_search(
  self : FloatingActionButton,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] FloatingActionButton::dispatch_unhandled_move(
  self : FloatingActionButton,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn FloatingActionButton::set_default_focus_highlight_enabled(
  self : FloatingActionButton,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn FloatingActionButton::default_focus_highlight_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn FloatingActionButton::get_focusables(
  self : FloatingActionButton,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] FloatingActionButton::add_focusables(
  self : FloatingActionButton,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] FloatingActionButton::add_focusables_int(
  self : FloatingActionButton,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view().add_focusables_int(views, direction, focusable_mode)
}

///|
/// Adds any keyboard navigation cluster roots that are descendants of this view (possibly including this view if it is a cluster root itself) to views.
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] FloatingActionButton::add_keyboard_navigation_clusters(
  self : FloatingActionButton,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Finds the Views that contain given text.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] FloatingActionButton::find_views_with_text(
  self : FloatingActionButton,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  self.as_view().find_views_with_text(out_views, searched, flags)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn FloatingActionButton::touchables(
  self : FloatingActionButton,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] FloatingActionButton::add_touchables(
  self : FloatingActionButton,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn FloatingActionButton::is_accessibility_focused(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn FloatingActionButton::request_focus(self : FloatingActionButton) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn FloatingActionButton::restore_default_focus(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn FloatingActionButton::request_focus_int(
  self : FloatingActionButton,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::request_focus_int_rect(
  self : FloatingActionButton,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn FloatingActionButton::request_focus_from_touch(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn FloatingActionButton::important_for_accessibility(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn FloatingActionButton::set_accessibility_live_region(
  self : FloatingActionButton,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn FloatingActionButton::accessibility_live_region(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn FloatingActionButton::set_important_for_accessibility(
  self : FloatingActionButton,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn FloatingActionButton::is_important_for_accessibility(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn FloatingActionButton::parent_for_accessibility(
  self : FloatingActionButton,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] FloatingActionButton::add_children_for_accessibility(
  self : FloatingActionButton,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn FloatingActionButton::is_accessibility_data_sensitive(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn FloatingActionButton::set_accessibility_data_sensitive(
  self : FloatingActionButton,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn FloatingActionButton::set_transition_visibility(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FloatingActionButton::dispatch_nested_pre_perform_accessibility_action(
  self : FloatingActionButton,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] FloatingActionButton::perform_accessibility_action(
  self : FloatingActionButton,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn FloatingActionButton::is_temporarily_detached(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn FloatingActionButton::dispatch_start_temporary_detach(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn FloatingActionButton::on_start_temporary_detach(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn FloatingActionButton::dispatch_finish_temporary_detach(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn FloatingActionButton::on_finish_temporary_detach(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn FloatingActionButton::key_dispatcher_state(
  self : FloatingActionButton,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::dispatch_key_event_pre_ime(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::dispatch_key_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::dispatch_key_shortcut_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_touch_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_filter_touch_event_for_security(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_trackball_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_captured_pointer_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_generic_motion_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_hover_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_generic_pointer_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::dispatch_generic_focused_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn FloatingActionButton::dispatch_window_focus_changed(
  self : FloatingActionButton,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn FloatingActionButton::on_window_focus_changed(
  self : FloatingActionButton,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn FloatingActionButton::has_window_focus(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] FloatingActionButton::dispatch_visibility_changed(
  self : FloatingActionButton,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] FloatingActionButton::on_visibility_changed(
  self : FloatingActionButton,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn FloatingActionButton::dispatch_display_hint(
  self : FloatingActionButton,
  hint : Int32,
) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn FloatingActionButton::on_display_hint(
  self : FloatingActionButton,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn FloatingActionButton::dispatch_window_visibility_changed(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn FloatingActionButton::on_window_visibility_changed(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn FloatingActionButton::window_visibility(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_window_visible_display_frame(
  self : FloatingActionButton,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FloatingActionButton::dispatch_configuration_changed(
  self : FloatingActionButton,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] FloatingActionButton::on_configuration_changed(
  self : FloatingActionButton,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn FloatingActionButton::is_in_touch_mode(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn FloatingActionButton::context(
  self : FloatingActionButton,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_pre_ime(
  self : FloatingActionButton,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_down(
  self : FloatingActionButton,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_long_press(
  self : FloatingActionButton,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_up(
  self : FloatingActionButton,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_multiple(
  self : FloatingActionButton,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] FloatingActionButton::on_key_shortcut(
  self : FloatingActionButton,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn FloatingActionButton::on_check_is_text_editor(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] FloatingActionButton::check_input_connection_proxy(
  self : FloatingActionButton,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] FloatingActionButton::create_context_menu(
  self : FloatingActionButton,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn FloatingActionButton::context_menu_info(
  self : FloatingActionButton,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] FloatingActionButton::on_create_context_menu(
  self : FloatingActionButton,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_trackball_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_generic_motion_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_hover_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn FloatingActionButton::is_hovered(self : FloatingActionButton) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn FloatingActionButton::set_hovered(
  self : FloatingActionButton,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn FloatingActionButton::on_hover_changed(
  self : FloatingActionButton,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn FloatingActionButton::cancel_long_press(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] FloatingActionButton::set_touch_delegate(
  self : FloatingActionButton,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn FloatingActionButton::touch_delegate(
  self : FloatingActionButton,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::request_unbuffered_dispatch(
  self : FloatingActionButton,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn FloatingActionButton::request_unbuffered_dispatch_int(
  self : FloatingActionButton,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn FloatingActionButton::bring_to_front(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::on_scroll_changed(
  self : FloatingActionButton,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::on_size_changed(
  self : FloatingActionButton,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Called by draw to draw the child views.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] FloatingActionButton::dispatch_draw(
  self : FloatingActionButton,
  canvas : T,
) -> Unit {
  self.as_view().dispatch_draw(canvas)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn FloatingActionButton::parent(
  self : FloatingActionButton,
) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn FloatingActionButton::set_scroll_x(
  self : FloatingActionButton,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn FloatingActionButton::set_scroll_y(
  self : FloatingActionButton,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn FloatingActionButton::scroll_x(self : FloatingActionButton) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn FloatingActionButton::scroll_y(self : FloatingActionButton) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn FloatingActionButton::width(self : FloatingActionButton) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn FloatingActionButton::height(self : FloatingActionButton) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_drawing_rect(
  self : FloatingActionButton,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn FloatingActionButton::measured_width(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn FloatingActionButton::measured_width_and_state(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn FloatingActionButton::measured_height(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn FloatingActionButton::measured_height_and_state(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn FloatingActionButton::measured_state(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn FloatingActionButton::matrix(
  self : FloatingActionButton,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn FloatingActionButton::camera_distance(
  self : FloatingActionButton,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn FloatingActionButton::set_camera_distance(
  self : FloatingActionButton,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn FloatingActionButton::rotation(self : FloatingActionButton) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn FloatingActionButton::set_rotation(
  self : FloatingActionButton,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn FloatingActionButton::rotation_y(self : FloatingActionButton) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn FloatingActionButton::set_rotation_y(
  self : FloatingActionButton,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn FloatingActionButton::rotation_x(self : FloatingActionButton) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn FloatingActionButton::set_rotation_x(
  self : FloatingActionButton,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn FloatingActionButton::scale_x(self : FloatingActionButton) -> Float {
  self.as_view().scale_x()
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn FloatingActionButton::scale_y(self : FloatingActionButton) -> Float {
  self.as_view().scale_y()
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn FloatingActionButton::pivot_x(self : FloatingActionButton) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn FloatingActionButton::set_pivot_x(
  self : FloatingActionButton,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn FloatingActionButton::pivot_y(self : FloatingActionButton) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn FloatingActionButton::set_pivot_y(
  self : FloatingActionButton,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn FloatingActionButton::is_pivot_set(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn FloatingActionButton::reset_pivot(
  self : FloatingActionButton,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn FloatingActionButton::alpha(self : FloatingActionButton) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn FloatingActionButton::force_has_overlapping_rendering(
  self : FloatingActionButton,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn FloatingActionButton::get_has_overlapping_rendering(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn FloatingActionButton::set_transition_alpha(
  self : FloatingActionButton,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn FloatingActionButton::transition_alpha(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn FloatingActionButton::set_force_dark_allowed(
  self : FloatingActionButton,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn FloatingActionButton::is_force_dark_allowed(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn FloatingActionButton::top(self : FloatingActionButton) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn FloatingActionButton::set_top(
  self : FloatingActionButton,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn FloatingActionButton::bottom(self : FloatingActionButton) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn FloatingActionButton::is_dirty(self : FloatingActionButton) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn FloatingActionButton::set_bottom(
  self : FloatingActionButton,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn FloatingActionButton::left(self : FloatingActionButton) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn FloatingActionButton::set_left(
  self : FloatingActionButton,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn FloatingActionButton::right(self : FloatingActionButton) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn FloatingActionButton::set_right(
  self : FloatingActionButton,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn FloatingActionButton::x(self : FloatingActionButton) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn FloatingActionButton::set_x(
  self : FloatingActionButton,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn FloatingActionButton::y(self : FloatingActionButton) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn FloatingActionButton::set_y(
  self : FloatingActionButton,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn FloatingActionButton::z(self : FloatingActionButton) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn FloatingActionButton::set_z(
  self : FloatingActionButton,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn FloatingActionButton::elevation(self : FloatingActionButton) -> Float {
  self.as_view().elevation()
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn FloatingActionButton::translation_x(
  self : FloatingActionButton,
) -> Float {
  self.as_view().translation_x()
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn FloatingActionButton::translation_y(
  self : FloatingActionButton,
) -> Float {
  self.as_view().translation_y()
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn FloatingActionButton::translation_z(
  self : FloatingActionButton,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] FloatingActionButton::set_animation_matrix(
  self : FloatingActionButton,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn FloatingActionButton::animation_matrix(
  self : FloatingActionButton,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn FloatingActionButton::clip_to_outline(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn FloatingActionButton::set_clip_to_outline(
  self : FloatingActionButton,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] FloatingActionButton::set_outline_provider(
  self : FloatingActionButton,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn FloatingActionButton::outline_provider(
  self : FloatingActionButton,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn FloatingActionButton::invalidate_outline(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn FloatingActionButton::set_outline_spot_shadow_color(
  self : FloatingActionButton,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn FloatingActionButton::outline_spot_shadow_color(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn FloatingActionButton::set_outline_ambient_shadow_color(
  self : FloatingActionButton,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn FloatingActionButton::outline_ambient_shadow_color(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_hit_rect(
  self : FloatingActionButton,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_focused_rect(
  self : FloatingActionButton,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] FloatingActionButton::get_global_visible_rect_point(
  self : FloatingActionButton,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_global_visible_rect(
  self : FloatingActionButton,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_local_visible_rect(
  self : FloatingActionButton,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn FloatingActionButton::offset_top_and_bottom(
  self : FloatingActionButton,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn FloatingActionButton::offset_left_and_right(
  self : FloatingActionButton,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn FloatingActionButton::layout_params(
  self : FloatingActionButton,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] FloatingActionButton::set_layout_params(
  self : FloatingActionButton,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn FloatingActionButton::scroll_to(
  self : FloatingActionButton,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn FloatingActionButton::scroll_by(
  self : FloatingActionButton,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn FloatingActionButton::awaken_scroll_bars(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn FloatingActionButton::awaken_scroll_bars_int(
  self : FloatingActionButton,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn FloatingActionButton::awaken_scroll_bars_int_bool(
  self : FloatingActionButton,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::invalidate_rect(
  self : FloatingActionButton,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::invalidate_int_int_int_int(
  self : FloatingActionButton,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn FloatingActionButton::invalidate(self : FloatingActionButton) -> Unit {
  self.as_view().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn FloatingActionButton::handler(
  self : FloatingActionButton,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::post(
  self : FloatingActionButton,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::post_delayed(
  self : FloatingActionButton,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::post_on_animation(
  self : FloatingActionButton,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::post_on_animation_delayed(
  self : FloatingActionButton,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] FloatingActionButton::remove_callbacks(
  self : FloatingActionButton,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn FloatingActionButton::post_invalidate(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::post_invalidate_int_int_int_int(
  self : FloatingActionButton,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn FloatingActionButton::post_invalidate_delayed(
  self : FloatingActionButton,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn FloatingActionButton::post_invalidate_delayed_int_int_int_int(
  self : FloatingActionButton,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn FloatingActionButton::post_invalidate_on_animation(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::post_invalidate_on_animation_int_int_int_int(
  self : FloatingActionButton,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn FloatingActionButton::compute_scroll(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn FloatingActionButton::is_horizontal_fading_edge_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn FloatingActionButton::set_horizontal_fading_edge_enabled(
  self : FloatingActionButton,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn FloatingActionButton::is_vertical_fading_edge_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn FloatingActionButton::set_vertical_fading_edge_enabled(
  self : FloatingActionButton,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn FloatingActionButton::top_fading_edge_strength(
  self : FloatingActionButton,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn FloatingActionButton::bottom_fading_edge_strength(
  self : FloatingActionButton,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn FloatingActionButton::left_fading_edge_strength(
  self : FloatingActionButton,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn FloatingActionButton::right_fading_edge_strength(
  self : FloatingActionButton,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn FloatingActionButton::is_horizontal_scroll_bar_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn FloatingActionButton::set_horizontal_scroll_bar_enabled(
  self : FloatingActionButton,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn FloatingActionButton::is_vertical_scroll_bar_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn FloatingActionButton::set_vertical_scroll_bar_enabled(
  self : FloatingActionButton,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn FloatingActionButton::set_scrollbar_fading_enabled(
  self : FloatingActionButton,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn FloatingActionButton::is_scrollbar_fading_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn FloatingActionButton::scroll_bar_default_delay_before_fade(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn FloatingActionButton::set_scroll_bar_default_delay_before_fade(
  self : FloatingActionButton,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn FloatingActionButton::scroll_bar_fade_duration(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn FloatingActionButton::set_scroll_bar_fade_duration(
  self : FloatingActionButton,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn FloatingActionButton::scroll_bar_size(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn FloatingActionButton::set_scroll_bar_size(
  self : FloatingActionButton,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn FloatingActionButton::set_scroll_bar_style(
  self : FloatingActionButton,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn FloatingActionButton::scroll_bar_style(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn FloatingActionButton::compute_horizontal_scroll_range(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn FloatingActionButton::compute_horizontal_scroll_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn FloatingActionButton::compute_horizontal_scroll_extent(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn FloatingActionButton::compute_vertical_scroll_range(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn FloatingActionButton::compute_vertical_scroll_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn FloatingActionButton::compute_vertical_scroll_extent(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn FloatingActionButton::can_scroll_horizontally(
  self : FloatingActionButton,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn FloatingActionButton::can_scroll_vertically(
  self : FloatingActionButton,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] FloatingActionButton::on_draw_scroll_bars(
  self : FloatingActionButton,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn FloatingActionButton::on_screen_state_changed(
  self : FloatingActionButton,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn FloatingActionButton::can_resolve_layout_direction(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn FloatingActionButton::is_layout_direction_resolved(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn FloatingActionButton::window_attach_count(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn FloatingActionButton::window_token(
  self : FloatingActionButton,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn FloatingActionButton::window_id(
  self : FloatingActionButton,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn FloatingActionButton::application_window_token(
  self : FloatingActionButton,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn FloatingActionButton::display(
  self : FloatingActionButton,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn FloatingActionButton::cancel_pending_input_events(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn FloatingActionButton::on_cancel_pending_input_events(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] FloatingActionButton::save_hierarchy_state(
  self : FloatingActionButton,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] FloatingActionButton::dispatch_save_instance_state(
  self : FloatingActionButton,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] FloatingActionButton::restore_hierarchy_state(
  self : FloatingActionButton,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] FloatingActionButton::dispatch_restore_instance_state(
  self : FloatingActionButton,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn FloatingActionButton::drawing_time(self : FloatingActionButton) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn FloatingActionButton::set_duplicate_parent_state_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn FloatingActionButton::is_duplicate_parent_state_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] FloatingActionButton::set_layer_type(
  self : FloatingActionButton,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] FloatingActionButton::set_render_effect(
  self : FloatingActionButton,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] FloatingActionButton::set_layer_paint(
  self : FloatingActionButton,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn FloatingActionButton::layer_type(self : FloatingActionButton) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn FloatingActionButton::build_layer(self : FloatingActionButton) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn FloatingActionButton::set_drawing_cache_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn FloatingActionButton::is_drawing_cache_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn FloatingActionButton::drawing_cache(
  self : FloatingActionButton,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn FloatingActionButton::get_drawing_cache(
  self : FloatingActionButton,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn FloatingActionButton::destroy_drawing_cache(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn FloatingActionButton::set_drawing_cache_background_color(
  self : FloatingActionButton,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn FloatingActionButton::drawing_cache_background_color(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn FloatingActionButton::build_drawing_cache(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn FloatingActionButton::build_drawing_cache_bool(
  self : FloatingActionButton,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn FloatingActionButton::is_in_edit_mode(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn FloatingActionButton::is_padding_offset_required(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn FloatingActionButton::left_padding_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn FloatingActionButton::right_padding_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn FloatingActionButton::top_padding_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn FloatingActionButton::bottom_padding_offset(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn FloatingActionButton::is_hardware_accelerated(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::set_clip_bounds(
  self : FloatingActionButton,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn FloatingActionButton::clip_bounds(
  self : FloatingActionButton,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] FloatingActionButton::get_clip_bounds(
  self : FloatingActionButton,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] FloatingActionButton::draw(
  self : FloatingActionButton,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn FloatingActionButton::overlay(
  self : FloatingActionButton,
) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn FloatingActionButton::solid_color(self : FloatingActionButton) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn FloatingActionButton::is_layout_requested(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::layout(
  self : FloatingActionButton,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().layout(l, t, r, b)
}

///|
/// Called from layout when this view should assign a size and position to each of its children.
/// Docs: <https://developer.android.com/reference/android/view/View#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn FloatingActionButton::on_layout(
  self : FloatingActionButton,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().on_layout(changed, left, top, right, bottom)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::set_left_top_right_bottom(
  self : FloatingActionButton,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn FloatingActionButton::on_finish_inflate(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn FloatingActionButton::resources(
  self : FloatingActionButton,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] FloatingActionButton::schedule_drawable(
  self : FloatingActionButton,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] FloatingActionButton::unschedule_drawable_runnable(
  self : FloatingActionButton,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::unschedule_drawable(
  self : FloatingActionButton,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn FloatingActionButton::dispatch_drawable_hotspot_changed(
  self : FloatingActionButton,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn FloatingActionButton::refresh_drawable_state(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn FloatingActionButton::drawable_state(
  self : FloatingActionButton,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_background(
  self : FloatingActionButton,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn FloatingActionButton::background(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] FloatingActionButton::set_background_tint_blend_mode(
  self : FloatingActionButton,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn FloatingActionButton::background_tint_blend_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn FloatingActionButton::foreground(
  self : FloatingActionButton,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] FloatingActionButton::set_foreground(
  self : FloatingActionButton,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn FloatingActionButton::foreground_gravity(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn FloatingActionButton::set_foreground_gravity(
  self : FloatingActionButton,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] FloatingActionButton::set_foreground_tint_list(
  self : FloatingActionButton,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn FloatingActionButton::foreground_tint_list(
  self : FloatingActionButton,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] FloatingActionButton::set_foreground_tint_mode(
  self : FloatingActionButton,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] FloatingActionButton::set_foreground_tint_blend_mode(
  self : FloatingActionButton,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn FloatingActionButton::foreground_tint_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn FloatingActionButton::foreground_tint_blend_mode(
  self : FloatingActionButton,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] FloatingActionButton::on_draw_foreground(
  self : FloatingActionButton,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::set_padding(
  self : FloatingActionButton,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn FloatingActionButton::set_padding_relative(
  self : FloatingActionButton,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn FloatingActionButton::source_layout_res_id(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn FloatingActionButton::padding_top(self : FloatingActionButton) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn FloatingActionButton::padding_bottom(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn FloatingActionButton::padding_left(self : FloatingActionButton) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn FloatingActionButton::padding_start(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn FloatingActionButton::padding_right(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn FloatingActionButton::padding_end(self : FloatingActionButton) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn FloatingActionButton::is_padding_relative(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn FloatingActionButton::dispatch_set_selected(
  self : FloatingActionButton,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn FloatingActionButton::is_selected(self : FloatingActionButton) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn FloatingActionButton::set_activated(
  self : FloatingActionButton,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn FloatingActionButton::dispatch_set_activated(
  self : FloatingActionButton,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn FloatingActionButton::is_activated(self : FloatingActionButton) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn FloatingActionButton::view_tree_observer(
  self : FloatingActionButton,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn FloatingActionButton::root_view(
  self : FloatingActionButton,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] FloatingActionButton::transform_matrix_to_global(
  self : FloatingActionButton,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] FloatingActionButton::transform_matrix_to_local(
  self : FloatingActionButton,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn FloatingActionButton::get_location_on_screen(
  self : FloatingActionButton,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn FloatingActionButton::get_location_in_window(
  self : FloatingActionButton,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn FloatingActionButton::find_view_by_id(
  self : FloatingActionButton,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn FloatingActionButton::require_view_by_id(
  self : FloatingActionButton,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] FloatingActionButton::find_view_with_tag(
  self : FloatingActionButton,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn FloatingActionButton::set_id(
  self : FloatingActionButton,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn FloatingActionButton::id(self : FloatingActionButton) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn FloatingActionButton::unique_drawing_id(
  self : FloatingActionButton,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn FloatingActionButton::tag(
  self : FloatingActionButton,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FloatingActionButton::set_tag(
  self : FloatingActionButton,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn FloatingActionButton::get_tag(
  self : FloatingActionButton,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FloatingActionButton::set_tag_int_object(
  self : FloatingActionButton,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn FloatingActionButton::is_in_layout(self : FloatingActionButton) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn FloatingActionButton::request_layout(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn FloatingActionButton::force_layout(self : FloatingActionButton) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn FloatingActionButton::measure(
  self : FloatingActionButton,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn FloatingActionButton::set_measured_dimension(
  self : FloatingActionButton,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn FloatingActionButton::suggested_minimum_height(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn FloatingActionButton::suggested_minimum_width(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn FloatingActionButton::minimum_height(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn FloatingActionButton::set_minimum_height(
  self : FloatingActionButton,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn FloatingActionButton::minimum_width(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn FloatingActionButton::set_minimum_width(
  self : FloatingActionButton,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn FloatingActionButton::clear_animation(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn FloatingActionButton::on_animation_start(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn FloatingActionButton::on_animation_end(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// This is used by the ViewRoot to perform an optimization when the view hierarchy contains one or several SurfaceView.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] FloatingActionButton::gather_transparent_region(
  self : FloatingActionButton,
  region : T?,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().gather_transparent_region(region)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn FloatingActionButton::play_sound_effect(
  self : FloatingActionButton,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn FloatingActionButton::perform_haptic_feedback(
  self : FloatingActionButton,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn FloatingActionButton::perform_haptic_feedback_int(
  self : FloatingActionButton,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn FloatingActionButton::set_system_ui_visibility(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn FloatingActionButton::system_ui_visibility(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn FloatingActionButton::window_system_ui_visibility(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn FloatingActionButton::on_window_system_ui_visibility_changed(
  self : FloatingActionButton,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn FloatingActionButton::dispatch_window_system_ui_visiblity_changed(
  self : FloatingActionButton,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] FloatingActionButton::set_on_system_ui_visibility_change_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn FloatingActionButton::dispatch_system_ui_visibility_changed(
  self : FloatingActionButton,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_system_ui_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] FloatingActionButton::start_drag(
  self : FloatingActionButton,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] FloatingActionButton::start_drag_and_drop(
  self : FloatingActionButton,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn FloatingActionButton::cancel_drag_and_drop(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] FloatingActionButton::update_drag_shadow(
  self : FloatingActionButton,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] FloatingActionButton::on_drag_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] FloatingActionButton::dispatch_drag_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn FloatingActionButton::over_scroll_by(
  self : FloatingActionButton,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn FloatingActionButton::on_over_scrolled(
  self : FloatingActionButton,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn FloatingActionButton::over_scroll_mode(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn FloatingActionButton::set_over_scroll_mode(
  self : FloatingActionButton,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn FloatingActionButton::set_nested_scrolling_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn FloatingActionButton::is_nested_scrolling_enabled(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn FloatingActionButton::start_nested_scroll(
  self : FloatingActionButton,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn FloatingActionButton::stop_nested_scroll(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn FloatingActionButton::has_nested_scrolling_parent(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn FloatingActionButton::dispatch_nested_scroll(
  self : FloatingActionButton,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn FloatingActionButton::dispatch_nested_pre_scroll(
  self : FloatingActionButton,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn FloatingActionButton::dispatch_nested_fling(
  self : FloatingActionButton,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn FloatingActionButton::dispatch_nested_pre_fling(
  self : FloatingActionButton,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn FloatingActionButton::set_text_direction(
  self : FloatingActionButton,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn FloatingActionButton::text_direction(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn FloatingActionButton::can_resolve_text_direction(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn FloatingActionButton::is_text_direction_resolved(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn FloatingActionButton::set_text_alignment(
  self : FloatingActionButton,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn FloatingActionButton::text_alignment(
  self : FloatingActionButton,
) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn FloatingActionButton::can_resolve_text_alignment(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn FloatingActionButton::is_text_alignment_resolved(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] FloatingActionButton::set_pointer_icon(
  self : FloatingActionButton,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn FloatingActionButton::pointer_icon(
  self : FloatingActionButton,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn FloatingActionButton::has_pointer_capture(
  self : FloatingActionButton,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn FloatingActionButton::request_pointer_capture(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn FloatingActionButton::release_pointer_capture(
  self : FloatingActionButton,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn FloatingActionButton::on_pointer_capture_change(
  self : FloatingActionButton,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn FloatingActionButton::dispatch_pointer_capture_changed(
  self : FloatingActionButton,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] FloatingActionButton::on_captured_pointer_event(
  self : FloatingActionButton,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] FloatingActionButton::set_on_captured_pointer_listener(
  self : FloatingActionButton,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn FloatingActionButton::animate(
  self : FloatingActionButton,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn FloatingActionButton::set_transition_name(
  self : FloatingActionButton,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn FloatingActionButton::transition_name(
  self : FloatingActionButton,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn FloatingActionButton::scroll_capture_hint(
  self : FloatingActionButton,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn FloatingActionButton::set_scroll_capture_hint(
  self : FloatingActionButton,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] FloatingActionButton::set_scroll_capture_callback(
  self : FloatingActionButton,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Dispatch a scroll capture search request down the view hierarchy.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] FloatingActionButton::dispatch_scroll_capture_search(
  self : FloatingActionButton,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] FloatingActionButton::on_scroll_capture_search(
  self : FloatingActionButton,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FloatingActionButton::set_tooltip_text(
  self : FloatingActionButton,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn FloatingActionButton::tooltip_text(
  self : FloatingActionButton,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] FloatingActionButton::add_on_unhandled_key_event_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] FloatingActionButton::remove_on_unhandled_key_event_listener(
  self : FloatingActionButton,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn FloatingActionButton::set_is_credential(
  self : FloatingActionButton,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn FloatingActionButton::is_credential(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn FloatingActionButton::set_auto_handwriting_enabled(
  self : FloatingActionButton,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn FloatingActionButton::is_auto_handwriting_enabled(
  self : FloatingActionButton,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] FloatingActionButton::on_create_view_translation_request(
  self : FloatingActionButton,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] FloatingActionButton::on_create_virtual_view_translation_requests(
  self : FloatingActionButton,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] FloatingActionButton::set_view_translation_callback(
  self : FloatingActionButton,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn FloatingActionButton::clear_view_translation_callback(
  self : FloatingActionButton,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn FloatingActionButton::view_translation_response(
  self : FloatingActionButton,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] FloatingActionButton::on_view_translation_response(
  self : FloatingActionButton,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] FloatingActionButton::on_virtual_view_translation_responses(
  self : FloatingActionButton,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Dispatch to collect the `ViewTranslationRequest`s for translation purpose by traversing the hierarchy when the app requests ui translation.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] FloatingActionButton::dispatch_create_view_translation_request(
  self : FloatingActionButton,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] FloatingActionButton::generate_display_hash(
  self : FloatingActionButton,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn FloatingActionButton::root_surface_control(
  self : FloatingActionButton,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn FloatingActionButton::set_frame_content_velocity(
  self : FloatingActionButton,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn FloatingActionButton::frame_content_velocity(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn FloatingActionButton::set_requested_frame_rate(
  self : FloatingActionButton,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn FloatingActionButton::requested_frame_rate(
  self : FloatingActionButton,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
