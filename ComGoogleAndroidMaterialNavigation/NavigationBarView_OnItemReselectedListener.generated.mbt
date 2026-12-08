///|
/// Listener for handling reselection events on navigation items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemReselectedListener>
/// java: com.google.android.material.navigation.NavigationBarView$OnItemReselectedListener
pub struct NavigationBarView_OnItemReselectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemReselectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemReselectedListener with fn from_jobject(
  obj,
) {
  NavigationBarView_OnItemReselectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_OnItemReselectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener",
  )
}

///|
pub impl Eq for NavigationBarView_OnItemReselectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarView_OnItemReselectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarView_OnItemReselectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarView_OnItemReselectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarView_OnItemReselectedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend NavigationBarView_OnItemReselectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NavigationBarView_OnItemReselectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NavigationBarView_OnItemReselectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NavigationBarView_OnItemReselectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarView_OnItemReselectedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNavigationBarView_OnItemReselectedListener {
  fn as_navigation_bar_view_on_item_reselected_listener(Self) -> NavigationBarView_OnItemReselectedListener
}

///|
pub impl IsNavigationBarView_OnItemReselectedListener for NavigationBarView_OnItemReselectedListener with fn as_navigation_bar_view_on_item_reselected_listener(
  self,
) {
  self
}

///|
pub extend NavigationBarView_OnItemReselectedListener with IsNavigationBarView_OnItemReselectedListener::{
  as_navigation_bar_view_on_item_reselected_listener,
}

///|
pub impl @JavaLang.IsObject for NavigationBarView_OnItemReselectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarView_OnItemReselectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_navigation_bar_view_on_item_reselected_listener__on_navigation_item_reselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener",
  b"onNavigationItemReselected", b"(Landroid/view/MenuItem;)V", false,
)

///|
/// Called when the currently selected item in the navigation menu is selected again.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemReselectedListener#onNavigationItemReselected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] NavigationBarView_OnItemReselectedListener::on_navigation_item_reselected(
  self : NavigationBarView_OnItemReselectedListener,
  item : T,
) -> Unit {
  m_navigation_bar_view_on_item_reselected_listener__on_navigation_item_reselected.invoke_void_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarView_OnItemReselectedListener::cast(
  obj : T,
) -> NavigationBarView_OnItemReselectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarView$OnItemReselectedListener.onNavigationItemReselected`.
pub fn NavigationBarView_OnItemReselectedListener::implement(
  on_navigation_item_reselected : (@AndroidView.MenuItem) -> Unit raise?,
) -> NavigationBarView_OnItemReselectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/navigation/NavigationBarView$OnItemReselectedListener",
    ],
    (__sig, __args) => {
      if __sig == "onNavigationItemReselected(Landroid/view/MenuItem;)V" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.MenuItem = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
        }
        on_navigation_item_reselected(__a0)
        None
      } else {
        None
      }
    },
  )
  NavigationBarView_OnItemReselectedListener::from_jobject(__proxy)
}
