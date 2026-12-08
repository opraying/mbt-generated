///|
/// Callback interface for responding to changing state of the selected page.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OnPageChangeCallback>
/// java: androidx.viewpager2.widget.ViewPager2$OnPageChangeCallback
pub struct ViewPager2_OnPageChangeCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OnPageChangeCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OnPageChangeCallback with fn from_jobject(
  obj,
) {
  ViewPager2_OnPageChangeCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPager2_OnPageChangeCallback with fn static_class_name() {
  Some(b"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback")
}

///|
pub impl Eq for ViewPager2_OnPageChangeCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPager2_OnPageChangeCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPager2_OnPageChangeCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPager2_OnPageChangeCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPager2_OnPageChangeCallback with Eq::{equal, not_equal}

///|
pub extend ViewPager2_OnPageChangeCallback with Hash::{hash_combine, hash}

///|
pub extend ViewPager2_OnPageChangeCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPager2_OnPageChangeCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPager2_OnPageChangeCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPager2_OnPageChangeCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPager2_OnPageChangeCallback {
  fn as_view_pager2_on_page_change_callback(Self) -> ViewPager2_OnPageChangeCallback
}

///|
pub impl IsViewPager2_OnPageChangeCallback for ViewPager2_OnPageChangeCallback with fn as_view_pager2_on_page_change_callback(
  self,
) {
  self
}

///|
pub extend ViewPager2_OnPageChangeCallback with IsViewPager2_OnPageChangeCallback::{
  as_view_pager2_on_page_change_callback,
}

///|
pub impl @JavaLang.IsObject for ViewPager2_OnPageChangeCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPager2_OnPageChangeCallback with @JavaLang.IsObject::{as_object}

///|
let m_view_pager2_on_page_change_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OnPageChangeCallback#OnPageChangeCallback()>
pub fn ViewPager2_OnPageChangeCallback::new() -> ViewPager2_OnPageChangeCallback {
  let made = m_view_pager2_on_page_change_callback__new.invoke_new_0()
  match made {
    Some(obj) => ViewPager2_OnPageChangeCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewPager2_OnPageChangeCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_pager2_on_page_change_callback__on_page_scroll_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback", b"onPageScrollStateChanged",
  b"(I)V", false,
)

///|
/// Called when the scroll state changes.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OnPageChangeCallback#onPageScrollStateChanged(int)>
pub fn ViewPager2_OnPageChangeCallback::on_page_scroll_state_changed(
  self : ViewPager2_OnPageChangeCallback,
  state : Int32,
) -> Unit {
  m_view_pager2_on_page_change_callback__on_page_scroll_state_changed.invoke_void_i32(
    self.0,
    state,
  )
}

///|
let m_view_pager2_on_page_change_callback__on_page_scrolled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback", b"onPageScrolled",
  b"(IFI)V", false,
)

///|
/// This method will be invoked when the current page is scrolled, either as part of a programmatically initiated smooth scroll or a user initiated touch scroll.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OnPageChangeCallback#onPageScrolled(int,%20float,%20int)>
pub fn ViewPager2_OnPageChangeCallback::on_page_scrolled(
  self : ViewPager2_OnPageChangeCallback,
  position : Int32,
  position_offset : Float,
  position_offset_pixels : Int32,
) -> Unit {
  let args = m_view_pager2_on_page_change_callback__on_page_scrolled.borrow_args(
    3,
  )
  args.set_i32(0, position)
  args.set_f32(1, position_offset)
  args.set_i32(2, position_offset_pixels)
  m_view_pager2_on_page_change_callback__on_page_scrolled.invoke_void(
    self.0,
    args,
  )
  m_view_pager2_on_page_change_callback__on_page_scrolled.release_args()
}

///|
let m_view_pager2_on_page_change_callback__on_page_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/viewpager2/widget/ViewPager2$OnPageChangeCallback", b"onPageSelected",
  b"(I)V", false,
)

///|
/// This method will be invoked when a new page becomes selected.
/// Docs: <https://developer.android.com/reference/androidx/viewpager2/widget/ViewPager2.OnPageChangeCallback#onPageSelected(int)>
pub fn ViewPager2_OnPageChangeCallback::on_page_selected(
  self : ViewPager2_OnPageChangeCallback,
  position : Int32,
) -> Unit {
  m_view_pager2_on_page_change_callback__on_page_selected.invoke_void_i32(
    self.0,
    position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPager2_OnPageChangeCallback::cast(
  obj : T,
) -> ViewPager2_OnPageChangeCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
