///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView>
/// java: com.google.android.material.bottomnavigation.BottomNavigationMenuView
pub struct BottomNavigationMenuView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BottomNavigationMenuView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationMenuView with fn from_jobject(
  obj,
) {
  BottomNavigationMenuView(obj)
}

///|
pub impl @JniRuntime.JavaObject for BottomNavigationMenuView with fn static_class_name() {
  Some(b"com/google/android/material/bottomnavigation/BottomNavigationMenuView")
}

///|
pub impl Eq for BottomNavigationMenuView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BottomNavigationMenuView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BottomNavigationMenuView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BottomNavigationMenuView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BottomNavigationMenuView with Eq::{equal, not_equal}

///|
pub extend BottomNavigationMenuView with Hash::{hash_combine, hash}

///|
pub extend BottomNavigationMenuView with Show::{output, to_string}

///|
pub impl @debug.Debug for BottomNavigationMenuView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BottomNavigationMenuView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BottomNavigationMenuView with @debug.Debug::{to_repr}

///|
pub(open) trait IsBottomNavigationMenuView {
  fn as_bottom_navigation_menu_view(Self) -> BottomNavigationMenuView
}

///|
pub impl IsBottomNavigationMenuView for BottomNavigationMenuView with fn as_bottom_navigation_menu_view(
  self,
) {
  self
}

///|
pub extend BottomNavigationMenuView with IsBottomNavigationMenuView::{
  as_bottom_navigation_menu_view,
}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for BottomNavigationMenuView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for BottomNavigationMenuView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for BottomNavigationMenuView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for BottomNavigationMenuView with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidView.IsViewGroup::{
  as_view_group,
}

///|
pub impl @AndroidView.IsViewManager for BottomNavigationMenuView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidView.IsViewManager::{
  as_view_manager,
}

///|
pub impl @AndroidView.IsViewParent for BottomNavigationMenuView with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidView.IsViewParent::{
  as_view_parent,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for BottomNavigationMenuView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuView for BottomNavigationMenuView with fn as_menu_view(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuView::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @AndroidxAppcompatViewMenu.IsMenuView::{
  as_menu_view,
}

///|
pub impl @ComGoogleAndroidMaterialNavigation.IsNavigationBarMenuView for BottomNavigationMenuView with fn as_navigation_bar_menu_view(
  self,
) {
  @ComGoogleAndroidMaterialNavigation.NavigationBarMenuView::from_jobject(
    self.0,
  )
}

///|
pub extend BottomNavigationMenuView with @ComGoogleAndroidMaterialNavigation.IsNavigationBarMenuView::{
  as_navigation_bar_menu_view,
}

///|
pub impl @JavaLang.IsObject for BottomNavigationMenuView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BottomNavigationMenuView with @JavaLang.IsObject::{as_object}

///|
let m_bottom_navigation_menu_view__create_navigation_bar_item_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"createNavigationBarItemView",
  b"(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarItemView;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#createNavigationBarItemView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BottomNavigationMenuView::create_navigation_bar_item_view(
  self : BottomNavigationMenuView,
  context : T,
) -> @ComGoogleAndroidMaterialNavigation.NavigationBarItemView {
  let value = m_bottom_navigation_menu_view__create_navigation_bar_item_view.invoke_obj_obj(
    self.0,
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialNavigation.NavigationBarItemView::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleAndroidMaterialNavigation.NavigationBarItemView::from_jobject(
        obj,
      )
  }
}

///|
let m_bottom_navigation_menu_view__is_item_horizontal_translation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"isItemHorizontalTranslationEnabled",
  b"()Z", false,
)

///|
/// Returns whether the menu items horizontally translate on selection when the combined item widths fill the screen.
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#isItemHorizontalTranslationEnabled()>
pub fn BottomNavigationMenuView::is_item_horizontal_translation_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  let value = m_bottom_navigation_menu_view__is_item_horizontal_translation_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_bottom_navigation_menu_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"<init>",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#BottomNavigationMenuView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] BottomNavigationMenuView::new(
  context : T,
) -> BottomNavigationMenuView {
  let made = m_bottom_navigation_menu_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => BottomNavigationMenuView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BottomNavigationMenuView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bottom_navigation_menu_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"onLayout",
  b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::on_layout(
  self : BottomNavigationMenuView,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_bottom_navigation_menu_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_bottom_navigation_menu_view__on_layout.invoke_void(self.0, args)
  m_bottom_navigation_menu_view__on_layout.release_args()
}

///|
let m_bottom_navigation_menu_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"onMeasure",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#onMeasure(int,%20int)>
pub fn BottomNavigationMenuView::on_measure(
  self : BottomNavigationMenuView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_bottom_navigation_menu_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_bottom_navigation_menu_view__set_item_horizontal_translation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/bottomnavigation/BottomNavigationMenuView", b"setItemHorizontalTranslationEnabled",
  b"(Z)V", false,
)

///|
/// Sets whether the menu items horizontally translate on selection when the combined item widths fill the screen.
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/BottomNavigationMenuView#setItemHorizontalTranslationEnabled(boolean)>
pub fn BottomNavigationMenuView::set_item_horizontal_translation_enabled(
  self : BottomNavigationMenuView,
  item_horizontal_translation_enabled : Bool,
) -> Unit {
  m_bottom_navigation_menu_view__set_item_horizontal_translation_enabled.invoke_void_bool(
    self.0,
    item_horizontal_translation_enabled,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] BottomNavigationMenuView::cast(
  obj : T,
) -> BottomNavigationMenuView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Set the checked item in the menu view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setCheckedItem(android.view.MenuItem)>
pub fn[T : @AndroidView.IsMenuItem] BottomNavigationMenuView::set_checked_item(
  self : BottomNavigationMenuView,
  checked_item : T,
) -> Unit {
  self.as_navigation_bar_menu_view().set_checked_item(checked_item)
}

///|
/// Set the current expanded state.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setExpanded(boolean)>
pub fn BottomNavigationMenuView::set_expanded(
  self : BottomNavigationMenuView,
  expanded : Bool,
) -> Unit {
  self.as_navigation_bar_menu_view().set_expanded(expanded)
}

///|
/// Returns the current expanded state.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#isExpanded()>
pub fn BottomNavigationMenuView::is_expanded(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_navigation_bar_menu_view().is_expanded()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#initialize(androidx.appcompat.view.menu.MenuBuilder)>
pub fn[T : @AndroidxAppcompatViewMenu.IsMenuBuilder] BottomNavigationMenuView::initialize(
  self : BottomNavigationMenuView,
  menu : T,
) -> Unit {
  self.as_navigation_bar_menu_view().initialize(menu)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getWindowAnimations()>
pub fn BottomNavigationMenuView::window_animations(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().window_animations()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityNodeInfo] BottomNavigationMenuView::on_initialize_accessibility_node_info(
  self : BottomNavigationMenuView,
  info : T,
) -> Unit {
  self.as_navigation_bar_menu_view().on_initialize_accessibility_node_info(info)
}

///|
/// Sets the tint which is applied to the menu items' icons.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setIconTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_icon_tint_list(
  self : BottomNavigationMenuView,
  tint : T?,
) -> Unit {
  self.as_navigation_bar_menu_view().set_icon_tint_list(tint)
}

///|
/// Returns the tint which is applied for the menu item labels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getIconTintList()>
pub fn BottomNavigationMenuView::icon_tint_list(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_navigation_bar_menu_view().icon_tint_list()
}

///|
/// Sets the size to provide for the menu item icons.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemIconSize(int)>
pub fn BottomNavigationMenuView::set_item_icon_size(
  self : BottomNavigationMenuView,
  icon_size : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_icon_size(icon_size)
}

///|
/// Returns the size in pixels provided for the menu item icons.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemIconSize()>
pub fn BottomNavigationMenuView::item_icon_size(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_icon_size()
}

///|
/// Sets the text color to be used for the menu item labels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemTextColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_item_text_color(
  self : BottomNavigationMenuView,
  color : T?,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_text_color(color)
}

///|
/// Returns the text color used for menu item labels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemTextColor()>
pub fn BottomNavigationMenuView::item_text_color(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_navigation_bar_menu_view().item_text_color()
}

///|
/// Sets the text appearance to be used for inactive menu item labels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemTextAppearanceInactive(int)>
pub fn BottomNavigationMenuView::set_item_text_appearance_inactive(
  self : BottomNavigationMenuView,
  text_appearance_res : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_text_appearance_inactive(text_appearance_res)
}

///|
/// Returns the text appearance used for inactive menu item labels.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemTextAppearanceInactive()>
pub fn BottomNavigationMenuView::item_text_appearance_inactive(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_text_appearance_inactive()
}

///|
/// Sets the text appearance to be used for the active menu item label.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemTextAppearanceActive(int)>
pub fn BottomNavigationMenuView::set_item_text_appearance_active(
  self : BottomNavigationMenuView,
  text_appearance_res : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_text_appearance_active(text_appearance_res)
}

///|
/// Sets whether the active menu item label is bold.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemTextAppearanceActiveBoldEnabled(boolean)>
pub fn BottomNavigationMenuView::set_item_text_appearance_active_bold_enabled(
  self : BottomNavigationMenuView,
  is_bold : Bool,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_text_appearance_active_bold_enabled(is_bold)
}

///|
/// Returns the text appearance used for the active menu item label.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemTextAppearanceActive()>
pub fn BottomNavigationMenuView::item_text_appearance_active(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_text_appearance_active()
}

///|
/// Sets the text appearance to be used for inactive menu item labels when they are in the horizontal item layout (when the start icon value is ItemIconGravity#ITEM_ICON_GRAVITY_START}).
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setHorizontalItemTextAppearanceInactive(int)>
pub fn BottomNavigationMenuView::set_horizontal_item_text_appearance_inactive(
  self : BottomNavigationMenuView,
  text_appearance_res : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_horizontal_item_text_appearance_inactive(text_appearance_res)
}

///|
/// Returns the text appearance used for inactive menu item labels when they are in the horizontal item layout (when the start icon value is `ItemIconGravity#ITEM_ICON_GRAVITY_START`).
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getHorizontalItemTextAppearanceInactive()>
pub fn BottomNavigationMenuView::horizontal_item_text_appearance_inactive(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().horizontal_item_text_appearance_inactive()
}

///|
/// Sets the text appearance to be used for the active menu item label when they are in the horizontal item layout (when the start icon value is ItemIconGravity#ITEM_ICON_GRAVITY_START}).
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setHorizontalItemTextAppearanceActive(int)>
pub fn BottomNavigationMenuView::set_horizontal_item_text_appearance_active(
  self : BottomNavigationMenuView,
  text_appearance_res : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_horizontal_item_text_appearance_active(text_appearance_res)
}

///|
/// Returns the text appearance used for the active menu item label when they are in the horizontal item layout (when the start icon value is `ItemIconGravity#ITEM_ICON_GRAVITY_START`).
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getHorizontalItemTextAppearanceActive()>
pub fn BottomNavigationMenuView::horizontal_item_text_appearance_active(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().horizontal_item_text_appearance_active()
}

///|
/// Sets the resource ID to be used for item backgrounds.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemBackgroundRes(int)>
pub fn BottomNavigationMenuView::set_item_background_res(
  self : BottomNavigationMenuView,
  background : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_background_res(background)
}

///|
/// Get the distance from the top of an item's icon/active indicator to the top of the navigation bar item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemPaddingTop()>
pub fn BottomNavigationMenuView::item_padding_top(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_padding_top()
}

///|
/// Set the distance from the top of an items icon/active indicator to the top of the navigation bar item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemPaddingTop(int)>
pub fn BottomNavigationMenuView::set_item_padding_top(
  self : BottomNavigationMenuView,
  padding_top : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_padding_top(padding_top)
}

///|
/// Get the distance from the bottom of an item's label to the bottom of the navigation bar item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemPaddingBottom()>
pub fn BottomNavigationMenuView::item_padding_bottom(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_padding_bottom()
}

///|
/// Set the distance from the bottom of an item's label to the bottom of the navigation bar item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemPaddingBottom(int)>
pub fn BottomNavigationMenuView::set_item_padding_bottom(
  self : BottomNavigationMenuView,
  padding_bottom : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_padding_bottom(padding_bottom)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setMeasurePaddingFromLabelBaseline(boolean)>
pub fn BottomNavigationMenuView::set_measure_padding_from_label_baseline(
  self : BottomNavigationMenuView,
  measure_padding_from_label_baseline : Bool,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_measure_padding_from_label_baseline(measure_padding_from_label_baseline)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setLabelFontScalingEnabled(boolean)>
pub fn BottomNavigationMenuView::set_label_font_scaling_enabled(
  self : BottomNavigationMenuView,
  scale_label_with_font : Bool,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_label_font_scaling_enabled(scale_label_with_font)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getScaleLabelTextWithFont()>
pub fn BottomNavigationMenuView::scale_label_text_with_font(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_navigation_bar_menu_view().scale_label_text_with_font()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setLabelMaxLines(int)>
pub fn BottomNavigationMenuView::set_label_max_lines(
  self : BottomNavigationMenuView,
  label_max_lines : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_label_max_lines(label_max_lines)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getLabelMaxLines()>
pub fn BottomNavigationMenuView::label_max_lines(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().label_max_lines()
}

///|
/// Get the distance between the item's active indicator container and the label.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getActiveIndicatorLabelPadding()>
pub fn BottomNavigationMenuView::active_indicator_label_padding(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().active_indicator_label_padding()
}

///|
/// Set the distance between the active indicator container and the item's label.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setActiveIndicatorLabelPadding(int)>
pub fn BottomNavigationMenuView::set_active_indicator_label_padding(
  self : BottomNavigationMenuView,
  active_indicator_label_padding : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_active_indicator_label_padding(active_indicator_label_padding)
}

///|
/// Get the horizontal distance between the item's icon and the label which is shown when the item is in the `NavigationBarView#ITEM_ICON_GRAVITY_START` configuration.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getIconLabelHorizontalSpacing()>
pub fn BottomNavigationMenuView::icon_label_horizontal_spacing(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().icon_label_horizontal_spacing()
}

///|
/// Set the horizontal distance between the icon and the label which is shown when the item is in the `NavigationBarView#ITEM_ICON_GRAVITY_START` configuration.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setIconLabelHorizontalSpacing(int)>
pub fn BottomNavigationMenuView::set_icon_label_horizontal_spacing(
  self : BottomNavigationMenuView,
  icon_label_horizontal_spacing : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_icon_label_horizontal_spacing(icon_label_horizontal_spacing)
}

///|
/// Returns whether or not an active indicator is enabled for the navigation bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorEnabled()>
pub fn BottomNavigationMenuView::item_active_indicator_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_navigation_bar_menu_view().item_active_indicator_enabled()
}

///|
/// Set whether or not an active indicator is enabled for the navigation bar.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorEnabled(boolean)>
pub fn BottomNavigationMenuView::set_item_active_indicator_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_active_indicator_enabled(enabled)
}

///|
/// Get the width of the selected item's active indicator.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorWidth()>
pub fn BottomNavigationMenuView::item_active_indicator_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_active_indicator_width()
}

///|
/// Set the width to be used for the selected item's active indicator.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorWidth(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_width(
  self : BottomNavigationMenuView,
  width : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_active_indicator_width(width)
}

///|
/// Get the height of the selected item's active indicator.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorHeight()>
pub fn BottomNavigationMenuView::item_active_indicator_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_active_indicator_height()
}

///|
/// Set the height to be used for the selected item's active indicator.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorHeight(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_height(
  self : BottomNavigationMenuView,
  height : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_active_indicator_height(height)
}

///|
/// Sets the navigation items' layout gravity.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemGravity(int)>
pub fn BottomNavigationMenuView::set_item_gravity(
  self : BottomNavigationMenuView,
  item_gravity : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_gravity(item_gravity)
}

///|
/// Returns the navigation items' layout gravity.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemGravity()>
pub fn BottomNavigationMenuView::item_gravity(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_gravity()
}

///|
/// Get the width of the selected item's active indicator when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorExpandedWidth()>
pub fn BottomNavigationMenuView::item_active_indicator_expanded_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_active_indicator_expanded_width()
}

