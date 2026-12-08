///|
/// This class provides a handy way to tie together the functionality of `DrawerLayout` and the framework ActionBar to implement the recommended design for navigation drawers.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle>
/// java: androidx.appcompat.app.ActionBarDrawerToggle
pub struct ActionBarDrawerToggle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle with fn from_jobject(
  obj,
) {
  ActionBarDrawerToggle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBarDrawerToggle")
}

///|
pub impl Eq for ActionBarDrawerToggle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBarDrawerToggle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBarDrawerToggle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBarDrawerToggle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBarDrawerToggle with Eq::{equal, not_equal}

///|
pub extend ActionBarDrawerToggle with Hash::{hash_combine, hash}

///|
pub extend ActionBarDrawerToggle with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBarDrawerToggle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBarDrawerToggle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBarDrawerToggle with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBarDrawerToggle {
  fn as_action_bar_drawer_toggle(Self) -> ActionBarDrawerToggle
}

///|
pub impl IsActionBarDrawerToggle for ActionBarDrawerToggle with fn as_action_bar_drawer_toggle(
  self,
) {
  self
}

///|
pub extend ActionBarDrawerToggle with IsActionBarDrawerToggle::{
  as_action_bar_drawer_toggle,
}

///|
pub impl @AndroidxDrawerlayoutWidget.IsDrawerLayout_DrawerListener for ActionBarDrawerToggle with fn as_drawer_layout_drawer_listener(
  self,
) {
  @AndroidxDrawerlayoutWidget.DrawerLayout_DrawerListener::from_jobject(self.0)
}

///|
pub extend ActionBarDrawerToggle with @AndroidxDrawerlayoutWidget.IsDrawerLayout_DrawerListener::{
  as_drawer_layout_drawer_listener,
}

///|
pub impl @JavaLang.IsObject for ActionBarDrawerToggle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBarDrawerToggle with @JavaLang.IsObject::{as_object}

///|
let m_action_bar_drawer_toggle__drawer_arrow_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"getDrawerArrowDrawable", b"()Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#getDrawerArrowDrawable()>
pub fn ActionBarDrawerToggle::drawer_arrow_drawable(
  self : ActionBarDrawerToggle,
) -> @AndroidxAppcompatGraphicsDrawable.DrawerArrowDrawable {
  let value = m_action_bar_drawer_toggle__drawer_arrow_drawable.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatGraphicsDrawable.DrawerArrowDrawable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxAppcompatGraphicsDrawable.DrawerArrowDrawable::from_jobject(obj)
  }
}

///|
let m_action_bar_drawer_toggle__is_drawer_indicator_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"isDrawerIndicatorEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#isDrawerIndicatorEnabled()>
pub fn ActionBarDrawerToggle::is_drawer_indicator_enabled(
  self : ActionBarDrawerToggle,
) -> Bool {
  let value = m_action_bar_drawer_toggle__is_drawer_indicator_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_action_bar_drawer_toggle__is_drawer_slide_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"isDrawerSlideAnimationEnabled",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#isDrawerSlideAnimationEnabled()>
pub fn ActionBarDrawerToggle::is_drawer_slide_animation_enabled(
  self : ActionBarDrawerToggle,
) -> Bool {
  let value = m_action_bar_drawer_toggle__is_drawer_slide_animation_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_action_bar_drawer_toggle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"<init>", b"(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;II)V",
  false,
)

///|
/// Construct a new ActionBarDrawerToggle.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#ActionBarDrawerToggle(android.app.Activity,%20androidx.drawerlayout.widget.DrawerLayout,%20int,%20int)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidxDrawerlayoutWidget.IsDrawerLayout,
] ActionBarDrawerToggle::new(
  activity : T0,
  drawer_layout : T1,
  open_drawer_content_desc_res : Int32,
  close_drawer_content_desc_res : Int32,
) -> ActionBarDrawerToggle {
  let args = m_action_bar_drawer_toggle__new.borrow_args(4)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = drawer_layout.as_drawer_layout().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, open_drawer_content_desc_res)
  args.set_i32(3, close_drawer_content_desc_res)
  let made = m_action_bar_drawer_toggle__new.invoke_new(args)
  m_action_bar_drawer_toggle__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActionBarDrawerToggle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarDrawerToggle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_bar_drawer_toggle__new_toolbar_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"<init>", b"(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V",
  false,
)

