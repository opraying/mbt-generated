///|
/// A `ViewPager.OnPageChangeListener` class which contains the necessary calls back to the provided `TabLayout` so that the tab position is kept in sync.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabLayoutOnPageChangeListener>
/// java: com.google.android.material.tabs.TabLayout$TabLayoutOnPageChangeListener
pub struct TabLayout_TabLayoutOnPageChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabLayoutOnPageChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabLayoutOnPageChangeListener with fn from_jobject(
  obj,
) {
  TabLayout_TabLayoutOnPageChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_TabLayoutOnPageChangeListener with fn static_class_name() {
  Some(
    b"com/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener",
  )
}

///|
pub impl Eq for TabLayout_TabLayoutOnPageChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_TabLayoutOnPageChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_TabLayoutOnPageChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with Eq::{equal, not_equal}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TabLayout_TabLayoutOnPageChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TabLayout_TabLayoutOnPageChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_TabLayoutOnPageChangeListener {
  fn as_tab_layout_tab_layout_on_page_change_listener(Self) -> TabLayout_TabLayoutOnPageChangeListener
}

///|
pub impl IsTabLayout_TabLayoutOnPageChangeListener for TabLayout_TabLayoutOnPageChangeListener with fn as_tab_layout_tab_layout_on_page_change_listener(
  self,
) {
  self
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with IsTabLayout_TabLayoutOnPageChangeListener::{
  as_tab_layout_tab_layout_on_page_change_listener,
}

///|
pub impl @AndroidxViewpagerWidget.IsViewPager_OnPageChangeListener for TabLayout_TabLayoutOnPageChangeListener with fn as_view_pager_on_page_change_listener(
  self,
) {
  @AndroidxViewpagerWidget.ViewPager_OnPageChangeListener::from_jobject(self.0)
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with @AndroidxViewpagerWidget.IsViewPager_OnPageChangeListener::{
  as_view_pager_on_page_change_listener,
}

///|
pub impl @JavaLang.IsObject for TabLayout_TabLayoutOnPageChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_TabLayoutOnPageChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tab_layout_tab_layout_on_page_change_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener", b"<init>",
  b"(Lcom/google/android/material/tabs/TabLayout;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabLayoutOnPageChangeListener#TabLayoutOnPageChangeListener(com.google.android.material.tabs.TabLayout)>
pub fn[T : IsTabLayout] TabLayout_TabLayoutOnPageChangeListener::new(
  tab_layout : T,
) -> TabLayout_TabLayoutOnPageChangeListener {
  let made = m_tab_layout_tab_layout_on_page_change_listener__new.invoke_new_obj(
    tab_layout.as_tab_layout().as_jobject(),
  )
  match made {
    Some(obj) => TabLayout_TabLayoutOnPageChangeListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayout_TabLayoutOnPageChangeListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_tab_layout_tab_layout_on_page_change_listener__on_page_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener", b"onPageScrollStateChanged",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabLayoutOnPageChangeListener#onPageScrollStateChanged(int)>
pub fn TabLayout_TabLayoutOnPageChangeListener::on_page_scroll_state_changed(
  self : TabLayout_TabLayoutOnPageChangeListener,
  state : Int32,
) -> Unit {
  m_tab_layout_tab_layout_on_page_change_listener__on_page_scroll_state_changed.invoke_void_i32(
    self.0,
    state,
  )
}

///|
let m_tab_layout_tab_layout_on_page_change_listener__on_page_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener", b"onPageScrolled",
  b"(IFI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabLayoutOnPageChangeListener#onPageScrolled(int,%20float,%20int)>
pub fn TabLayout_TabLayoutOnPageChangeListener::on_page_scrolled(
  self : TabLayout_TabLayoutOnPageChangeListener,
  position : Int32,
  position_offset : Float,
  position_offset_pixels : Int32,
) -> Unit {
  let args = m_tab_layout_tab_layout_on_page_change_listener__on_page_scrolled.borrow_args(
    3,
  )
  args.set_i32(0, position)
  args.set_f32(1, position_offset)
  args.set_i32(2, position_offset_pixels)
  m_tab_layout_tab_layout_on_page_change_listener__on_page_scrolled.invoke_void(
    self.0,
    args,
  )
  m_tab_layout_tab_layout_on_page_change_listener__on_page_scrolled.release_args()
}

///|
let m_tab_layout_tab_layout_on_page_change_listener__on_page_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener", b"onPageSelected",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.TabLayoutOnPageChangeListener#onPageSelected(int)>
pub fn TabLayout_TabLayoutOnPageChangeListener::on_page_selected(
  self : TabLayout_TabLayoutOnPageChangeListener,
  position : Int32,
) -> Unit {
  m_tab_layout_tab_layout_on_page_change_listener__on_page_selected.invoke_void_i32(
    self.0,
    position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_TabLayoutOnPageChangeListener::cast(
  obj : T,
) -> TabLayout_TabLayoutOnPageChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}