///|
/// Set the width to be used for the selected item's active indicator when it is expanded, ie.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorExpandedWidth(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_expanded_width(
  self : BottomNavigationMenuView,
  width : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_expanded_width(width)
}

///|
/// Get the height of the selected item's active indicator when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorExpandedHeight()>
pub fn BottomNavigationMenuView::item_active_indicator_expanded_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_active_indicator_expanded_height()
}

///|
/// Set the height to be used for the selected item's active indicator when set to an item gravity of `ItemIconGravity#ITEM_ICON_GRAVITY_START`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorExpandedHeight(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_expanded_height(
  self : BottomNavigationMenuView,
  height : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_expanded_height(height)
}

///|
/// Get the margin that will be maintained at the start and end of the active indicator away from the edges of its parent container.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorMarginHorizontal()>
pub fn BottomNavigationMenuView::item_active_indicator_margin_horizontal(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_active_indicator_margin_horizontal()
}

///|
/// Set the horizontal margin that will be maintained at the start and end of the active indicator, making sure the indicator remains the given distance from the edge of its parent container.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorMarginHorizontal(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_margin_horizontal(
  self : BottomNavigationMenuView,
  margin_horizontal : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_margin_horizontal(margin_horizontal)
}

///|
/// Get the margin that will be maintained at the start and end of the expanded active indicator away from the edges of its parent container.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorExpandedMarginHorizontal()>
pub fn BottomNavigationMenuView::item_active_indicator_expanded_margin_horizontal(
  self : BottomNavigationMenuView,
) -> Int32 {
  self
  .as_navigation_bar_menu_view()
  .item_active_indicator_expanded_margin_horizontal()
}

///|
/// Set the horizontal margin that will be maintained at the start and end of the expanded active indicator, making sure the indicator remains the given distance from the edge of its parent container.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorExpandedMarginHorizontal(int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_expanded_margin_horizontal(
  self : BottomNavigationMenuView,
  margin_horizontal : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_expanded_margin_horizontal(margin_horizontal)
}

///|
/// Set the padding of the expanded active indicator wrapping the content.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorExpandedPadding(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::set_item_active_indicator_expanded_padding(
  self : BottomNavigationMenuView,
  padding_left : Int32,
  padding_top : Int32,
  padding_right : Int32,
  padding_bottom : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_expanded_padding(
    padding_left, padding_top, padding_right, padding_bottom,
  )
}

///|
/// Get the `ShapeAppearanceModel` of the active indicator drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorShapeAppearance()>
pub fn BottomNavigationMenuView::item_active_indicator_shape_appearance(
  self : BottomNavigationMenuView,
) -> @ComGoogleAndroidMaterialShape.ShapeAppearanceModel? {
  self.as_navigation_bar_menu_view().item_active_indicator_shape_appearance()
}

///|
/// Set the `ShapeAppearanceModel` of the active indicator drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorShapeAppearance(com.google.android.material.shape.ShapeAppearanceModel)>
pub fn[T : @ComGoogleAndroidMaterialShape.IsShapeAppearanceModel] BottomNavigationMenuView::set_item_active_indicator_shape_appearance(
  self : BottomNavigationMenuView,
  shape_appearance : T?,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_shape_appearance(shape_appearance)
}

///|
/// Get whether the active indicator can be resized.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#isItemActiveIndicatorResizeable()>
pub fn BottomNavigationMenuView::is_item_active_indicator_resizeable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_navigation_bar_menu_view().is_item_active_indicator_resizeable()
}

///|
/// Set whether the active indicator can be resized.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorResizeable(boolean)>
pub fn BottomNavigationMenuView::set_item_active_indicator_resizeable(
  self : BottomNavigationMenuView,
  resizeable : Bool,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_active_indicator_resizeable(resizeable)
}

///|
/// Get the color of the active indicator drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemActiveIndicatorColor()>
pub fn BottomNavigationMenuView::item_active_indicator_color(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_navigation_bar_menu_view().item_active_indicator_color()
}

///|
/// Set the `ColorStateList` of the active indicator drawable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemActiveIndicatorColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_item_active_indicator_color(
  self : BottomNavigationMenuView,
  csl : T?,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_active_indicator_color(csl)
}

///|
/// Returns the resource ID for the background of the menu items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemBackgroundRes()>
pub fn BottomNavigationMenuView::item_background_res(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_background_res()
}

///|
/// Sets the drawable to be used for item backgrounds.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_item_background(
  self : BottomNavigationMenuView,
  background : T?,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_background(background)
}

///|
/// Sets the color of the item's ripple.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemRippleColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_item_ripple_color(
  self : BottomNavigationMenuView,
  item_ripple_color : T?,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_ripple_color(item_ripple_color)
}

///|
/// Returns the color to be used for the items ripple.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemRippleColor()>
pub fn BottomNavigationMenuView::item_ripple_color(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_navigation_bar_menu_view().item_ripple_color()
}

///|
/// Returns the drawable for the background of the menu items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemBackground()>
pub fn BottomNavigationMenuView::item_background(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_navigation_bar_menu_view().item_background()
}

///|
/// Sets the navigation items' label visibility mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setLabelVisibilityMode(int)>
pub fn BottomNavigationMenuView::set_label_visibility_mode(
  self : BottomNavigationMenuView,
  label_visibility_mode : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_label_visibility_mode(label_visibility_mode)
}

///|
/// Returns the current label visibility mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getLabelVisibilityMode()>
pub fn BottomNavigationMenuView::label_visibility_mode(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().label_visibility_mode()
}

///|
/// Sets the navigation items' icon gravity.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemIconGravity(int)>
pub fn BottomNavigationMenuView::set_item_icon_gravity(
  self : BottomNavigationMenuView,
  item_icon_gravity : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().set_item_icon_gravity(item_icon_gravity)
}

///|
/// Returns the current item icon gravity.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getItemIconGravity()>
pub fn BottomNavigationMenuView::item_icon_gravity(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().item_icon_gravity()
}

