///|
/// Behavior designed for use with `FloatingActionButton` instances.
/// signature: Lcom/google/android/material/floatingactionbutton/FloatingActionButton$BaseBehavior<Lcom/google/android/material/floatingactionbutton/FloatingActionButton;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.Behavior>
/// java: com.google.android.material.floatingactionbutton.FloatingActionButton$Behavior
pub struct FloatingActionButton_Behavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Behavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Behavior with fn from_jobject(
  obj,
) {
  FloatingActionButton_Behavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Behavior with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/FloatingActionButton$Behavior",
  )
}

///|
pub impl Eq for FloatingActionButton_Behavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatingActionButton_Behavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatingActionButton_Behavior with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatingActionButton_Behavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatingActionButton_Behavior with Eq::{equal, not_equal}

///|
pub extend FloatingActionButton_Behavior with Hash::{hash_combine, hash}

///|
pub extend FloatingActionButton_Behavior with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatingActionButton_Behavior with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatingActionButton_Behavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatingActionButton_Behavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatingActionButton_Behavior {
  fn as_floating_action_button_behavior(Self) -> FloatingActionButton_Behavior
}

///|
pub impl IsFloatingActionButton_Behavior for FloatingActionButton_Behavior with fn as_floating_action_button_behavior(
  self,
) {
  self
}

///|
pub extend FloatingActionButton_Behavior with IsFloatingActionButton_Behavior::{
  as_floating_action_button_behavior,
}

///|
pub impl @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for FloatingActionButton_Behavior with fn as_coordinator_layout_behavior(
  self,
) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend FloatingActionButton_Behavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl IsFloatingActionButton_BaseBehavior for FloatingActionButton_Behavior with fn as_floating_action_button_base_behavior(
  self,
) {
  FloatingActionButton_BaseBehavior::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_Behavior with IsFloatingActionButton_BaseBehavior::{
  as_floating_action_button_base_behavior,
}

///|
pub impl @JavaLang.IsObject for FloatingActionButton_Behavior with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_Behavior with @JavaLang.IsObject::{as_object}

///|
let m_floating_action_button_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$Behavior",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.Behavior#Behavior()>
pub fn FloatingActionButton_Behavior::new() -> FloatingActionButton_Behavior {
  let made = m_floating_action_button_behavior__new.invoke_new_0()
  match made {
    Some(obj) => FloatingActionButton_Behavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton_Behavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_floating_action_button_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/floatingactionbutton/FloatingActionButton$Behavior",
  b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.Behavior#Behavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] FloatingActionButton_Behavior::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> FloatingActionButton_Behavior {
  let args = m_floating_action_button_behavior__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_floating_action_button_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_floating_action_button_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FloatingActionButton_Behavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FloatingActionButton_Behavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatingActionButton_Behavior::cast(
  obj : T,
) -> FloatingActionButton_Behavior? {
  @JniRuntime.cast(obj.as_jobject())
}
