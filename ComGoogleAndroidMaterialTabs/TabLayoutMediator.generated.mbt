///|
/// A mediator to link a TabLayout with a ViewPager2.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator>
/// java: com.google.android.material.tabs.TabLayoutMediator
pub struct TabLayoutMediator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator with fn from_jobject(obj) {
  TabLayoutMediator(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayoutMediator")
}

///|
pub impl Eq for TabLayoutMediator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayoutMediator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayoutMediator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayoutMediator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayoutMediator with Eq::{equal, not_equal}

///|
pub extend TabLayoutMediator with Hash::{hash_combine, hash}

///|
pub extend TabLayoutMediator with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayoutMediator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayoutMediator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayoutMediator with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayoutMediator {
  fn as_tab_layout_mediator(Self) -> TabLayoutMediator
}

///|
pub impl IsTabLayoutMediator for TabLayoutMediator with fn as_tab_layout_mediator(
  self,
) {
  self
}

///|
pub extend TabLayoutMediator with IsTabLayoutMediator::{as_tab_layout_mediator}

///|
pub impl @JavaLang.IsObject for TabLayoutMediator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayoutMediator with @JavaLang.IsObject::{as_object}

///|
let m_tab_layout_mediator__attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"attach", b"()V", false,
)

///|
/// Link the TabLayout and the ViewPager2 together.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#attach()>
pub fn TabLayoutMediator::attach(self : TabLayoutMediator) -> Unit {
  m_tab_layout_mediator__attach.invoke_void_0(self.0)
}

///|
let m_tab_layout_mediator__detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"detach", b"()V", false,
)

///|
/// Unlink the TabLayout and the ViewPager.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#detach()>
pub fn TabLayoutMediator::detach(self : TabLayoutMediator) -> Unit {
  m_tab_layout_mediator__detach.invoke_void_0(self.0)
}

///|
let m_tab_layout_mediator__is_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"isAttached", b"()Z", false,
)

///|
/// Returns whether the `TabLayout` and the `ViewPager2` are linked together.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#isAttached()>
pub fn TabLayoutMediator::is_attached(self : TabLayoutMediator) -> Bool {
  let value = m_tab_layout_mediator__is_attached.invoke_bool_0(self.0)
  value
}

///|
let m_tab_layout_mediator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"<init>", b"(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;Lcom/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#TabLayoutMediator(com.google.android.material.tabs.TabLayout,%20androidx.viewpager2.widget.ViewPager2,%20com.google.android.material.tabs.TabLayoutMediator.TabConfigurationStrategy)>
pub fn[
  T0 : IsTabLayout,
  T1 : @AndroidxViewpager2Widget.IsViewPager2,
  T2 : IsTabLayoutMediator_TabConfigurationStrategy,
] TabLayoutMediator::new(
  tab_layout : T0,
  view_pager : T1,
  tab_configuration_strategy : T2,
) -> TabLayoutMediator {
  let args = m_tab_layout_mediator__new.borrow_args(3)
  let held0 = tab_layout.as_tab_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_pager.as_view_pager2().as_jobject()
  args.set_obj(1, held1)
  let held2 = tab_configuration_strategy
    .as_tab_layout_mediator_tab_configuration_strategy()
    .as_jobject()
  args.set_obj(2, held2)
  let made = m_tab_layout_mediator__new.invoke_new(args)
  m_tab_layout_mediator__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => TabLayoutMediator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayoutMediator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tab_layout_mediator__new_bool_bool_tab_configuration_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"<init>", b"(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;ZZLcom/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#TabLayoutMediator(com.google.android.material.tabs.TabLayout,%20androidx.viewpager2.widget.ViewPager2,%20boolean,%20boolean,%20com.google.android.material.tabs.TabLayoutMediator.TabConfigurationStrategy)>
pub fn[
  T0 : IsTabLayout,
  T1 : @AndroidxViewpager2Widget.IsViewPager2,
  T4 : IsTabLayoutMediator_TabConfigurationStrategy,
] TabLayoutMediator::new_bool_bool_tab_configuration_strategy(
  tab_layout : T0,
  view_pager : T1,
  auto_refresh : Bool,
  smooth_scroll : Bool,
  tab_configuration_strategy : T4,
) -> TabLayoutMediator {
  let args = m_tab_layout_mediator__new_bool_bool_tab_configuration_strategy.borrow_args(
    5,
  )
  let held0 = tab_layout.as_tab_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_pager.as_view_pager2().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, auto_refresh)
  args.set_bool(3, smooth_scroll)
  let held4 = tab_configuration_strategy
    .as_tab_layout_mediator_tab_configuration_strategy()
    .as_jobject()
  args.set_obj(4, held4)
  let made = m_tab_layout_mediator__new_bool_bool_tab_configuration_strategy.invoke_new(
    args,
  )
  m_tab_layout_mediator__new_bool_bool_tab_configuration_strategy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => TabLayoutMediator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayoutMediator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tab_layout_mediator__new_bool_tab_configuration_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator", b"<init>", b"(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;ZLcom/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator#TabLayoutMediator(com.google.android.material.tabs.TabLayout,%20androidx.viewpager2.widget.ViewPager2,%20boolean,%20com.google.android.material.tabs.TabLayoutMediator.TabConfigurationStrategy)>
pub fn[
  T0 : IsTabLayout,
  T1 : @AndroidxViewpager2Widget.IsViewPager2,
  T3 : IsTabLayoutMediator_TabConfigurationStrategy,
] TabLayoutMediator::new_bool_tab_configuration_strategy(
  tab_layout : T0,
  view_pager : T1,
  auto_refresh : Bool,
  tab_configuration_strategy : T3,
) -> TabLayoutMediator {
  let args = m_tab_layout_mediator__new_bool_tab_configuration_strategy.borrow_args(
    4,
  )
  let held0 = tab_layout.as_tab_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = view_pager.as_view_pager2().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, auto_refresh)
  let held3 = tab_configuration_strategy
    .as_tab_layout_mediator_tab_configuration_strategy()
    .as_jobject()
  args.set_obj(3, held3)
  let made = m_tab_layout_mediator__new_bool_tab_configuration_strategy.invoke_new(
    args,
  )
  m_tab_layout_mediator__new_bool_tab_configuration_strategy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => TabLayoutMediator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayoutMediator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayoutMediator::cast(
  obj : T,
) -> TabLayoutMediator? {
  @JniRuntime.cast(obj.as_jobject())
}
