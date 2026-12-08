///|
/// A `TabLayout.OnTabSelectedListener` class which contains the necessary calls back to the provided `ViewPager` so that the tab position is kept in sync.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.ViewPagerOnTabSelectedListener>
/// java: com.google.android.material.tabs.TabLayout$ViewPagerOnTabSelectedListener
pub struct TabLayout_ViewPagerOnTabSelectedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_ViewPagerOnTabSelectedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_ViewPagerOnTabSelectedListener with fn from_jobject(
  obj,
) {
  TabLayout_ViewPagerOnTabSelectedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_ViewPagerOnTabSelectedListener with fn static_class_name() {
  Some(
    b"com/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener",
  )
}

///|
pub impl Eq for TabLayout_ViewPagerOnTabSelectedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_ViewPagerOnTabSelectedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_ViewPagerOnTabSelectedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with Eq::{equal, not_equal}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TabLayout_ViewPagerOnTabSelectedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TabLayout_ViewPagerOnTabSelectedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_ViewPagerOnTabSelectedListener {
  fn as_tab_layout_view_pager_on_tab_selected_listener(Self) -> TabLayout_ViewPagerOnTabSelectedListener
}

///|
pub impl IsTabLayout_ViewPagerOnTabSelectedListener for TabLayout_ViewPagerOnTabSelectedListener with fn as_tab_layout_view_pager_on_tab_selected_listener(
  self,
) {
  self
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with IsTabLayout_ViewPagerOnTabSelectedListener::{
  as_tab_layout_view_pager_on_tab_selected_listener,
}

///|
pub impl IsTabLayout_BaseOnTabSelectedListener for TabLayout_ViewPagerOnTabSelectedListener with fn as_tab_layout_base_on_tab_selected_listener(
  self,
) {
  TabLayout_BaseOnTabSelectedListener::from_jobject(self.0)
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with IsTabLayout_BaseOnTabSelectedListener::{
  as_tab_layout_base_on_tab_selected_listener,
}

///|
pub impl IsTabLayout_OnTabSelectedListener for TabLayout_ViewPagerOnTabSelectedListener with fn as_tab_layout_on_tab_selected_listener(
  self,
) {
  TabLayout_OnTabSelectedListener::from_jobject(self.0)
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with IsTabLayout_OnTabSelectedListener::{
  as_tab_layout_on_tab_selected_listener,
}

///|
pub impl @JavaLang.IsObject for TabLayout_ViewPagerOnTabSelectedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_ViewPagerOnTabSelectedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tab_layout_view_pager_on_tab_selected_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener", b"<init>",
  b"(Landroidx/viewpager/widget/ViewPager;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.ViewPagerOnTabSelectedListener#ViewPagerOnTabSelectedListener(androidx.viewpager.widget.ViewPager)>
pub fn[T : @AndroidxViewpagerWidget.IsViewPager] TabLayout_ViewPagerOnTabSelectedListener::new(
  view_pager : T,
) -> TabLayout_ViewPagerOnTabSelectedListener {
  let made = m_tab_layout_view_pager_on_tab_selected_listener__new.invoke_new_obj(
    view_pager.as_view_pager().as_jobject(),
  )
  match made {
    Some(obj) => TabLayout_ViewPagerOnTabSelectedListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayout_ViewPagerOnTabSelectedListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_tab_layout_view_pager_on_tab_selected_listener__on_tab_reselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener", b"onTabReselected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.ViewPagerOnTabSelectedListener#onTabReselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_ViewPagerOnTabSelectedListener::on_tab_reselected(
  self : TabLayout_ViewPagerOnTabSelectedListener,
  tab : T,
) -> Unit {
  m_tab_layout_view_pager_on_tab_selected_listener__on_tab_reselected.invoke_void_obj(
    self.0,
    tab.as_tab_layout_tab().as_jobject(),
  )
}

///|
let m_tab_layout_view_pager_on_tab_selected_listener__on_tab_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener", b"onTabSelected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.ViewPagerOnTabSelectedListener#onTabSelected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_ViewPagerOnTabSelectedListener::on_tab_selected(
  self : TabLayout_ViewPagerOnTabSelectedListener,
  tab : T,
) -> Unit {
  m_tab_layout_view_pager_on_tab_selected_listener__on_tab_selected.invoke_void_obj(
    self.0,
    tab.as_tab_layout_tab().as_jobject(),
  )
}

///|
let m_tab_layout_view_pager_on_tab_selected_listener__on_tab_unselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener", b"onTabUnselected",
  b"(Lcom/google/android/material/tabs/TabLayout$Tab;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.ViewPagerOnTabSelectedListener#onTabUnselected(com.google.android.material.tabs.TabLayout.Tab)>
pub fn[T : IsTabLayout_Tab] TabLayout_ViewPagerOnTabSelectedListener::on_tab_unselected(
  self : TabLayout_ViewPagerOnTabSelectedListener,
  tab : T,
) -> Unit {
  m_tab_layout_view_pager_on_tab_selected_listener__on_tab_unselected.invoke_void_obj(
    self.0,
    tab.as_tab_layout_tab().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_ViewPagerOnTabSelectedListener::cast(
  obj : T,
) -> TabLayout_ViewPagerOnTabSelectedListener? {
  @JniRuntime.cast(obj.as_jobject())
}
