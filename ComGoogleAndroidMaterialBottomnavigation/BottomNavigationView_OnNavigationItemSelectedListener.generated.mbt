///|
/// Listener for handling selection events on bottom navigation items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationView.OnNavigationItemSelectedListener>
/// java: com.google.android.material.bottomnavigation.BottomNavigationView$OnNavigationItemSelectedListener
pub struct BottomNavigationView_OnNavigationItemSelectedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemSelectedListener with fn from_jobject(
  obj,
) {
  BottomNavigationView_OnNavigationItemSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationView_OnNavigationItemSelectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener",
  )
}

///|
pub impl Eq for BottomNavigationView_OnNavigationItemSelectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for BottomNavigationView_OnNavigationItemSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BottomNavigationView_OnNavigationItemSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for BottomNavigationView_OnNavigationItemSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "BottomNavigationView_OnNavigationItemSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsBottomNavigationView_OnNavigationItemSelectedListener {
  fn as_bottom_navigation_view_on_navigation_item_selected_listener(Self) -> BottomNavigationView_OnNavigationItemSelectedListener
}

///|
pub impl IsBottomNavigationView_OnNavigationItemSelectedListener for BottomNavigationView_OnNavigationItemSelectedListener with fn as_bottom_navigation_view_on_navigation_item_selected_listener(
  self,
) {
  self
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with IsBottomNavigationView_OnNavigationItemSelectedListener::{
  as_bottom_navigation_view_on_navigation_item_selected_listener,
}

///|
pub impl @ComGoogleAndroidMaterialNavigation.IsNavigationBarView_OnItemSelectedListener for BottomNavigationView_OnNavigationItemSelectedListener with fn as_navigation_bar_view_on_item_selected_listener(
  self,
) {
  @ComGoogleAndroidMaterialNavigation.NavigationBarView_OnItemSelectedListener::from_jobject(
    self.0,
  )
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with @ComGoogleAndroidMaterialNavigation.IsNavigationBarView_OnItemSelectedListener::{
  as_navigation_bar_view_on_item_selected_listener,
}

///|
pub impl @JavaLang.IsObject for BottomNavigationView_OnNavigationItemSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BottomNavigationView_OnNavigationItemSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
pub fn[T : @JniRuntime.JavaObject] BottomNavigationView_OnNavigationItemSelectedListener::cast(
  obj : T,
) -> BottomNavigationView_OnNavigationItemSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when an item in the navigation menu is selected.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.OnItemSelectedListener#onNavigationItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] BottomNavigationView_OnNavigationItemSelectedListener::on_navigation_item_selected(
  self : BottomNavigationView_OnNavigationItemSelectedListener,
  item : T,
) -> Bool {
  self
  .as_navigation_bar_view_on_item_selected_listener()
  .on_navigation_item_selected(item)
}

///|
/// Proxy implementing `com.google.android.material.bottomnavigation.BottomNavigationView$OnNavigationItemSelectedListener.onNavigationItemSelected`.
pub fn BottomNavigationView_OnNavigationItemSelectedListener::implement(
  on_navigation_item_selected : (@AndroidView.MenuItem) -> Bool raise?,
) -> BottomNavigationView_OnNavigationItemSelectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/bottomnavigation/BottomNavigationView$OnNavigationItemSelectedListener",
    ],
    (__sig, __args) => {
      if __sig == "onNavigationItemSelected(Landroid/view/MenuItem;)Z" &&
        __args.length() >= 1 {
        let __a0 : @AndroidView.MenuItem = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_navigation_item_selected(__a0)))
      } else {
        None
      }
    },
  )
  BottomNavigationView_OnNavigationItemSelectedListener::from_jobject(__proxy)
}
