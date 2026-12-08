///|
/// Listener for handling events on navigation items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.OnNavigationItemSelectedListener>
/// java: com.google.android.material.navigation.NavigationView$OnNavigationItemSelectedListener
pub struct NavigationView_OnNavigationItemSelectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationView_OnNavigationItemSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationView_OnNavigationItemSelectedListener with fn from_jobject(
  obj,
) {
  NavigationView_OnNavigationItemSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationView_OnNavigationItemSelectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener",
  )
}

///|
pub impl Eq for NavigationView_OnNavigationItemSelectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationView_OnNavigationItemSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationView_OnNavigationItemSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NavigationView_OnNavigationItemSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NavigationView_OnNavigationItemSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNavigationView_OnNavigationItemSelectedListener {
  fn as_navigation_view_on_navigation_item_selected_listener(Self) -> NavigationView_OnNavigationItemSelectedListener
}

///|
pub impl IsNavigationView_OnNavigationItemSelectedListener for NavigationView_OnNavigationItemSelectedListener with fn as_navigation_view_on_navigation_item_selected_listener(
  self,
) {
  self
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with IsNavigationView_OnNavigationItemSelectedListener::{
  as_navigation_view_on_navigation_item_selected_listener,
}

///|
pub impl @JavaLang.IsObject for NavigationView_OnNavigationItemSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationView_OnNavigationItemSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_navigation_view_on_navigation_item_selected_listener__on_navigation_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener",
  b"onNavigationItemSelected", b"(Landroid/view/MenuItem;)Z", false,
)

///|
/// Called when an item in the navigation menu is selected.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationView.OnNavigationItemSelectedListener#onNavigationItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] NavigationView_OnNavigationItemSelectedListener::on_navigation_item_selected(
  self : NavigationView_OnNavigationItemSelectedListener,
  item : T,
) -> Bool {
  let value = m_navigation_view_on_navigation_item_selected_listener__on_navigation_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationView_OnNavigationItemSelectedListener::cast(
  obj : T,
) -> NavigationView_OnNavigationItemSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationView$OnNavigationItemSelectedListener.onNavigationItemSelected`.
pub fn NavigationView_OnNavigationItemSelectedListener::implement(
  on_navigation_item_selected : (@AndroidView.MenuItem) -> Bool raise?,
) -> NavigationView_OnNavigationItemSelectedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener",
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
  NavigationView_OnNavigationItemSelectedListener::from_jobject(__proxy)
}
