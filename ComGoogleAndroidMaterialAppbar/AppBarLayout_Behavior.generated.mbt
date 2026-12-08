///|
/// The default `Behavior` for `AppBarLayout`.
/// signature: Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior<Lcom/google/android/material/appbar/AppBarLayout;>;
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior>
/// java: com.google.android.material.appbar.AppBarLayout$Behavior
pub struct AppBarLayout_Behavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior with fn from_jobject(
  obj,
) {
  AppBarLayout_Behavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_Behavior with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$Behavior")
}

///|
pub impl Eq for AppBarLayout_Behavior with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_Behavior with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_Behavior with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_Behavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_Behavior with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_Behavior with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_Behavior with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_Behavior with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppBarLayout_Behavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_Behavior with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_Behavior {
  fn as_app_bar_layout_behavior(Self) -> AppBarLayout_Behavior
}

///|
pub impl IsAppBarLayout_Behavior for AppBarLayout_Behavior with fn as_app_bar_layout_behavior(
  self,
) {
  self
}

///|
pub extend AppBarLayout_Behavior with IsAppBarLayout_Behavior::{
  as_app_bar_layout_behavior,
}

///|
pub impl @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior for AppBarLayout_Behavior with fn as_coordinator_layout_behavior(
  self,
) {
  @AndroidxCoordinatorlayoutWidget.CoordinatorLayout_Behavior::from_jobject(
    self.0,
  )
}

///|
pub extend AppBarLayout_Behavior with @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout_Behavior::{
  as_coordinator_layout_behavior,
}

///|
pub impl IsAppBarLayout_BaseBehavior for AppBarLayout_Behavior with fn as_app_bar_layout_base_behavior(
  self,
) {
  AppBarLayout_BaseBehavior::from_jobject(self.0)
}

///|
pub extend AppBarLayout_Behavior with IsAppBarLayout_BaseBehavior::{
  as_app_bar_layout_base_behavior,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_Behavior with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_Behavior with @JavaLang.IsObject::{as_object}

///|
let m_app_bar_layout_behavior__layout_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$Behavior", b"layoutChild", b"(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V",
  false,
)

///|
/// signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;I)V
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior#layoutChild(androidx.coordinatorlayout.widget.CoordinatorLayout,%20android.view.View,%20int)>
pub fn[
  T0 : @AndroidxCoordinatorlayoutWidget.IsCoordinatorLayout,
  T1 : @AndroidView.IsView,
] AppBarLayout_Behavior::layout_child(
  self : AppBarLayout_Behavior,
  parent : T0,
  child : T1,
  layout_direction : Int32,
) -> Unit {
  let args = m_app_bar_layout_behavior__layout_child.borrow_args(3)
  let held0 = parent.as_coordinator_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, layout_direction)
  m_app_bar_layout_behavior__layout_child.invoke_void(self.0, args)
  m_app_bar_layout_behavior__layout_child.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_app_bar_layout_behavior__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$Behavior", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior#Behavior()>
pub fn AppBarLayout_Behavior::new() -> AppBarLayout_Behavior {
  let made = m_app_bar_layout_behavior__new.invoke_new_0()
  match made {
    Some(obj) => AppBarLayout_Behavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_Behavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_behavior__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$Behavior", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.Behavior#Behavior(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppBarLayout_Behavior::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> AppBarLayout_Behavior {
  let args = m_app_bar_layout_behavior__new_context_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_app_bar_layout_behavior__new_context_attribute_set.invoke_new(
    args,
  )
  m_app_bar_layout_behavior__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AppBarLayout_Behavior::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_Behavior::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_Behavior::cast(
  obj : T,
) -> AppBarLayout_Behavior? {
  @JniRuntime.cast(obj.as_jobject())
}