///|
/// Construct a new ActionBarDrawerToggle with a Toolbar.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#ActionBarDrawerToggle(android.app.Activity,%20androidx.drawerlayout.widget.DrawerLayout,%20androidx.appcompat.widget.Toolbar,%20int,%20int)>
pub fn[
  T0 : @AndroidApp.IsActivity,
  T1 : @AndroidxDrawerlayoutWidget.IsDrawerLayout,
  T2 : @AndroidxAppcompatWidget.IsToolbar,
] ActionBarDrawerToggle::new_toolbar_int_int(
  activity : T0,
  drawer_layout : T1,
  toolbar : T2,
  open_drawer_content_desc_res : Int32,
  close_drawer_content_desc_res : Int32,
) -> ActionBarDrawerToggle {
  let args = m_action_bar_drawer_toggle__new_toolbar_int_int.borrow_args(5)
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = drawer_layout.as_drawer_layout().as_jobject()
  args.set_obj(1, held1)
  let held2 = toolbar.as_toolbar().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, open_drawer_content_desc_res)
  args.set_i32(4, close_drawer_content_desc_res)
  let made = m_action_bar_drawer_toggle__new_toolbar_int_int.invoke_new(args)
  m_action_bar_drawer_toggle__new_toolbar_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ActionBarDrawerToggle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarDrawerToggle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_bar_drawer_toggle__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// This method should always be called by your Activity's `Activity#onConfigurationChanged(android.content.res.Configuration)` onConfigurationChanged} method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ActionBarDrawerToggle::on_configuration_changed(
  self : ActionBarDrawerToggle,
  new_config : T,
) -> Unit {
  m_action_bar_drawer_toggle__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__on_drawer_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onDrawerClosed", b"(Landroid/view/View;)V",
  false,
)

///|
/// `DrawerLayout.DrawerListener` callback method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onDrawerClosed(android.view.View)>
pub fn[T : @AndroidView.IsView] ActionBarDrawerToggle::on_drawer_closed(
  self : ActionBarDrawerToggle,
  drawer_view : T,
) -> Unit {
  m_action_bar_drawer_toggle__on_drawer_closed.invoke_void_obj(
    self.0,
    drawer_view.as_view().as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__on_drawer_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onDrawerOpened", b"(Landroid/view/View;)V",
  false,
)

///|
/// `DrawerLayout.DrawerListener` callback method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onDrawerOpened(android.view.View)>
pub fn[T : @AndroidView.IsView] ActionBarDrawerToggle::on_drawer_opened(
  self : ActionBarDrawerToggle,
  drawer_view : T,
) -> Unit {
  m_action_bar_drawer_toggle__on_drawer_opened.invoke_void_obj(
    self.0,
    drawer_view.as_view().as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__on_drawer_slide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onDrawerSlide", b"(Landroid/view/View;F)V",
  false,
)

///|
/// `DrawerLayout.DrawerListener` callback method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onDrawerSlide(android.view.View,%20float)>
pub fn[T : @AndroidView.IsView] ActionBarDrawerToggle::on_drawer_slide(
  self : ActionBarDrawerToggle,
  drawer_view : T,
  slide_offset : Float,
) -> Unit {
  let args = m_action_bar_drawer_toggle__on_drawer_slide.borrow_args(2)
  let held0 = drawer_view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, slide_offset)
  m_action_bar_drawer_toggle__on_drawer_slide.invoke_void(self.0, args)
  m_action_bar_drawer_toggle__on_drawer_slide.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_action_bar_drawer_toggle__on_drawer_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onDrawerStateChanged", b"(I)V",
  false,
)

///|
/// `DrawerLayout.DrawerListener` callback method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onDrawerStateChanged(int)>
pub fn ActionBarDrawerToggle::on_drawer_state_changed(
  self : ActionBarDrawerToggle,
  new_state : Int32,
) -> Unit {
  m_action_bar_drawer_toggle__on_drawer_state_changed.invoke_void_i32(
    self.0,
    new_state,
  )
}

///|
let m_action_bar_drawer_toggle__on_options_item_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"onOptionsItemSelected", b"(Landroid/view/MenuItem;)Z",
  false,
)

///|
/// This method should be called by your Activity's `Activity#onOptionsItemSelected(android.view.MenuItem) onOptionsItemSelected` method.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#onOptionsItemSelected(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] ActionBarDrawerToggle::on_options_item_selected(
  self : ActionBarDrawerToggle,
  item : T,
) -> Bool {
  let value = m_action_bar_drawer_toggle__on_options_item_selected.invoke_bool_obj(
    self.0,
    item.as_menu_item().as_jobject(),
  )
  value
}

///|
let m_action_bar_drawer_toggle__set_drawer_arrow_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setDrawerArrowDrawable", b"(Landroidx/appcompat/graphics/drawable/DrawerArrowDrawable;)V",
  false,
)

