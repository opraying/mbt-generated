///|
/// Interface to let you add and remove child views to an Activity.
/// Docs: <https://developer.android.com/reference/android/view/ViewManager>
/// java: android.view.ViewManager
pub struct ViewManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewManager with fn from_jobject(obj) {
  ViewManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewManager with fn static_class_name() {
  Some(b"android/view/ViewManager")
}

///|
pub impl Eq for ViewManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewManager with Eq::{equal, not_equal}

///|
pub extend ViewManager with Hash::{hash_combine, hash}

///|
pub extend ViewManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewManager with fn to_repr(self) {
  @debug.Repr::opaque_("ViewManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewManager {
  fn as_view_manager(Self) -> ViewManager
}

///|
pub impl IsViewManager for ViewManager with fn as_view_manager(self) {
  self
}

///|
pub extend ViewManager with IsViewManager::{as_view_manager}

///|
pub impl @JavaLang.IsObject for ViewManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewManager with @JavaLang.IsObject::{as_object}

///|
let m_view_manager__add_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewManager", b"addView", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Assign the passed LayoutParams to the passed View and add the view to the window.
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewManager::add_view(
  self : ViewManager,
  view : T0,
  params : T1,
) -> Unit {
  m_view_manager__add_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
let m_view_manager__remove_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewManager", b"removeView", b"(Landroid/view/View;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#removeView(android.view.View)>
pub fn[T : IsView] ViewManager::remove_view(
  self : ViewManager,
  view : T,
) -> Unit {
  m_view_manager__remove_view.invoke_void_obj(
    self.0,
    view.as_view().as_jobject(),
  )
}

///|
let m_view_manager__update_view_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewManager", b"updateViewLayout", b"(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewManager#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : IsView, T1 : IsViewGroup_LayoutParams] ViewManager::update_view_layout(
  self : ViewManager,
  view : T0,
  params : T1,
) -> Unit {
  m_view_manager__update_view_layout.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    params.as_view_group_layout_params().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewManager::cast(obj : T) -> ViewManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewManager`.
pub fn ViewManager::implement(
  add_view? : (View?, ViewGroup_LayoutParams?) -> Unit raise?,
  update_view_layout? : (View?, ViewGroup_LayoutParams?) -> Unit raise?,
  remove_view? : (View?) -> Unit raise?,
) -> ViewManager raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/view/ViewManager"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V" &&
      __args.length() >= 2 {
      match add_view {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          let __a1 : ViewGroup_LayoutParams? = match __args[1] {
            None => None
            Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig ==
      "updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V" &&
      __args.length() >= 2 {
      match update_view_layout {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          let __a1 : ViewGroup_LayoutParams? = match __args[1] {
            None => None
            Some(obj) => Some(ViewGroup_LayoutParams::from_jobject(obj))
          }
          __cb(__a0, __a1)
          None
        }
      }
    } else if __sig == "removeView(Landroid/view/View;)V" &&
      __args.length() >= 1 {
      match remove_view {
        None => None
        Some(__cb) => {
          let __a0 : View? = match __args[0] {
            None => None
            Some(obj) => Some(View::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  ViewManager::from_jobject(__proxy)
}
