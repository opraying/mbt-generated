///|
/// Class for utilities related to `DrawerLayout`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/DrawerLayoutUtils>
/// java: com.google.android.material.navigation.DrawerLayoutUtils
pub struct DrawerLayoutUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrawerLayoutUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayoutUtils with fn from_jobject(obj) {
  DrawerLayoutUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrawerLayoutUtils with fn static_class_name() {
  Some(b"com/google/android/material/navigation/DrawerLayoutUtils")
}

///|
pub impl Eq for DrawerLayoutUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrawerLayoutUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrawerLayoutUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrawerLayoutUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrawerLayoutUtils with Eq::{equal, not_equal}

///|
pub extend DrawerLayoutUtils with Hash::{hash_combine, hash}

///|
pub extend DrawerLayoutUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for DrawerLayoutUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrawerLayoutUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrawerLayoutUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrawerLayoutUtils {
  fn as_drawer_layout_utils(Self) -> DrawerLayoutUtils
}

///|
pub impl IsDrawerLayoutUtils for DrawerLayoutUtils with fn as_drawer_layout_utils(
  self,
) {
  self
}

///|
pub extend DrawerLayoutUtils with IsDrawerLayoutUtils::{as_drawer_layout_utils}

///|
pub impl @JavaLang.IsObject for DrawerLayoutUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrawerLayoutUtils with @JavaLang.IsObject::{as_object}

///|
let m_drawer_layout_utils__get_scrim_close_animator_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/DrawerLayoutUtils", b"getScrimCloseAnimatorListener",
  b"(Landroidx/drawerlayout/widget/DrawerLayout;Landroid/view/View;)Landroid/animation/Animator$AnimatorListener;",
  true,
)

///|
/// Returns an `AnimatorListener` that resets the `DrawerLayout` scrim color and closes the drawer immediately, on animation end.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/DrawerLayoutUtils#getScrimCloseAnimatorListener(androidx.drawerlayout.widget.DrawerLayout,%20android.view.View)>
pub fn[
  T0 : @AndroidxDrawerlayoutWidget.IsDrawerLayout,
  T1 : @AndroidView.IsView,
] DrawerLayoutUtils::get_scrim_close_animator_listener(
  drawer_layout : T0,
  drawer_view : T1,
) -> @AndroidAnimation.Animator_AnimatorListener {
  let args = m_drawer_layout_utils__get_scrim_close_animator_listener.borrow_args(
    2,
  )
  let held0 = drawer_layout.as_drawer_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = drawer_view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_drawer_layout_utils__get_scrim_close_animator_listener.invoke_static_obj(
    args,
  )
  m_drawer_layout_utils__get_scrim_close_animator_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidAnimation.Animator_AnimatorListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidAnimation.Animator_AnimatorListener::from_jobject(obj)
  }
}

///|
let m_drawer_layout_utils__get_scrim_close_animator_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/DrawerLayoutUtils", b"getScrimCloseAnimatorUpdateListener",
  b"(Landroidx/drawerlayout/widget/DrawerLayout;)Landroid/animation/ValueAnimator$AnimatorUpdateListener;",
  true,
)

///|
/// Returns an `AnimatorUpdateListener` that fades out the `DrawerLayout` scrim color.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/DrawerLayoutUtils#getScrimCloseAnimatorUpdateListener(androidx.drawerlayout.widget.DrawerLayout)>
pub fn[T : @AndroidxDrawerlayoutWidget.IsDrawerLayout] DrawerLayoutUtils::get_scrim_close_animator_update_listener(
  drawer_layout : T,
) -> @AndroidAnimation.ValueAnimator_AnimatorUpdateListener {
  let value = m_drawer_layout_utils__get_scrim_close_animator_update_listener.invoke_static_obj_obj(
    drawer_layout.as_drawer_layout().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidAnimation.ValueAnimator_AnimatorUpdateListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidAnimation.ValueAnimator_AnimatorUpdateListener::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DrawerLayoutUtils::cast(
  obj : T,
) -> DrawerLayoutUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