///|
/// Sets the DrawerArrowDrawable that should be shown by this ActionBarDrawerToggle.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setDrawerArrowDrawable(androidx.appcompat.graphics.drawable.DrawerArrowDrawable)>
pub fn[T : @AndroidxAppcompatGraphicsDrawable.IsDrawerArrowDrawable] ActionBarDrawerToggle::set_drawer_arrow_drawable(
  self : ActionBarDrawerToggle,
  drawable : T,
) -> Unit {
  m_action_bar_drawer_toggle__set_drawer_arrow_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawer_arrow_drawable().as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__set_drawer_indicator_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setDrawerIndicatorEnabled",
  b"(Z)V", false,
)

///|
/// Enable or disable the drawer indicator.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setDrawerIndicatorEnabled(boolean)>
pub fn ActionBarDrawerToggle::set_drawer_indicator_enabled(
  self : ActionBarDrawerToggle,
  enable : Bool,
) -> Unit {
  m_action_bar_drawer_toggle__set_drawer_indicator_enabled.invoke_void_bool(
    self.0,
    enable,
  )
}

///|
let m_action_bar_drawer_toggle__set_drawer_slide_animation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setDrawerSlideAnimationEnabled",
  b"(Z)V", false,
)

///|
/// Specifies whether the drawer arrow should animate when the drawer position changes.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setDrawerSlideAnimationEnabled(boolean)>
pub fn ActionBarDrawerToggle::set_drawer_slide_animation_enabled(
  self : ActionBarDrawerToggle,
  enabled : Bool,
) -> Unit {
  m_action_bar_drawer_toggle__set_drawer_slide_animation_enabled.invoke_void_bool(
    self.0,
    enabled,
  )
}

///|
let m_action_bar_drawer_toggle__set_home_as_up_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setHomeAsUpIndicator", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Set the up indicator to display when the drawer indicator is not enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setHomeAsUpIndicator(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBarDrawerToggle::set_home_as_up_indicator(
  self : ActionBarDrawerToggle,
  indicator : T,
) -> Unit {
  m_action_bar_drawer_toggle__set_home_as_up_indicator.invoke_void_obj(
    self.0,
    indicator.as_drawable().as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__set_home_as_up_indicator_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setHomeAsUpIndicator", b"(I)V",
  false,
)

///|
/// Set the up indicator to display when the drawer indicator is not enabled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setHomeAsUpIndicator(int)>
pub fn ActionBarDrawerToggle::set_home_as_up_indicator_int(
  self : ActionBarDrawerToggle,
  res_id : Int32,
) -> Unit {
  m_action_bar_drawer_toggle__set_home_as_up_indicator_int.invoke_void_i32(
    self.0,
    res_id,
  )
}

///|
let m_action_bar_drawer_toggle__set_toolbar_navigation_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"setToolbarNavigationClickListener",
  b"(Landroid/view/View$OnClickListener;)V", false,
)

///|
/// When DrawerToggle is constructed with a Toolbar, it sets the click listener on the Navigation icon.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#setToolbarNavigationClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] ActionBarDrawerToggle::set_toolbar_navigation_click_listener(
  self : ActionBarDrawerToggle,
  on_toolbar_navigation_click_listener : T,
) -> Unit {
  m_action_bar_drawer_toggle__set_toolbar_navigation_click_listener.invoke_void_obj(
    self.0,
    on_toolbar_navigation_click_listener
    .as_view_on_click_listener()
    .as_jobject(),
  )
}

///|
let m_action_bar_drawer_toggle__sync_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"syncState", b"()V", false,
)

///|
/// Synchronize the state of the drawer indicator/affordance with the linked DrawerLayout.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#syncState()>
pub fn ActionBarDrawerToggle::sync_state(self : ActionBarDrawerToggle) -> Unit {
  m_action_bar_drawer_toggle__sync_state.invoke_void_0(self.0)
}

///|
let m_action_bar_drawer_toggle__toolbar_navigation_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle", b"getToolbarNavigationClickListener",
  b"()Landroid/view/View$OnClickListener;", false,
)

///|
/// Returns the fallback listener for Navigation icon click events.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle#getToolbarNavigationClickListener()>
pub fn ActionBarDrawerToggle::toolbar_navigation_click_listener(
  self : ActionBarDrawerToggle,
) -> @AndroidView.View_OnClickListener? {
  let value = m_action_bar_drawer_toggle__toolbar_navigation_click_listener.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View_OnClickListener::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBarDrawerToggle::cast(
  obj : T,
) -> ActionBarDrawerToggle? {
  @JniRuntime.cast(obj.as_jobject())
}