///|
/// Sets an `android.view.View.OnTouchListener` for the item view associated with the provided `menuItemId`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setItemOnTouchListener(int,%20android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] BottomNavigationMenuView::set_item_on_touch_listener(
  self : BottomNavigationMenuView,
  menu_item_id : Int32,
  on_touch_listener : T?,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_item_on_touch_listener(menu_item_id, on_touch_listener)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#createDefaultColorStateList(int)>
pub fn BottomNavigationMenuView::create_default_color_state_list(
  self : BottomNavigationMenuView,
  base_color_theme_attr : Int32,
) -> @AndroidContentRes.ColorStateList? {
  self
  .as_navigation_bar_menu_view()
  .create_default_color_state_list(base_color_theme_attr)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setPresenter(com.google.android.material.navigation.NavigationBarPresenter)>
pub fn[T : @ComGoogleAndroidMaterialNavigation.IsNavigationBarPresenter] BottomNavigationMenuView::set_presenter(
  self : BottomNavigationMenuView,
  presenter : T,
) -> Unit {
  self.as_navigation_bar_menu_view().set_presenter(presenter)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#buildMenuView()>
pub fn BottomNavigationMenuView::build_menu_view(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_navigation_bar_menu_view().build_menu_view()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#updateMenuView()>
pub fn BottomNavigationMenuView::update_menu_view(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_navigation_bar_menu_view().update_menu_view()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setSubmenuDividersEnabled(boolean)>
pub fn BottomNavigationMenuView::set_submenu_dividers_enabled(
  self : BottomNavigationMenuView,
  dividers_enabled : Bool,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_submenu_dividers_enabled(dividers_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#setCollapsedMaxItemCount(int)>
pub fn BottomNavigationMenuView::set_collapsed_max_item_count(
  self : BottomNavigationMenuView,
  collapsed_max_count : Int32,
) -> Unit {
  self
  .as_navigation_bar_menu_view()
  .set_collapsed_max_item_count(collapsed_max_count)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getCurrentVisibleContentItemCount()>
pub fn BottomNavigationMenuView::current_visible_content_item_count(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().current_visible_content_item_count()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getSelectedItemId()>
pub fn BottomNavigationMenuView::selected_item_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().selected_item_id()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#isShifting(int,%20int)>
pub fn BottomNavigationMenuView::is_shifting(
  self : BottomNavigationMenuView,
  label_visibility_mode : Int32,
  child_count : Int32,
) -> Bool {
  self
  .as_navigation_bar_menu_view()
  .is_shifting(label_visibility_mode, child_count)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getBadge(int)>
pub fn BottomNavigationMenuView::get_badge(
  self : BottomNavigationMenuView,
  menu_item_id : Int32,
) -> @ComGoogleAndroidMaterialBadge.BadgeDrawable? {
  self.as_navigation_bar_menu_view().get_badge(menu_item_id)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#findItemView(int)>
pub fn BottomNavigationMenuView::find_item_view(
  self : BottomNavigationMenuView,
  menu_item_id : Int32,
) -> @ComGoogleAndroidMaterialNavigation.NavigationBarItemView? {
  self.as_navigation_bar_menu_view().find_item_view(menu_item_id)
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getSelectedItemPosition()>
pub fn BottomNavigationMenuView::selected_item_position(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_navigation_bar_menu_view().selected_item_position()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#getMenu()>
pub fn BottomNavigationMenuView::menu(
  self : BottomNavigationMenuView,
) -> @ComGoogleAndroidMaterialNavigation.NavigationBarMenuBuilder? {
  self.as_navigation_bar_menu_view().menu()
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuView#updateActiveIndicator(int)>
pub fn BottomNavigationMenuView::update_active_indicator(
  self : BottomNavigationMenuView,
  available_width : Int32,
) -> Unit {
  self.as_navigation_bar_menu_view().update_active_indicator(available_width)
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn BottomNavigationMenuView::descendant_focusability(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn BottomNavigationMenuView::set_descendant_focusability(
  self : BottomNavigationMenuView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::request_child_focus(
  self : BottomNavigationMenuView,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::focusable_view_available(
  self : BottomNavigationMenuView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::show_context_menu_for_child(
  self : BottomNavigationMenuView,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::show_context_menu_for_child_float_float(
  self : BottomNavigationMenuView,
  original_view : T,
  x : Float,
  y : Float,
) -> Bool {
  self
  .as_view_group()
  .show_context_menu_for_child_float_float(original_view, x, y)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] BottomNavigationMenuView::start_action_mode_for_child(
  self : BottomNavigationMenuView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] BottomNavigationMenuView::start_action_mode_for_child_int(
  self : BottomNavigationMenuView,
  original_view : T0,
  callback : T1,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self
  .as_view_group()
  .start_action_mode_for_child_int(original_view, callback, type_)
}

///|
/// Find the nearest view in the specified direction that wants to take focus.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::focus_search_view_int(
  self : BottomNavigationMenuView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] BottomNavigationMenuView::request_child_rectangle_on_screen(
  self : BottomNavigationMenuView,
  child : T0,
  rectangle : T1,
  immediate : Bool,
) -> Bool {
  self
  .as_view_group()
  .request_child_rectangle_on_screen(child, rectangle, immediate)
}

///|
/// Called when a child view has changed whether or not it is tracking transient state.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childHasTransientStateChanged(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::child_has_transient_state_changed(
  self : BottomNavigationMenuView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn BottomNavigationMenuView::has_transient_state(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::dispatch_unhandled_move(
  self : BottomNavigationMenuView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::clear_child_focus(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn BottomNavigationMenuView::clear_focus(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn BottomNavigationMenuView::focused_child(
  self : BottomNavigationMenuView,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn BottomNavigationMenuView::has_focus(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn BottomNavigationMenuView::find_focus(
  self : BottomNavigationMenuView,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] BottomNavigationMenuView::add_focusables_int(
  self : BottomNavigationMenuView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] BottomNavigationMenuView::add_keyboard_navigation_clusters(
  self : BottomNavigationMenuView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn BottomNavigationMenuView::set_touchscreen_blocks_focus(
  self : BottomNavigationMenuView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn BottomNavigationMenuView::touchscreen_blocks_focus(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] BottomNavigationMenuView::find_views_with_text(
  self : BottomNavigationMenuView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn BottomNavigationMenuView::dispatch_window_focus_changed(
  self : BottomNavigationMenuView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] BottomNavigationMenuView::add_touchables(
  self : BottomNavigationMenuView,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn BottomNavigationMenuView::dispatch_display_hint(
  self : BottomNavigationMenuView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::dispatch_visibility_changed(
  self : BottomNavigationMenuView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn BottomNavigationMenuView::dispatch_window_visibility_changed(
  self : BottomNavigationMenuView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] BottomNavigationMenuView::dispatch_configuration_changed(
  self : BottomNavigationMenuView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::recompute_view_attributes(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::bring_child_to_front(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] BottomNavigationMenuView::dispatch_drag_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn BottomNavigationMenuView::dispatch_window_system_ui_visiblity_changed(
  self : BottomNavigationMenuView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn BottomNavigationMenuView::dispatch_system_ui_visibility_changed(
  self : BottomNavigationMenuView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::dispatch_key_event_pre_ime(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::dispatch_key_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::dispatch_key_shortcut_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_trackball_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_captured_pointer_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn BottomNavigationMenuView::dispatch_pointer_capture_changed(
  self : BottomNavigationMenuView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_resolve_pointer_icon(
  self : BottomNavigationMenuView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_hover_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] BottomNavigationMenuView::add_children_for_accessibility(
  self : BottomNavigationMenuView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_intercept_hover_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_generic_pointer_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_generic_focused_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_touch_event(
  self : BottomNavigationMenuView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn BottomNavigationMenuView::set_motion_event_splitting_enabled(
  self : BottomNavigationMenuView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn BottomNavigationMenuView::is_motion_event_splitting_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn BottomNavigationMenuView::is_transition_group(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn BottomNavigationMenuView::set_transition_group(
  self : BottomNavigationMenuView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn BottomNavigationMenuView::request_disallow_intercept_touch_event(
  self : BottomNavigationMenuView,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_view_group()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_intercept_touch_event(
  self : BottomNavigationMenuView,
  ev : T,
) -> Bool {
  self.as_view_group().on_intercept_touch_event(ev)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::request_focus_int_rect(
  self : BottomNavigationMenuView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Look for a descendant to call `View#requestFocus` on.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onRequestFocusInDescendants(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::on_request_focus_in_descendants(
  self : BottomNavigationMenuView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn BottomNavigationMenuView::restore_default_focus(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn BottomNavigationMenuView::dispatch_start_temporary_detach(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn BottomNavigationMenuView::dispatch_finish_temporary_detach(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::dispatch_provide_structure(
  self : BottomNavigationMenuView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::dispatch_provide_autofill_structure(
  self : BottomNavigationMenuView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getAccessibilityClassName()>
pub fn BottomNavigationMenuView::accessibility_class_name(
  self : BottomNavigationMenuView,
) -> @JavaLang.CharSequence? {
  self.as_view_group().accessibility_class_name()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::notify_subtree_accessibility_state_changed(
  self : BottomNavigationMenuView,
  child : T0,
  source : T1,
  change_type : Int32,
) -> Unit {
  self
  .as_view_group()
  .notify_subtree_accessibility_state_changed(child, source, change_type)
}

///|
/// Subclasses should always call super.onNestedPrePerformAccessibilityAction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPrePerformAccessibilityAction(android.view.View,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] BottomNavigationMenuView::on_nested_pre_perform_accessibility_action(
  self : BottomNavigationMenuView,
  target : T0,
  action : Int32,
  args_ : T2,
) -> Bool {
  self
  .as_view_group()
  .on_nested_pre_perform_accessibility_action(target, action, args_)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::dispatch_save_instance_state(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::dispatch_freeze_self_only(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::dispatch_restore_instance_state(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_restore_instance_state(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::dispatch_thaw_self_only(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn BottomNavigationMenuView::set_children_drawing_cache_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BottomNavigationMenuView::dispatch_draw(
  self : BottomNavigationMenuView,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn BottomNavigationMenuView::overlay(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn BottomNavigationMenuView::get_child_drawing_order(
  self : BottomNavigationMenuView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn BottomNavigationMenuView::get_child_drawing_order_ret_int(
  self : BottomNavigationMenuView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] BottomNavigationMenuView::draw_child(
  self : BottomNavigationMenuView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_view_group().draw_child(canvas, child, drawing_time)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn BottomNavigationMenuView::clip_children(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn BottomNavigationMenuView::set_clip_children(
  self : BottomNavigationMenuView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn BottomNavigationMenuView::set_clip_to_padding(
  self : BottomNavigationMenuView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn BottomNavigationMenuView::clip_to_padding(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn BottomNavigationMenuView::dispatch_set_selected(
  self : BottomNavigationMenuView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn BottomNavigationMenuView::dispatch_set_activated(
  self : BottomNavigationMenuView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn BottomNavigationMenuView::dispatch_set_pressed(
  self : BottomNavigationMenuView,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn BottomNavigationMenuView::dispatch_drawable_hotspot_changed(
  self : BottomNavigationMenuView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn BottomNavigationMenuView::set_static_transformations_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::add_view(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::add_view_int(
  self : BottomNavigationMenuView,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::add_view_int_int(
  self : BottomNavigationMenuView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::add_view_layout_params(
  self : BottomNavigationMenuView,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::add_view_int_layout_params(
  self : BottomNavigationMenuView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().add_view_int_layout_params(child, index, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::update_view_layout(
  self : BottomNavigationMenuView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::check_layout_params(
  self : BottomNavigationMenuView,
  p : T,
) -> Bool {
  self.as_view_group().check_layout_params(p)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] BottomNavigationMenuView::set_on_hierarchy_change_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_view_added(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_view_removed(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onAttachedToWindow()>
pub fn BottomNavigationMenuView::on_attached_to_window(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().on_attached_to_window()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn BottomNavigationMenuView::on_detached_from_window(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().on_detached_from_window()
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::add_view_in_layout(
  self : BottomNavigationMenuView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::add_view_in_layout_bool(
  self : BottomNavigationMenuView,
  child : T0,
  index : Int32,
  params : T2,
  prevent_request_layout : Bool,
) -> Bool {
  self
  .as_view_group()
  .add_view_in_layout_bool(child, index, params, prevent_request_layout)
}

///|
/// Prevents the specified child to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#cleanupLayoutState(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::cleanup_layout_state(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::attach_layout_animation_parameters(
  self : BottomNavigationMenuView,
  child : T0,
  params : T1,
  index : Int32,
  count : Int32,
) -> Unit {
  self
  .as_view_group()
  .attach_layout_animation_parameters(child, params, index, count)
}

///|
/// Note: do not invoke this method from `#draw(android.graphics.Canvas)`, `#onDraw(android.graphics.Canvas)`, `#dispatchDraw(android.graphics.Canvas)` or any related method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeView(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::remove_view(
  self : BottomNavigationMenuView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::remove_view_in_layout(
  self : BottomNavigationMenuView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn BottomNavigationMenuView::remove_views_in_layout(
  self : BottomNavigationMenuView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn BottomNavigationMenuView::remove_view_at(
  self : BottomNavigationMenuView,
  index : Int32,
) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn BottomNavigationMenuView::remove_views(
  self : BottomNavigationMenuView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn BottomNavigationMenuView::remove_all_views(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn BottomNavigationMenuView::remove_all_views_in_layout(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::remove_detached_view(
  self : BottomNavigationMenuView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::attach_view_to_parent(
  self : BottomNavigationMenuView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::detach_view_from_parent(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn BottomNavigationMenuView::detach_view_from_parent_int(
  self : BottomNavigationMenuView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn BottomNavigationMenuView::detach_views_from_parent(
  self : BottomNavigationMenuView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn BottomNavigationMenuView::detach_all_views_from_parent(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::on_descendant_invalidated(
  self : BottomNavigationMenuView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] BottomNavigationMenuView::invalidate_child(
  self : BottomNavigationMenuView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::invalidate_child_in_parent(
  self : BottomNavigationMenuView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] BottomNavigationMenuView::offset_descendant_rect_to_my_coords(
  self : BottomNavigationMenuView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] BottomNavigationMenuView::offset_rect_into_descendant_coords(
  self : BottomNavigationMenuView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_rect_into_descendant_coords(descendant, rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildVisibleRect(android.view.View,%20android.graphics.Rect,%20android.graphics.Point)>
pub fn[
  T0 : @AndroidView.IsView,
  T1 : @AndroidGraphics.IsRect,
  T2 : @AndroidGraphics.IsPoint,
] BottomNavigationMenuView::get_child_visible_rect(
  self : BottomNavigationMenuView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::layout(
  self : BottomNavigationMenuView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view_group().layout(l, t, r, b)
}

///|
/// Indicates whether the view group has the ability to animate its children after the first layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#canAnimate()>
pub fn BottomNavigationMenuView::can_animate(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn BottomNavigationMenuView::start_layout_animation(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn BottomNavigationMenuView::schedule_layout_animation(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn BottomNavigationMenuView::is_animation_cache_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn BottomNavigationMenuView::set_animation_cache_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn BottomNavigationMenuView::is_always_drawn_with_cache_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn BottomNavigationMenuView::set_always_drawn_with_cache_enabled(
  self : BottomNavigationMenuView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn BottomNavigationMenuView::is_children_drawn_with_cache_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn BottomNavigationMenuView::set_children_drawn_with_cache_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn BottomNavigationMenuView::is_children_drawing_order_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn BottomNavigationMenuView::set_children_drawing_order_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn BottomNavigationMenuView::persistent_drawing_cache(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn BottomNavigationMenuView::set_persistent_drawing_cache(
  self : BottomNavigationMenuView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn BottomNavigationMenuView::layout_mode(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn BottomNavigationMenuView::set_layout_mode(
  self : BottomNavigationMenuView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Returns a new set of layout parameters based on the supplied attributes set.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] BottomNavigationMenuView::generate_layout_params(
  self : BottomNavigationMenuView,
  attrs : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view_group().generate_layout_params(attrs)
}

///|
/// Returns a safe set of layout parameters based on the supplied layout params.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::generate_layout_params_layout_params(
  self : BottomNavigationMenuView,
  p : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view_group().generate_layout_params_layout_params(p)
}

///|
/// Returns a set of default layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#generateDefaultLayoutParams()>
pub fn BottomNavigationMenuView::generate_default_layout_params(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view_group().generate_default_layout_params()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn BottomNavigationMenuView::debug(
  self : BottomNavigationMenuView,
  depth : Int32,
) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::index_of_child(
  self : BottomNavigationMenuView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn BottomNavigationMenuView::child_count(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn BottomNavigationMenuView::get_child_at(
  self : BottomNavigationMenuView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn BottomNavigationMenuView::measure_children(
  self : BottomNavigationMenuView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::measure_child(
  self : BottomNavigationMenuView,
  child : T,
  parent_width_measure_spec : Int32,
  parent_height_measure_spec : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child(child, parent_width_measure_spec, parent_height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding and margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildWithMargins(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::measure_child_with_margins(
  self : BottomNavigationMenuView,
  child : T,
  parent_width_measure_spec : Int32,
  width_used : Int32,
  parent_height_measure_spec : Int32,
  height_used : Int32,
) -> Unit {
  self
  .as_view_group()
  .measure_child_with_margins(
    child, parent_width_measure_spec, width_used, parent_height_measure_spec, height_used,
  )
}

///|
/// Removes any pending animations for views that have been removed.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearDisappearingChildren()>
pub fn BottomNavigationMenuView::clear_disappearing_children(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::start_view_transition(
  self : BottomNavigationMenuView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::end_view_transition(
  self : BottomNavigationMenuView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn BottomNavigationMenuView::suppress_layout(
  self : BottomNavigationMenuView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn BottomNavigationMenuView::is_layout_suppressed(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] BottomNavigationMenuView::gather_transparent_region(
  self : BottomNavigationMenuView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::request_transparent_region(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] BottomNavigationMenuView::dispatch_apply_window_insets(
  self : BottomNavigationMenuView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] BottomNavigationMenuView::set_window_insets_animation_callback(
  self : BottomNavigationMenuView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] BottomNavigationMenuView::dispatch_window_insets_animation_prepare(
  self : BottomNavigationMenuView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] BottomNavigationMenuView::dispatch_window_insets_animation_start(
  self : BottomNavigationMenuView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] BottomNavigationMenuView::dispatch_window_insets_animation_progress(
  self : BottomNavigationMenuView,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] BottomNavigationMenuView::dispatch_window_insets_animation_end(
  self : BottomNavigationMenuView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_end(animation)
}

///|
/// Handle the scroll capture search request by checking this view if applicable, then to each child view.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] BottomNavigationMenuView::dispatch_scroll_capture_search(
  self : BottomNavigationMenuView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawableStateChanged()>
pub fn BottomNavigationMenuView::drawable_state_changed(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn BottomNavigationMenuView::jump_drawables_to_current_state(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onCreateDrawableState(int)>
pub fn BottomNavigationMenuView::on_create_drawable_state(
  self : BottomNavigationMenuView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view_group().on_create_drawable_state(extra_space)
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn BottomNavigationMenuView::set_add_states_from_children(
  self : BottomNavigationMenuView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn BottomNavigationMenuView::add_states_from_children(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::child_drawable_state_changed(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Return true if the pressed state should be delayed for children or descendants of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#shouldDelayChildPressedState()>
pub fn BottomNavigationMenuView::should_delay_child_pressed_state(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_group().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::on_start_nested_scroll(
  self : BottomNavigationMenuView,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::on_nested_scroll_accepted(
  self : BottomNavigationMenuView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_stop_nested_scroll(
  self : BottomNavigationMenuView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_nested_scroll(
  self : BottomNavigationMenuView,
  target : T,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
) -> Unit {
  self
  .as_view_group()
  .on_nested_scroll(
    target, dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreScroll(android.view.View,%20int,%20int,%20int[])>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_nested_pre_scroll(
  self : BottomNavigationMenuView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_nested_fling(
  self : BottomNavigationMenuView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_nested_pre_fling(
  self : BottomNavigationMenuView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn BottomNavigationMenuView::nested_scroll_axes(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_group().nested_scroll_axes()
}

///|
/// The implementation calls `#dispatchCreateViewTranslationRequest` for all the child views.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] BottomNavigationMenuView::dispatch_create_view_translation_request(
  self : BottomNavigationMenuView,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2?,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view_group()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findOnBackInvokedDispatcherForChild(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] BottomNavigationMenuView::find_on_back_invoked_dispatcher_for_child(
  self : BottomNavigationMenuView,
  child : T0,
  requester : T1,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self
  .as_view_group()
  .find_on_back_invoked_dispatcher_for_child(child, requester)
}

///|
/// Called when something has changed which has invalidated the layout of a child of this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestLayout()>
pub fn BottomNavigationMenuView::request_layout(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_parent().request_layout()
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn BottomNavigationMenuView::is_layout_requested(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn BottomNavigationMenuView::parent(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::keyboard_navigation_cluster_search(
  self : BottomNavigationMenuView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self
  .as_view_parent()
  .keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// Have the parent populate the specified context menu if it has anything to add (and then recurse on its parent).
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] BottomNavigationMenuView::create_context_menu(
  self : BottomNavigationMenuView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn BottomNavigationMenuView::request_fit_system_windows(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn BottomNavigationMenuView::parent_for_accessibility(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn BottomNavigationMenuView::can_resolve_layout_direction(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn BottomNavigationMenuView::is_layout_direction_resolved(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn BottomNavigationMenuView::layout_direction(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn BottomNavigationMenuView::can_resolve_text_direction(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn BottomNavigationMenuView::is_text_direction_resolved(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn BottomNavigationMenuView::text_direction(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn BottomNavigationMenuView::can_resolve_text_alignment(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn BottomNavigationMenuView::is_text_alignment_resolved(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn BottomNavigationMenuView::text_alignment(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn BottomNavigationMenuView::get_attribute_resolution_stack(
  self : BottomNavigationMenuView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn BottomNavigationMenuView::attribute_source_resource_map(
  self : BottomNavigationMenuView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn BottomNavigationMenuView::explicit_style(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn BottomNavigationMenuView::is_showing_layout_bounds(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] BottomNavigationMenuView::save_attribute_data_for_styleable(
  self : BottomNavigationMenuView,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn BottomNavigationMenuView::to_string_(
  self : BottomNavigationMenuView,
) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn BottomNavigationMenuView::vertical_fading_edge_length(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn BottomNavigationMenuView::set_fading_edge_length(
  self : BottomNavigationMenuView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn BottomNavigationMenuView::clear_pending_credential_request(
  self : BottomNavigationMenuView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] BottomNavigationMenuView::set_pending_credential_request(
  self : BottomNavigationMenuView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn BottomNavigationMenuView::horizontal_fading_edge_length(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn BottomNavigationMenuView::vertical_scrollbar_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn BottomNavigationMenuView::horizontal_scrollbar_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_vertical_scrollbar_thumb_drawable(
  self : BottomNavigationMenuView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_vertical_scrollbar_track_drawable(
  self : BottomNavigationMenuView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_horizontal_scrollbar_thumb_drawable(
  self : BottomNavigationMenuView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_horizontal_scrollbar_track_drawable(
  self : BottomNavigationMenuView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn BottomNavigationMenuView::vertical_scrollbar_thumb_drawable(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn BottomNavigationMenuView::vertical_scrollbar_track_drawable(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn BottomNavigationMenuView::horizontal_scrollbar_thumb_drawable(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn BottomNavigationMenuView::horizontal_scrollbar_track_drawable(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn BottomNavigationMenuView::set_vertical_scrollbar_position(
  self : BottomNavigationMenuView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn BottomNavigationMenuView::vertical_scrollbar_position(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn BottomNavigationMenuView::set_scroll_indicators(
  self : BottomNavigationMenuView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn BottomNavigationMenuView::set_scroll_indicators_int(
  self : BottomNavigationMenuView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn BottomNavigationMenuView::scroll_indicators(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] BottomNavigationMenuView::set_on_scroll_change_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] BottomNavigationMenuView::set_on_focus_change_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] BottomNavigationMenuView::add_on_layout_change_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] BottomNavigationMenuView::remove_on_layout_change_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] BottomNavigationMenuView::add_on_attach_state_change_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] BottomNavigationMenuView::remove_on_attach_state_change_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn BottomNavigationMenuView::on_focus_change_listener(
  self : BottomNavigationMenuView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] BottomNavigationMenuView::set_on_click_listener(
  self : BottomNavigationMenuView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn BottomNavigationMenuView::has_on_click_listeners(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] BottomNavigationMenuView::set_on_long_click_listener(
  self : BottomNavigationMenuView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn BottomNavigationMenuView::has_on_long_click_listeners(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] BottomNavigationMenuView::set_on_context_click_listener(
  self : BottomNavigationMenuView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] BottomNavigationMenuView::set_on_create_context_menu_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn BottomNavigationMenuView::perform_click(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn BottomNavigationMenuView::call_on_click(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn BottomNavigationMenuView::perform_long_click(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn BottomNavigationMenuView::perform_long_click_float_float(
  self : BottomNavigationMenuView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn BottomNavigationMenuView::perform_context_click_float_float(
  self : BottomNavigationMenuView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn BottomNavigationMenuView::perform_context_click(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn BottomNavigationMenuView::show_context_menu(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn BottomNavigationMenuView::show_context_menu_float_float(
  self : BottomNavigationMenuView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] BottomNavigationMenuView::start_action_mode(
  self : BottomNavigationMenuView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] BottomNavigationMenuView::start_action_mode_int(
  self : BottomNavigationMenuView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] BottomNavigationMenuView::set_on_key_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] BottomNavigationMenuView::set_on_touch_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] BottomNavigationMenuView::set_on_generic_motion_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] BottomNavigationMenuView::set_on_hover_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] BottomNavigationMenuView::set_on_drag_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn BottomNavigationMenuView::set_reveal_on_focus_hint(
  self : BottomNavigationMenuView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn BottomNavigationMenuView::reveal_on_focus_hint(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::request_rectangle_on_screen(
  self : BottomNavigationMenuView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::request_rectangle_on_screen_bool(
  self : BottomNavigationMenuView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn BottomNavigationMenuView::has_focusable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn BottomNavigationMenuView::has_explicit_focusable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::on_focus_changed(
  self : BottomNavigationMenuView,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BottomNavigationMenuView::set_accessibility_pane_title(
  self : BottomNavigationMenuView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn BottomNavigationMenuView::accessibility_pane_title(
  self : BottomNavigationMenuView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn BottomNavigationMenuView::send_accessibility_event(
  self : BottomNavigationMenuView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BottomNavigationMenuView::announce_for_accessibility(
  self : BottomNavigationMenuView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::on_provide_structure(
  self : BottomNavigationMenuView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::on_provide_autofill_structure(
  self : BottomNavigationMenuView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::on_provide_content_capture_structure(
  self : BottomNavigationMenuView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::on_provide_virtual_structure(
  self : BottomNavigationMenuView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] BottomNavigationMenuView::on_provide_autofill_virtual_structure(
  self : BottomNavigationMenuView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] BottomNavigationMenuView::set_on_receive_content_listener(
  self : BottomNavigationMenuView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] BottomNavigationMenuView::perform_receive_content(
  self : BottomNavigationMenuView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] BottomNavigationMenuView::on_receive_content(
  self : BottomNavigationMenuView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn BottomNavigationMenuView::receive_content_mime_types(
  self : BottomNavigationMenuView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] BottomNavigationMenuView::autofill_autofill_value(
  self : BottomNavigationMenuView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::autofill(
  self : BottomNavigationMenuView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn BottomNavigationMenuView::autofill_id(
  self : BottomNavigationMenuView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn BottomNavigationMenuView::pending_credential_request(
  self : BottomNavigationMenuView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn BottomNavigationMenuView::pending_credential_callback(
  self : BottomNavigationMenuView,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] BottomNavigationMenuView::set_autofill_id(
  self : BottomNavigationMenuView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn BottomNavigationMenuView::autofill_type(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn BottomNavigationMenuView::autofill_hints(
  self : BottomNavigationMenuView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn BottomNavigationMenuView::autofill_value(
  self : BottomNavigationMenuView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn BottomNavigationMenuView::important_for_autofill(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn BottomNavigationMenuView::set_important_for_autofill(
  self : BottomNavigationMenuView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn BottomNavigationMenuView::is_important_for_autofill(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn BottomNavigationMenuView::set_content_sensitivity(
  self : BottomNavigationMenuView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn BottomNavigationMenuView::content_sensitivity(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn BottomNavigationMenuView::is_content_sensitive(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn BottomNavigationMenuView::important_for_content_capture(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn BottomNavigationMenuView::set_important_for_content_capture(
  self : BottomNavigationMenuView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn BottomNavigationMenuView::is_important_for_content_capture(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] BottomNavigationMenuView::set_content_capture_session(
  self : BottomNavigationMenuView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn BottomNavigationMenuView::content_capture_session(
  self : BottomNavigationMenuView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn BottomNavigationMenuView::is_visible_to_user_for_autofill(
  self : BottomNavigationMenuView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn BottomNavigationMenuView::accessibility_delegate(
  self : BottomNavigationMenuView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] BottomNavigationMenuView::set_accessibility_delegate(
  self : BottomNavigationMenuView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn BottomNavigationMenuView::state_description(
  self : BottomNavigationMenuView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn BottomNavigationMenuView::content_description(
  self : BottomNavigationMenuView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BottomNavigationMenuView::set_state_description(
  self : BottomNavigationMenuView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BottomNavigationMenuView::set_content_description(
  self : BottomNavigationMenuView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn BottomNavigationMenuView::set_accessibility_traversal_before(
  self : BottomNavigationMenuView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn BottomNavigationMenuView::accessibility_traversal_before(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn BottomNavigationMenuView::set_accessibility_traversal_after(
  self : BottomNavigationMenuView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn BottomNavigationMenuView::accessibility_traversal_after(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn BottomNavigationMenuView::label_for(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn BottomNavigationMenuView::set_label_for(
  self : BottomNavigationMenuView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn BottomNavigationMenuView::is_focused(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn BottomNavigationMenuView::is_scroll_container(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn BottomNavigationMenuView::set_scroll_container(
  self : BottomNavigationMenuView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn BottomNavigationMenuView::drawing_cache_quality(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn BottomNavigationMenuView::set_drawing_cache_quality(
  self : BottomNavigationMenuView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn BottomNavigationMenuView::keep_screen_on(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn BottomNavigationMenuView::set_keep_screen_on(
  self : BottomNavigationMenuView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn BottomNavigationMenuView::next_focus_left_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn BottomNavigationMenuView::set_next_focus_left_id(
  self : BottomNavigationMenuView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn BottomNavigationMenuView::next_focus_right_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn BottomNavigationMenuView::set_next_focus_right_id(
  self : BottomNavigationMenuView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn BottomNavigationMenuView::next_focus_up_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn BottomNavigationMenuView::set_next_focus_up_id(
  self : BottomNavigationMenuView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn BottomNavigationMenuView::next_focus_down_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn BottomNavigationMenuView::set_next_focus_down_id(
  self : BottomNavigationMenuView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn BottomNavigationMenuView::next_focus_forward_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn BottomNavigationMenuView::set_next_focus_forward_id(
  self : BottomNavigationMenuView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn BottomNavigationMenuView::next_cluster_forward_id(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn BottomNavigationMenuView::set_next_cluster_forward_id(
  self : BottomNavigationMenuView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn BottomNavigationMenuView::is_shown(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::fit_system_windows(
  self : BottomNavigationMenuView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] BottomNavigationMenuView::on_apply_window_insets(
  self : BottomNavigationMenuView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] BottomNavigationMenuView::set_on_apply_window_insets_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] BottomNavigationMenuView::set_system_gesture_exclusion_rects(
  self : BottomNavigationMenuView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn BottomNavigationMenuView::system_gesture_exclusion_rects(
  self : BottomNavigationMenuView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn BottomNavigationMenuView::set_prefer_keep_clear(
  self : BottomNavigationMenuView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn BottomNavigationMenuView::is_prefer_keep_clear(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] BottomNavigationMenuView::set_prefer_keep_clear_rects(
  self : BottomNavigationMenuView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn BottomNavigationMenuView::prefer_keep_clear_rects(
  self : BottomNavigationMenuView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn BottomNavigationMenuView::set_handwriting_bounds_offsets(
  self : BottomNavigationMenuView,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn BottomNavigationMenuView::handwriting_bounds_offset_left(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn BottomNavigationMenuView::handwriting_bounds_offset_top(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn BottomNavigationMenuView::handwriting_bounds_offset_right(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn BottomNavigationMenuView::handwriting_bounds_offset_bottom(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::set_handwriting_delegator_callback(
  self : BottomNavigationMenuView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn BottomNavigationMenuView::handwriting_delegator_callback(
  self : BottomNavigationMenuView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn BottomNavigationMenuView::set_allowed_handwriting_delegate_package(
  self : BottomNavigationMenuView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn BottomNavigationMenuView::allowed_handwriting_delegate_package_name(
  self : BottomNavigationMenuView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn BottomNavigationMenuView::set_is_handwriting_delegate(
  self : BottomNavigationMenuView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn BottomNavigationMenuView::is_handwriting_delegate(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn BottomNavigationMenuView::set_allowed_handwriting_delegator_package(
  self : BottomNavigationMenuView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn BottomNavigationMenuView::allowed_handwriting_delegator_package_name(
  self : BottomNavigationMenuView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn BottomNavigationMenuView::set_handwriting_delegate_flags(
  self : BottomNavigationMenuView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn BottomNavigationMenuView::handwriting_delegate_flags(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn BottomNavigationMenuView::get_location_in_surface(
  self : BottomNavigationMenuView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn BottomNavigationMenuView::root_window_insets(
  self : BottomNavigationMenuView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn BottomNavigationMenuView::window_insets_controller(
  self : BottomNavigationMenuView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn BottomNavigationMenuView::find_on_back_invoked_dispatcher(
  self : BottomNavigationMenuView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] BottomNavigationMenuView::compute_system_window_insets(
  self : BottomNavigationMenuView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn BottomNavigationMenuView::set_fits_system_windows(
  self : BottomNavigationMenuView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn BottomNavigationMenuView::fits_system_windows(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn BottomNavigationMenuView::request_apply_insets(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn BottomNavigationMenuView::visibility(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn BottomNavigationMenuView::set_visibility(
  self : BottomNavigationMenuView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn BottomNavigationMenuView::is_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn BottomNavigationMenuView::set_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn BottomNavigationMenuView::set_focusable(
  self : BottomNavigationMenuView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn BottomNavigationMenuView::set_focusable_int(
  self : BottomNavigationMenuView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn BottomNavigationMenuView::set_focusable_in_touch_mode(
  self : BottomNavigationMenuView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn BottomNavigationMenuView::set_autofill_hints(
  self : BottomNavigationMenuView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn BottomNavigationMenuView::set_sound_effects_enabled(
  self : BottomNavigationMenuView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn BottomNavigationMenuView::is_sound_effects_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn BottomNavigationMenuView::set_haptic_feedback_enabled(
  self : BottomNavigationMenuView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn BottomNavigationMenuView::is_haptic_feedback_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn BottomNavigationMenuView::set_layout_direction(
  self : BottomNavigationMenuView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn BottomNavigationMenuView::set_has_transient_state(
  self : BottomNavigationMenuView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn BottomNavigationMenuView::is_attached_to_window(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn BottomNavigationMenuView::is_laid_out(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn BottomNavigationMenuView::set_will_not_draw(
  self : BottomNavigationMenuView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn BottomNavigationMenuView::will_not_draw(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn BottomNavigationMenuView::set_will_not_cache_drawing(
  self : BottomNavigationMenuView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn BottomNavigationMenuView::will_not_cache_drawing(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn BottomNavigationMenuView::is_clickable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn BottomNavigationMenuView::set_clickable(
  self : BottomNavigationMenuView,
  clickable : Bool,
) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn BottomNavigationMenuView::set_allow_click_when_disabled(
  self : BottomNavigationMenuView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn BottomNavigationMenuView::is_long_clickable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn BottomNavigationMenuView::set_long_clickable(
  self : BottomNavigationMenuView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn BottomNavigationMenuView::is_context_clickable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn BottomNavigationMenuView::set_context_clickable(
  self : BottomNavigationMenuView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn BottomNavigationMenuView::set_pressed(
  self : BottomNavigationMenuView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn BottomNavigationMenuView::is_pressed(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn BottomNavigationMenuView::is_save_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn BottomNavigationMenuView::set_save_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn BottomNavigationMenuView::filter_touches_when_obscured(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn BottomNavigationMenuView::set_filter_touches_when_obscured(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn BottomNavigationMenuView::is_save_from_parent_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn BottomNavigationMenuView::set_save_from_parent_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn BottomNavigationMenuView::is_focusable(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn BottomNavigationMenuView::focusable(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn BottomNavigationMenuView::is_focusable_in_touch_mode(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn BottomNavigationMenuView::is_screen_reader_focusable(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn BottomNavigationMenuView::set_screen_reader_focusable(
  self : BottomNavigationMenuView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn BottomNavigationMenuView::is_accessibility_heading(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn BottomNavigationMenuView::set_accessibility_heading(
  self : BottomNavigationMenuView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn BottomNavigationMenuView::focus_search(
  self : BottomNavigationMenuView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn BottomNavigationMenuView::is_keyboard_navigation_cluster(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn BottomNavigationMenuView::set_keyboard_navigation_cluster(
  self : BottomNavigationMenuView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn BottomNavigationMenuView::is_focused_by_default(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn BottomNavigationMenuView::set_focused_by_default(
  self : BottomNavigationMenuView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn BottomNavigationMenuView::set_default_focus_highlight_enabled(
  self : BottomNavigationMenuView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn BottomNavigationMenuView::default_focus_highlight_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn BottomNavigationMenuView::get_focusables(
  self : BottomNavigationMenuView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] BottomNavigationMenuView::add_focusables(
  self : BottomNavigationMenuView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn BottomNavigationMenuView::touchables(
  self : BottomNavigationMenuView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn BottomNavigationMenuView::is_accessibility_focused(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn BottomNavigationMenuView::request_focus(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn BottomNavigationMenuView::request_focus_int(
  self : BottomNavigationMenuView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn BottomNavigationMenuView::request_focus_from_touch(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn BottomNavigationMenuView::important_for_accessibility(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn BottomNavigationMenuView::set_accessibility_live_region(
  self : BottomNavigationMenuView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn BottomNavigationMenuView::accessibility_live_region(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn BottomNavigationMenuView::set_important_for_accessibility(
  self : BottomNavigationMenuView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn BottomNavigationMenuView::is_important_for_accessibility(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn BottomNavigationMenuView::is_accessibility_data_sensitive(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn BottomNavigationMenuView::set_accessibility_data_sensitive(
  self : BottomNavigationMenuView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn BottomNavigationMenuView::set_transition_visibility(
  self : BottomNavigationMenuView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BottomNavigationMenuView::dispatch_nested_pre_perform_accessibility_action(
  self : BottomNavigationMenuView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] BottomNavigationMenuView::perform_accessibility_action(
  self : BottomNavigationMenuView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn BottomNavigationMenuView::is_temporarily_detached(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn BottomNavigationMenuView::on_start_temporary_detach(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn BottomNavigationMenuView::on_finish_temporary_detach(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn BottomNavigationMenuView::key_dispatcher_state(
  self : BottomNavigationMenuView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_filter_touch_event_for_security(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::dispatch_generic_motion_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn BottomNavigationMenuView::on_window_focus_changed(
  self : BottomNavigationMenuView,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn BottomNavigationMenuView::has_window_focus(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::on_visibility_changed(
  self : BottomNavigationMenuView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn BottomNavigationMenuView::on_display_hint(
  self : BottomNavigationMenuView,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn BottomNavigationMenuView::on_window_visibility_changed(
  self : BottomNavigationMenuView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn BottomNavigationMenuView::on_visibility_aggregated(
  self : BottomNavigationMenuView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn BottomNavigationMenuView::window_visibility(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_window_visible_display_frame(
  self : BottomNavigationMenuView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] BottomNavigationMenuView::on_configuration_changed(
  self : BottomNavigationMenuView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn BottomNavigationMenuView::is_in_touch_mode(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn BottomNavigationMenuView::context(
  self : BottomNavigationMenuView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_pre_ime(
  self : BottomNavigationMenuView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_down(
  self : BottomNavigationMenuView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_long_press(
  self : BottomNavigationMenuView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_up(
  self : BottomNavigationMenuView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_multiple(
  self : BottomNavigationMenuView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] BottomNavigationMenuView::on_key_shortcut(
  self : BottomNavigationMenuView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn BottomNavigationMenuView::on_check_is_text_editor(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] BottomNavigationMenuView::check_input_connection_proxy(
  self : BottomNavigationMenuView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn BottomNavigationMenuView::context_menu_info(
  self : BottomNavigationMenuView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] BottomNavigationMenuView::on_create_context_menu(
  self : BottomNavigationMenuView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_trackball_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_generic_motion_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_hover_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn BottomNavigationMenuView::is_hovered(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn BottomNavigationMenuView::set_hovered(
  self : BottomNavigationMenuView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn BottomNavigationMenuView::on_hover_changed(
  self : BottomNavigationMenuView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_touch_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_touch_event(event)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn BottomNavigationMenuView::cancel_long_press(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] BottomNavigationMenuView::set_touch_delegate(
  self : BottomNavigationMenuView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn BottomNavigationMenuView::touch_delegate(
  self : BottomNavigationMenuView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::request_unbuffered_dispatch(
  self : BottomNavigationMenuView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn BottomNavigationMenuView::request_unbuffered_dispatch_int(
  self : BottomNavigationMenuView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn BottomNavigationMenuView::bring_to_front(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::on_scroll_changed(
  self : BottomNavigationMenuView,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::on_size_changed(
  self : BottomNavigationMenuView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn BottomNavigationMenuView::set_scroll_x(
  self : BottomNavigationMenuView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn BottomNavigationMenuView::set_scroll_y(
  self : BottomNavigationMenuView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn BottomNavigationMenuView::scroll_x(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn BottomNavigationMenuView::scroll_y(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn BottomNavigationMenuView::width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn BottomNavigationMenuView::height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_drawing_rect(
  self : BottomNavigationMenuView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn BottomNavigationMenuView::measured_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn BottomNavigationMenuView::measured_width_and_state(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn BottomNavigationMenuView::measured_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn BottomNavigationMenuView::measured_height_and_state(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn BottomNavigationMenuView::measured_state(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn BottomNavigationMenuView::matrix(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn BottomNavigationMenuView::camera_distance(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn BottomNavigationMenuView::set_camera_distance(
  self : BottomNavigationMenuView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn BottomNavigationMenuView::rotation(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn BottomNavigationMenuView::set_rotation(
  self : BottomNavigationMenuView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn BottomNavigationMenuView::rotation_y(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn BottomNavigationMenuView::set_rotation_y(
  self : BottomNavigationMenuView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn BottomNavigationMenuView::rotation_x(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn BottomNavigationMenuView::set_rotation_x(
  self : BottomNavigationMenuView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn BottomNavigationMenuView::scale_x(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn BottomNavigationMenuView::set_scale_x(
  self : BottomNavigationMenuView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn BottomNavigationMenuView::scale_y(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn BottomNavigationMenuView::set_scale_y(
  self : BottomNavigationMenuView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn BottomNavigationMenuView::pivot_x(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn BottomNavigationMenuView::set_pivot_x(
  self : BottomNavigationMenuView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn BottomNavigationMenuView::pivot_y(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn BottomNavigationMenuView::set_pivot_y(
  self : BottomNavigationMenuView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn BottomNavigationMenuView::is_pivot_set(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn BottomNavigationMenuView::reset_pivot(
  self : BottomNavigationMenuView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn BottomNavigationMenuView::alpha(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn BottomNavigationMenuView::force_has_overlapping_rendering(
  self : BottomNavigationMenuView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn BottomNavigationMenuView::get_has_overlapping_rendering(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn BottomNavigationMenuView::has_overlapping_rendering(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn BottomNavigationMenuView::set_alpha(
  self : BottomNavigationMenuView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn BottomNavigationMenuView::set_transition_alpha(
  self : BottomNavigationMenuView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn BottomNavigationMenuView::transition_alpha(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn BottomNavigationMenuView::set_force_dark_allowed(
  self : BottomNavigationMenuView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn BottomNavigationMenuView::is_force_dark_allowed(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn BottomNavigationMenuView::top(self : BottomNavigationMenuView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn BottomNavigationMenuView::set_top(
  self : BottomNavigationMenuView,
  top : Int32,
) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn BottomNavigationMenuView::bottom(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn BottomNavigationMenuView::is_dirty(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn BottomNavigationMenuView::set_bottom(
  self : BottomNavigationMenuView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn BottomNavigationMenuView::left(self : BottomNavigationMenuView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn BottomNavigationMenuView::set_left(
  self : BottomNavigationMenuView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn BottomNavigationMenuView::right(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn BottomNavigationMenuView::set_right(
  self : BottomNavigationMenuView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn BottomNavigationMenuView::x(self : BottomNavigationMenuView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn BottomNavigationMenuView::set_x(
  self : BottomNavigationMenuView,
  x : Float,
) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn BottomNavigationMenuView::y(self : BottomNavigationMenuView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn BottomNavigationMenuView::set_y(
  self : BottomNavigationMenuView,
  y : Float,
) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn BottomNavigationMenuView::z(self : BottomNavigationMenuView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn BottomNavigationMenuView::set_z(
  self : BottomNavigationMenuView,
  z : Float,
) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn BottomNavigationMenuView::elevation(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn BottomNavigationMenuView::set_elevation(
  self : BottomNavigationMenuView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn BottomNavigationMenuView::translation_x(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn BottomNavigationMenuView::set_translation_x(
  self : BottomNavigationMenuView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn BottomNavigationMenuView::translation_y(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn BottomNavigationMenuView::set_translation_y(
  self : BottomNavigationMenuView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn BottomNavigationMenuView::translation_z(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn BottomNavigationMenuView::set_translation_z(
  self : BottomNavigationMenuView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] BottomNavigationMenuView::set_animation_matrix(
  self : BottomNavigationMenuView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn BottomNavigationMenuView::animation_matrix(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn BottomNavigationMenuView::clip_to_outline(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn BottomNavigationMenuView::set_clip_to_outline(
  self : BottomNavigationMenuView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] BottomNavigationMenuView::set_outline_provider(
  self : BottomNavigationMenuView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn BottomNavigationMenuView::outline_provider(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn BottomNavigationMenuView::invalidate_outline(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn BottomNavigationMenuView::set_outline_spot_shadow_color(
  self : BottomNavigationMenuView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn BottomNavigationMenuView::outline_spot_shadow_color(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn BottomNavigationMenuView::set_outline_ambient_shadow_color(
  self : BottomNavigationMenuView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn BottomNavigationMenuView::outline_ambient_shadow_color(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_hit_rect(
  self : BottomNavigationMenuView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_focused_rect(
  self : BottomNavigationMenuView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] BottomNavigationMenuView::get_global_visible_rect_point(
  self : BottomNavigationMenuView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_global_visible_rect(
  self : BottomNavigationMenuView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_local_visible_rect(
  self : BottomNavigationMenuView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn BottomNavigationMenuView::offset_top_and_bottom(
  self : BottomNavigationMenuView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn BottomNavigationMenuView::offset_left_and_right(
  self : BottomNavigationMenuView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn BottomNavigationMenuView::layout_params(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] BottomNavigationMenuView::set_layout_params(
  self : BottomNavigationMenuView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn BottomNavigationMenuView::scroll_to(
  self : BottomNavigationMenuView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn BottomNavigationMenuView::scroll_by(
  self : BottomNavigationMenuView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn BottomNavigationMenuView::awaken_scroll_bars(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn BottomNavigationMenuView::awaken_scroll_bars_int(
  self : BottomNavigationMenuView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn BottomNavigationMenuView::awaken_scroll_bars_int_bool(
  self : BottomNavigationMenuView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::invalidate_rect(
  self : BottomNavigationMenuView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::invalidate_int_int_int_int(
  self : BottomNavigationMenuView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn BottomNavigationMenuView::invalidate(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn BottomNavigationMenuView::is_opaque(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn BottomNavigationMenuView::handler(
  self : BottomNavigationMenuView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::post(
  self : BottomNavigationMenuView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::post_delayed(
  self : BottomNavigationMenuView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::post_on_animation(
  self : BottomNavigationMenuView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::post_on_animation_delayed(
  self : BottomNavigationMenuView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] BottomNavigationMenuView::remove_callbacks(
  self : BottomNavigationMenuView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn BottomNavigationMenuView::post_invalidate(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::post_invalidate_int_int_int_int(
  self : BottomNavigationMenuView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn BottomNavigationMenuView::post_invalidate_delayed(
  self : BottomNavigationMenuView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::post_invalidate_delayed_int_int_int_int(
  self : BottomNavigationMenuView,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn BottomNavigationMenuView::post_invalidate_on_animation(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::post_invalidate_on_animation_int_int_int_int(
  self : BottomNavigationMenuView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn BottomNavigationMenuView::compute_scroll(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn BottomNavigationMenuView::is_horizontal_fading_edge_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn BottomNavigationMenuView::set_horizontal_fading_edge_enabled(
  self : BottomNavigationMenuView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn BottomNavigationMenuView::is_vertical_fading_edge_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn BottomNavigationMenuView::set_vertical_fading_edge_enabled(
  self : BottomNavigationMenuView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn BottomNavigationMenuView::top_fading_edge_strength(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn BottomNavigationMenuView::bottom_fading_edge_strength(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn BottomNavigationMenuView::left_fading_edge_strength(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn BottomNavigationMenuView::right_fading_edge_strength(
  self : BottomNavigationMenuView,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn BottomNavigationMenuView::is_horizontal_scroll_bar_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn BottomNavigationMenuView::set_horizontal_scroll_bar_enabled(
  self : BottomNavigationMenuView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn BottomNavigationMenuView::is_vertical_scroll_bar_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn BottomNavigationMenuView::set_vertical_scroll_bar_enabled(
  self : BottomNavigationMenuView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn BottomNavigationMenuView::set_scrollbar_fading_enabled(
  self : BottomNavigationMenuView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn BottomNavigationMenuView::is_scrollbar_fading_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn BottomNavigationMenuView::scroll_bar_default_delay_before_fade(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn BottomNavigationMenuView::set_scroll_bar_default_delay_before_fade(
  self : BottomNavigationMenuView,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn BottomNavigationMenuView::scroll_bar_fade_duration(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn BottomNavigationMenuView::set_scroll_bar_fade_duration(
  self : BottomNavigationMenuView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn BottomNavigationMenuView::scroll_bar_size(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn BottomNavigationMenuView::set_scroll_bar_size(
  self : BottomNavigationMenuView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn BottomNavigationMenuView::set_scroll_bar_style(
  self : BottomNavigationMenuView,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn BottomNavigationMenuView::scroll_bar_style(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn BottomNavigationMenuView::compute_horizontal_scroll_range(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn BottomNavigationMenuView::compute_horizontal_scroll_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn BottomNavigationMenuView::compute_horizontal_scroll_extent(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn BottomNavigationMenuView::compute_vertical_scroll_range(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn BottomNavigationMenuView::compute_vertical_scroll_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn BottomNavigationMenuView::compute_vertical_scroll_extent(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn BottomNavigationMenuView::can_scroll_horizontally(
  self : BottomNavigationMenuView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn BottomNavigationMenuView::can_scroll_vertically(
  self : BottomNavigationMenuView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BottomNavigationMenuView::on_draw_scroll_bars(
  self : BottomNavigationMenuView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BottomNavigationMenuView::on_draw(
  self : BottomNavigationMenuView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn BottomNavigationMenuView::on_screen_state_changed(
  self : BottomNavigationMenuView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn BottomNavigationMenuView::on_rtl_properties_changed(
  self : BottomNavigationMenuView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn BottomNavigationMenuView::window_attach_count(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn BottomNavigationMenuView::window_token(
  self : BottomNavigationMenuView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn BottomNavigationMenuView::window_id(
  self : BottomNavigationMenuView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn BottomNavigationMenuView::application_window_token(
  self : BottomNavigationMenuView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn BottomNavigationMenuView::display(
  self : BottomNavigationMenuView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn BottomNavigationMenuView::cancel_pending_input_events(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn BottomNavigationMenuView::on_cancel_pending_input_events(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::save_hierarchy_state(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn BottomNavigationMenuView::on_save_instance_state(
  self : BottomNavigationMenuView,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] BottomNavigationMenuView::restore_hierarchy_state(
  self : BottomNavigationMenuView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] BottomNavigationMenuView::on_restore_instance_state(
  self : BottomNavigationMenuView,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn BottomNavigationMenuView::drawing_time(
  self : BottomNavigationMenuView,
) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn BottomNavigationMenuView::set_duplicate_parent_state_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn BottomNavigationMenuView::is_duplicate_parent_state_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] BottomNavigationMenuView::set_layer_type(
  self : BottomNavigationMenuView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] BottomNavigationMenuView::set_render_effect(
  self : BottomNavigationMenuView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] BottomNavigationMenuView::set_layer_paint(
  self : BottomNavigationMenuView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn BottomNavigationMenuView::layer_type(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn BottomNavigationMenuView::build_layer(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn BottomNavigationMenuView::set_drawing_cache_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn BottomNavigationMenuView::is_drawing_cache_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn BottomNavigationMenuView::drawing_cache(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn BottomNavigationMenuView::get_drawing_cache(
  self : BottomNavigationMenuView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn BottomNavigationMenuView::destroy_drawing_cache(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn BottomNavigationMenuView::set_drawing_cache_background_color(
  self : BottomNavigationMenuView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn BottomNavigationMenuView::drawing_cache_background_color(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn BottomNavigationMenuView::build_drawing_cache(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn BottomNavigationMenuView::build_drawing_cache_bool(
  self : BottomNavigationMenuView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn BottomNavigationMenuView::is_in_edit_mode(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn BottomNavigationMenuView::is_padding_offset_required(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn BottomNavigationMenuView::left_padding_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn BottomNavigationMenuView::right_padding_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn BottomNavigationMenuView::top_padding_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn BottomNavigationMenuView::bottom_padding_offset(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn BottomNavigationMenuView::is_hardware_accelerated(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::set_clip_bounds(
  self : BottomNavigationMenuView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn BottomNavigationMenuView::clip_bounds(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BottomNavigationMenuView::get_clip_bounds(
  self : BottomNavigationMenuView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BottomNavigationMenuView::draw(
  self : BottomNavigationMenuView,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn BottomNavigationMenuView::solid_color(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::set_left_top_right_bottom(
  self : BottomNavigationMenuView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn BottomNavigationMenuView::on_finish_inflate(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn BottomNavigationMenuView::resources(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::invalidate_drawable(
  self : BottomNavigationMenuView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] BottomNavigationMenuView::schedule_drawable(
  self : BottomNavigationMenuView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] BottomNavigationMenuView::unschedule_drawable_runnable(
  self : BottomNavigationMenuView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::unschedule_drawable(
  self : BottomNavigationMenuView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::verify_drawable(
  self : BottomNavigationMenuView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn BottomNavigationMenuView::drawable_hotspot_changed(
  self : BottomNavigationMenuView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn BottomNavigationMenuView::refresh_drawable_state(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn BottomNavigationMenuView::drawable_state(
  self : BottomNavigationMenuView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn BottomNavigationMenuView::set_background_color(
  self : BottomNavigationMenuView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn BottomNavigationMenuView::set_background_resource(
  self : BottomNavigationMenuView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_background(
  self : BottomNavigationMenuView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_background_drawable(
  self : BottomNavigationMenuView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn BottomNavigationMenuView::background(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_background_tint_list(
  self : BottomNavigationMenuView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn BottomNavigationMenuView::background_tint_list(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] BottomNavigationMenuView::set_background_tint_mode(
  self : BottomNavigationMenuView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] BottomNavigationMenuView::set_background_tint_blend_mode(
  self : BottomNavigationMenuView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn BottomNavigationMenuView::background_tint_mode(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn BottomNavigationMenuView::background_tint_blend_mode(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn BottomNavigationMenuView::foreground(
  self : BottomNavigationMenuView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] BottomNavigationMenuView::set_foreground(
  self : BottomNavigationMenuView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn BottomNavigationMenuView::foreground_gravity(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn BottomNavigationMenuView::set_foreground_gravity(
  self : BottomNavigationMenuView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] BottomNavigationMenuView::set_foreground_tint_list(
  self : BottomNavigationMenuView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn BottomNavigationMenuView::foreground_tint_list(
  self : BottomNavigationMenuView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] BottomNavigationMenuView::set_foreground_tint_mode(
  self : BottomNavigationMenuView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] BottomNavigationMenuView::set_foreground_tint_blend_mode(
  self : BottomNavigationMenuView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn BottomNavigationMenuView::foreground_tint_mode(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn BottomNavigationMenuView::foreground_tint_blend_mode(
  self : BottomNavigationMenuView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BottomNavigationMenuView::on_draw_foreground(
  self : BottomNavigationMenuView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::set_padding(
  self : BottomNavigationMenuView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn BottomNavigationMenuView::set_padding_relative(
  self : BottomNavigationMenuView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn BottomNavigationMenuView::source_layout_res_id(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn BottomNavigationMenuView::padding_top(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn BottomNavigationMenuView::padding_bottom(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn BottomNavigationMenuView::padding_left(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn BottomNavigationMenuView::padding_start(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn BottomNavigationMenuView::padding_right(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn BottomNavigationMenuView::padding_end(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn BottomNavigationMenuView::is_padding_relative(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn BottomNavigationMenuView::set_selected(
  self : BottomNavigationMenuView,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn BottomNavigationMenuView::is_selected(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn BottomNavigationMenuView::set_activated(
  self : BottomNavigationMenuView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn BottomNavigationMenuView::is_activated(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn BottomNavigationMenuView::view_tree_observer(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn BottomNavigationMenuView::root_view(
  self : BottomNavigationMenuView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] BottomNavigationMenuView::transform_matrix_to_global(
  self : BottomNavigationMenuView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] BottomNavigationMenuView::transform_matrix_to_local(
  self : BottomNavigationMenuView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn BottomNavigationMenuView::get_location_on_screen(
  self : BottomNavigationMenuView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn BottomNavigationMenuView::get_location_in_window(
  self : BottomNavigationMenuView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn BottomNavigationMenuView::find_view_by_id(
  self : BottomNavigationMenuView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn BottomNavigationMenuView::require_view_by_id(
  self : BottomNavigationMenuView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] BottomNavigationMenuView::find_view_with_tag(
  self : BottomNavigationMenuView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn BottomNavigationMenuView::set_id(
  self : BottomNavigationMenuView,
  id : Int32,
) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn BottomNavigationMenuView::id(self : BottomNavigationMenuView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn BottomNavigationMenuView::unique_drawing_id(
  self : BottomNavigationMenuView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn BottomNavigationMenuView::tag(
  self : BottomNavigationMenuView,
) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BottomNavigationMenuView::set_tag(
  self : BottomNavigationMenuView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn BottomNavigationMenuView::get_tag(
  self : BottomNavigationMenuView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BottomNavigationMenuView::set_tag_int_object(
  self : BottomNavigationMenuView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn BottomNavigationMenuView::baseline(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn BottomNavigationMenuView::is_in_layout(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn BottomNavigationMenuView::force_layout(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn BottomNavigationMenuView::measure(
  self : BottomNavigationMenuView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn BottomNavigationMenuView::set_measured_dimension(
  self : BottomNavigationMenuView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn BottomNavigationMenuView::suggested_minimum_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn BottomNavigationMenuView::suggested_minimum_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn BottomNavigationMenuView::minimum_height(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn BottomNavigationMenuView::set_minimum_height(
  self : BottomNavigationMenuView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn BottomNavigationMenuView::minimum_width(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn BottomNavigationMenuView::set_minimum_width(
  self : BottomNavigationMenuView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn BottomNavigationMenuView::clear_animation(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn BottomNavigationMenuView::on_animation_start(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn BottomNavigationMenuView::on_animation_end(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn BottomNavigationMenuView::on_set_alpha(
  self : BottomNavigationMenuView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn BottomNavigationMenuView::play_sound_effect(
  self : BottomNavigationMenuView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn BottomNavigationMenuView::perform_haptic_feedback(
  self : BottomNavigationMenuView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn BottomNavigationMenuView::perform_haptic_feedback_int(
  self : BottomNavigationMenuView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn BottomNavigationMenuView::set_system_ui_visibility(
  self : BottomNavigationMenuView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn BottomNavigationMenuView::system_ui_visibility(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn BottomNavigationMenuView::window_system_ui_visibility(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn BottomNavigationMenuView::on_window_system_ui_visibility_changed(
  self : BottomNavigationMenuView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] BottomNavigationMenuView::set_on_system_ui_visibility_change_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] BottomNavigationMenuView::start_drag(
  self : BottomNavigationMenuView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] BottomNavigationMenuView::start_drag_and_drop(
  self : BottomNavigationMenuView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn BottomNavigationMenuView::cancel_drag_and_drop(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] BottomNavigationMenuView::update_drag_shadow(
  self : BottomNavigationMenuView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] BottomNavigationMenuView::on_drag_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn BottomNavigationMenuView::over_scroll_by(
  self : BottomNavigationMenuView,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn BottomNavigationMenuView::on_over_scrolled(
  self : BottomNavigationMenuView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn BottomNavigationMenuView::over_scroll_mode(
  self : BottomNavigationMenuView,
) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn BottomNavigationMenuView::set_over_scroll_mode(
  self : BottomNavigationMenuView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn BottomNavigationMenuView::set_nested_scrolling_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn BottomNavigationMenuView::is_nested_scrolling_enabled(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn BottomNavigationMenuView::start_nested_scroll(
  self : BottomNavigationMenuView,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn BottomNavigationMenuView::stop_nested_scroll(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn BottomNavigationMenuView::has_nested_scrolling_parent(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn BottomNavigationMenuView::dispatch_nested_scroll(
  self : BottomNavigationMenuView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn BottomNavigationMenuView::dispatch_nested_pre_scroll(
  self : BottomNavigationMenuView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn BottomNavigationMenuView::dispatch_nested_fling(
  self : BottomNavigationMenuView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn BottomNavigationMenuView::dispatch_nested_pre_fling(
  self : BottomNavigationMenuView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn BottomNavigationMenuView::set_text_direction(
  self : BottomNavigationMenuView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn BottomNavigationMenuView::set_text_alignment(
  self : BottomNavigationMenuView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] BottomNavigationMenuView::set_pointer_icon(
  self : BottomNavigationMenuView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn BottomNavigationMenuView::pointer_icon(
  self : BottomNavigationMenuView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn BottomNavigationMenuView::has_pointer_capture(
  self : BottomNavigationMenuView,
) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn BottomNavigationMenuView::request_pointer_capture(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn BottomNavigationMenuView::release_pointer_capture(
  self : BottomNavigationMenuView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn BottomNavigationMenuView::on_pointer_capture_change(
  self : BottomNavigationMenuView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] BottomNavigationMenuView::on_captured_pointer_event(
  self : BottomNavigationMenuView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] BottomNavigationMenuView::set_on_captured_pointer_listener(
  self : BottomNavigationMenuView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn BottomNavigationMenuView::animate(
  self : BottomNavigationMenuView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn BottomNavigationMenuView::set_transition_name(
  self : BottomNavigationMenuView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn BottomNavigationMenuView::transition_name(
  self : BottomNavigationMenuView,
) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn BottomNavigationMenuView::scroll_capture_hint(
  self : BottomNavigationMenuView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn BottomNavigationMenuView::set_scroll_capture_hint(
  self : BottomNavigationMenuView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] BottomNavigationMenuView::set_scroll_capture_callback(
  self : BottomNavigationMenuView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] BottomNavigationMenuView::on_scroll_capture_search(
  self : BottomNavigationMenuView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BottomNavigationMenuView::set_tooltip_text(
  self : BottomNavigationMenuView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn BottomNavigationMenuView::tooltip_text(
  self : BottomNavigationMenuView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] BottomNavigationMenuView::add_on_unhandled_key_event_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] BottomNavigationMenuView::remove_on_unhandled_key_event_listener(
  self : BottomNavigationMenuView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn BottomNavigationMenuView::set_is_credential(
  self : BottomNavigationMenuView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn BottomNavigationMenuView::is_credential(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn BottomNavigationMenuView::set_auto_handwriting_enabled(
  self : BottomNavigationMenuView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn BottomNavigationMenuView::is_auto_handwriting_enabled(
  self : BottomNavigationMenuView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] BottomNavigationMenuView::on_create_view_translation_request(
  self : BottomNavigationMenuView,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] BottomNavigationMenuView::on_create_virtual_view_translation_requests(
  self : BottomNavigationMenuView,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] BottomNavigationMenuView::set_view_translation_callback(
  self : BottomNavigationMenuView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn BottomNavigationMenuView::clear_view_translation_callback(
  self : BottomNavigationMenuView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn BottomNavigationMenuView::view_translation_response(
  self : BottomNavigationMenuView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] BottomNavigationMenuView::on_view_translation_response(
  self : BottomNavigationMenuView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] BottomNavigationMenuView::on_virtual_view_translation_responses(
  self : BottomNavigationMenuView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] BottomNavigationMenuView::generate_display_hash(
  self : BottomNavigationMenuView,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn BottomNavigationMenuView::root_surface_control(
  self : BottomNavigationMenuView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn BottomNavigationMenuView::set_frame_content_velocity(
  self : BottomNavigationMenuView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn BottomNavigationMenuView::frame_content_velocity(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn BottomNavigationMenuView::set_requested_frame_rate(
  self : BottomNavigationMenuView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn BottomNavigationMenuView::requested_frame_rate(
  self : BottomNavigationMenuView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
