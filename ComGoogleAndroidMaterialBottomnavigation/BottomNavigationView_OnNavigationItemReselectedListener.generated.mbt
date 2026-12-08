///|
/// Listener for handling reselection events on bottom navigation items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationView.OnNavigationItemReselectedListener>
/// java: com.google.android.material.bottomnavigation.BottomNavigationView$OnNavigationItemReselectedListener
pub struct BottomNavigationView_OnNavigationItemReselectedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemReselectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemReselectedListener with fn from_jobject(
  obj,
) {
  BottomNavigationView_OnNavigationItemReselectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemReselectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener",
  )
}

///|
pub impl Eq for BottomNavigationView_OnNavigationItemReselectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BottomNavigationView_OnNavigationItemReselectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BottomNavigationView_OnNavigationItemReselectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BottomNavigationView_OnNavigationItemReselectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BottomNavigationView_OnNavigationItemReselectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBottomNavigationView_OnNavigationItemReselectedListener {
  fn as_bottom_navigation_view_on_navigation_item_reselected_listener(Self) -> BottomNavigationView_OnNavigationItemReselectedListener
}

///|
pub impl IsBottomNavigationView_OnNavigationItemReselectedListener for BottomNavigationView_OnNavigationItemReselectedListener with fn as_bottom_navigation_view_on_navigation_item_reselected_listener(
  self,
) {
  self
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with IsBottomNavigationView_OnNavigationItemReselectedListener::{
  as_bottom_navigation_view_on_navigation_item_reselected_listener,
}

///|
pub impl @ComGoogleAndroidMaterialNavigation.IsNavigationBarView_OnItemReselectedListener for BottomNavigationView_OnNavigationItemReselectedListener with fn as_navigation_bar_view_on_item_reselected_listener(
  self,
) {
  @ComGoogleAndroidMaterialNavigation.NavigationBarView_OnItemReselectedListener::from_jobject(
    self.0,
  )
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with @ComGoogleAndroidMaterialNavigation.IsNavigationBarView_OnItemReselectedListener::{
  as_navigation_bar_view_on_item_reselected_listener,
}

///|
pub impl @JavaLang.IsObject for BottomNavigationView_OnNavigationItemReselectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BottomNavigationView_OnNavigationItemReselectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] BottomNavigationView_OnNavigationItemReselectedListener::cast(
  obj : T,
) -> BottomNavigationView_OnNavigationItemReselectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when the currently selected item in the navigation menu is selected again.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemReselectedListener#onNavigationItemReselected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] BottomNavigationView_OnNavigationItemReselectedListener::on_navigation_item_reselected(
  self : BottomNavigationView_OnNavigationItemReselectedListener,
  item : T,
) -> Unit {
  self
  .as_navigation_bar_view_on_item_reselected_listener()
  .on_navigation_item_reselected(item)
}

///|
/// Proxy implementing `com.google.android.material.bottomnavigation.BottomNavigationView$OnNavigationItemReselectedListener.onNavigationItemReselected`.
pub fn BottomNavigationView_OnNavigationItemReselectedListener::implement(
  on_navigation_item_reselected : (@AndroidView.MenuItem) -> Unit raise?,
) -> BottomNavigationView_OnNavigationItemReselectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemReselectedListener",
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
  BottomNavigationView_OnNavigationItemReselectedListener::from_jobject(__proxy)
}
