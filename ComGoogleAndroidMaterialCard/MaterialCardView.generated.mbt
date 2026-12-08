///|
/// Provides a Material card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView>
/// java: com.google.android.material.card.MaterialCardView
pub struct MaterialCardView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialCardView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView with fn from_jobject(obj) {
  MaterialCardView(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialCardView with fn static_class_name() {
  Some(b"com/google/android/material/card/MaterialCardView")
}

///|
pub impl Eq for MaterialCardView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialCardView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialCardView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialCardView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialCardView with Eq::{equal, not_equal}

///|
pub extend MaterialCardView with Hash::{hash_combine, hash}

///|
pub extend MaterialCardView with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialCardView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialCardView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialCardView with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialCardView {
  fn as_material_card_view(Self) -> MaterialCardView
}

///|
pub impl IsMaterialCardView for MaterialCardView with fn as_material_card_view(
  self,
) {
  self
}

///|
pub extend MaterialCardView with IsMaterialCardView::{as_material_card_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for MaterialCardView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for MaterialCardView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsView for MaterialCardView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidView.IsViewGroup for MaterialCardView with fn as_view_group(
  self,
) {
  @AndroidView.ViewGroup::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidView.IsViewGroup::{as_view_group}

///|
pub impl @AndroidView.IsViewManager for MaterialCardView with fn as_view_manager(
  self,
) {
  @AndroidView.ViewManager::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidView.IsViewManager::{as_view_manager}

///|
pub impl @AndroidView.IsViewParent for MaterialCardView with fn as_view_parent(
  self,
) {
  @AndroidView.ViewParent::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidView.IsViewParent::{as_view_parent}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for MaterialCardView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl @AndroidWidget.IsCheckable for MaterialCardView with fn as_checkable(
  self,
) {
  @AndroidWidget.Checkable::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidWidget.IsCheckable::{as_checkable}

///|
pub impl @AndroidWidget.IsFrameLayout for MaterialCardView with fn as_frame_layout(
  self,
) {
  @AndroidWidget.FrameLayout::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidWidget.IsFrameLayout::{as_frame_layout}

///|
pub impl @AndroidxCardviewWidget.IsCardView for MaterialCardView with fn as_card_view(
  self,
) {
  @AndroidxCardviewWidget.CardView::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @AndroidxCardviewWidget.IsCardView::{
  as_card_view,
}

///|
pub impl @ComGoogleAndroidMaterialShape.IsShapeable for MaterialCardView with fn as_shapeable(
  self,
) {
  @ComGoogleAndroidMaterialShape.Shapeable::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @ComGoogleAndroidMaterialShape.IsShapeable::{
  as_shapeable,
}

///|
pub impl @JavaLang.IsObject for MaterialCardView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialCardView with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#CHECKED_ICON_GRAVITY_BOTTOM_END>
pub const MaterialCardView_CHECKED_ICON_GRAVITY_BOTTOM_END : Int32 = 8388693

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#CHECKED_ICON_GRAVITY_BOTTOM_START>
pub const MaterialCardView_CHECKED_ICON_GRAVITY_BOTTOM_START : Int32 = 8388691

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#CHECKED_ICON_GRAVITY_TOP_END>
pub const MaterialCardView_CHECKED_ICON_GRAVITY_TOP_END : Int32 = 8388661

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#CHECKED_ICON_GRAVITY_TOP_START>
pub const MaterialCardView_CHECKED_ICON_GRAVITY_TOP_START : Int32 = 8388659

///|
let m_material_card_view__card_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCardBackgroundColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCardBackgroundColor()>
pub fn MaterialCardView::card_background_color(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList {
  let value = m_material_card_view__card_background_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
let m_material_card_view__card_foreground_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCardForegroundColor",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Sets the ripple color for this card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCardForegroundColor()>
pub fn MaterialCardView::card_foreground_color(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList {
  let value = m_material_card_view__card_foreground_color.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.ColorStateList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.ColorStateList::from_jobject(obj)
  }
}

///|
let m_material_card_view__checked_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCheckedIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns this cards's checked icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCheckedIcon()>
pub fn MaterialCardView::checked_icon(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_material_card_view__checked_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_material_card_view__checked_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCheckedIconGravity",
  b"()I", false,
)

///|
/// Gets the checked icon gravity for this card
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCheckedIconGravity()>
pub fn MaterialCardView::checked_icon_gravity(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__checked_icon_gravity.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__checked_icon_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCheckedIconMargin",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCheckedIconMargin()>
pub fn MaterialCardView::checked_icon_margin(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__checked_icon_margin.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__checked_icon_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCheckedIconSize", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCheckedIconSize()>
pub fn MaterialCardView::checked_icon_size(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__checked_icon_size.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__checked_icon_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getCheckedIconTint", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Returns the `android.content.res.ColorStateList` used to tint the checked icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getCheckedIconTint()>
pub fn MaterialCardView::checked_icon_tint(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_material_card_view__checked_icon_tint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_material_card_view__content_padding_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getContentPaddingBottom",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getContentPaddingBottom()>
pub fn MaterialCardView::content_padding_bottom(
  self : MaterialCardView,
) -> Int32 {
  let value = m_material_card_view__content_padding_bottom.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__content_padding_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getContentPaddingLeft",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getContentPaddingLeft()>
pub fn MaterialCardView::content_padding_left(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__content_padding_left.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__content_padding_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getContentPaddingRight",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getContentPaddingRight()>
pub fn MaterialCardView::content_padding_right(
  self : MaterialCardView,
) -> Int32 {
  let value = m_material_card_view__content_padding_right.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__content_padding_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getContentPaddingTop",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getContentPaddingTop()>
pub fn MaterialCardView::content_padding_top(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__content_padding_top.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__is_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"isCheckable", b"()Z", false,
)

///|
/// Returns whether this Card is checkable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#isCheckable()>
pub fn MaterialCardView::is_checkable(self : MaterialCardView) -> Bool {
  let value = m_material_card_view__is_checkable.invoke_bool_0(self.0)
  value
}

///|
let m_material_card_view__is_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"isChecked", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#isChecked()>
pub fn MaterialCardView::is_checked(self : MaterialCardView) -> Bool {
  let value = m_material_card_view__is_checked.invoke_bool_0(self.0)
  value
}

///|
let m_material_card_view__is_dragged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"isDragged", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#isDragged()>
pub fn MaterialCardView::is_dragged(self : MaterialCardView) -> Bool {
  let value = m_material_card_view__is_dragged.invoke_bool_0(self.0)
  value
}

///|
let m_material_card_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#MaterialCardView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MaterialCardView::new(
  context : T,
) -> MaterialCardView {
  let made = m_material_card_view__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MaterialCardView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialCardView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_card_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#MaterialCardView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] MaterialCardView::new_attribute_set(
  context : T0,
  attrs : T1,
) -> MaterialCardView {
  let args = m_material_card_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_material_card_view__new_attribute_set.invoke_new(args)
  m_material_card_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MaterialCardView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialCardView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_card_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#MaterialCardView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] MaterialCardView::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> MaterialCardView {
  let args = m_material_card_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_material_card_view__new_attribute_set_int.invoke_new(args)
  m_material_card_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MaterialCardView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialCardView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_card_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"onAttachedToWindow", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#onAttachedToWindow()>
pub fn MaterialCardView::on_attached_to_window(self : MaterialCardView) -> Unit {
  m_material_card_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_material_card_view__on_create_drawable_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"onCreateDrawableState",
  b"(I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#onCreateDrawableState(int)>
pub fn MaterialCardView::on_create_drawable_state(
  self : MaterialCardView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_material_card_view__on_create_drawable_state.invoke_obj_i32(
    self.0,
    extra_space,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_material_card_view__on_initialize_accessibility_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"onInitializeAccessibilityEvent",
  b"(Landroid/view/accessibility/AccessibilityEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityEvent] MaterialCardView::on_initialize_accessibility_event(
  self : MaterialCardView,
  accessibility_event : T,
) -> Unit {
  m_material_card_view__on_initialize_accessibility_event.invoke_void_obj(
    self.0,
    accessibility_event.as_accessibility_event().as_jobject(),
  )
}

///|
let m_material_card_view__on_initialize_accessibility_node_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"onInitializeAccessibilityNodeInfo",
  b"(Landroid/view/accessibility/AccessibilityNodeInfo;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo)>
pub fn[T : @AndroidViewAccessibility.IsAccessibilityNodeInfo] MaterialCardView::on_initialize_accessibility_node_info(
  self : MaterialCardView,
  info : T,
) -> Unit {
  m_material_card_view__on_initialize_accessibility_node_info.invoke_void_obj(
    self.0,
    info.as_accessibility_node_info().as_jobject(),
  )
}

///|
let m_material_card_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#onMeasure(int,%20int)>
pub fn MaterialCardView::on_measure(
  self : MaterialCardView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_material_card_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_material_card_view__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getProgress", b"()F", false,
)

///|
/// Returns the interpolation on the Shape Path of the card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getProgress()>
pub fn MaterialCardView::progress(self : MaterialCardView) -> Float {
  let value = m_material_card_view__progress.invoke_f32_0(self.0)
  value
}

///|
let m_material_card_view__radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getRadius", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getRadius()>
pub fn MaterialCardView::radius(self : MaterialCardView) -> Float {
  let value = m_material_card_view__radius.invoke_f32_0(self.0)
  value
}

///|
let m_material_card_view__ripple_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getRippleColor", b"()Landroid/content/res/ColorStateList;",
  false,
)

///|
/// Gets the ripple color for this card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getRippleColor()>
pub fn MaterialCardView::ripple_color(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_material_card_view__ripple_color.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_material_card_view__set_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setBackground", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_background(
  self : MaterialCardView,
  drawable : T,
) -> Unit {
  m_material_card_view__set_background.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_material_card_view__set_background_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setBackgroundDrawable",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_background_drawable(
  self : MaterialCardView,
  drawable : T,
) -> Unit {
  m_material_card_view__set_background_drawable.invoke_void_obj(
    self.0,
    drawable.as_drawable().as_jobject(),
  )
}

///|
let m_material_card_view__set_card_background_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCardBackgroundColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCardBackgroundColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_card_background_color(
  self : MaterialCardView,
  color : T?,
) -> Unit {
  let held0 = match color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_material_card_view__set_card_background_color.invoke_void_obj(self.0, held0)
}

///|
let m_material_card_view__set_card_background_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCardBackgroundColor",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCardBackgroundColor(int)>
pub fn MaterialCardView::set_card_background_color_int(
  self : MaterialCardView,
  color : Int32,
) -> Unit {
  m_material_card_view__set_card_background_color_int.invoke_void_i32(
    self.0,
    color,
  )
}

///|
let m_material_card_view__set_card_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCardElevation", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCardElevation(float)>
pub fn MaterialCardView::set_card_elevation(
  self : MaterialCardView,
  elevation : Float,
) -> Unit {
  m_material_card_view__set_card_elevation.invoke_void_f32(self.0, elevation)
}

///|
let m_material_card_view__set_card_foreground_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCardForegroundColor",
  b"(Landroid/content/res/ColorStateList;)V", false,
)

///|
/// Sets the foreground color for this card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCardForegroundColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_card_foreground_color(
  self : MaterialCardView,
  foreground_color : T?,
) -> Unit {
  let held0 = match foreground_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_material_card_view__set_card_foreground_color.invoke_void_obj(self.0, held0)
}

///|
let m_material_card_view__set_checkable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckable", b"(Z)V",
  false,
)

///|
/// Sets whether this Card is checkable.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckable(boolean)>
pub fn MaterialCardView::set_checkable(
  self : MaterialCardView,
  checkable : Bool,
) -> Unit {
  m_material_card_view__set_checkable.invoke_void_bool(self.0, checkable)
}

///|
let m_material_card_view__set_checked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setChecked", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setChecked(boolean)>
pub fn MaterialCardView::set_checked(
  self : MaterialCardView,
  checked : Bool,
) -> Unit {
  m_material_card_view__set_checked.invoke_void_bool(self.0, checked)
}

///|
let m_material_card_view__set_checked_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIcon", b"(Landroid/graphics/drawable/Drawable;)V",
  false,
)

///|
/// Sets this card's checked icon.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_checked_icon(
  self : MaterialCardView,
  checked_icon : T?,
) -> Unit {
  let held0 = match checked_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  m_material_card_view__set_checked_icon.invoke_void_obj(self.0, held0)
}

///|
let m_material_card_view__set_checked_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconGravity",
  b"(I)V", false,
)

///|
/// Sets the checked icon gravity for this card
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconGravity(int)>
pub fn MaterialCardView::set_checked_icon_gravity(
  self : MaterialCardView,
  checked_icon_gravity : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_gravity.invoke_void_i32(
    self.0,
    checked_icon_gravity,
  )
}

///|
let m_material_card_view__set_checked_icon_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconMargin",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconMargin(int)>
pub fn MaterialCardView::set_checked_icon_margin(
  self : MaterialCardView,
  checked_icon_margin : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_margin.invoke_void_i32(
    self.0,
    checked_icon_margin,
  )
}

///|
let m_material_card_view__set_checked_icon_margin_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconMarginResource",
  b"(I)V", false,
)

///|
/// Sets the margin of the checked icon using a resource id.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconMarginResource(int)>
pub fn MaterialCardView::set_checked_icon_margin_resource(
  self : MaterialCardView,
  checked_icon_margin_res_id : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_margin_resource.invoke_void_i32(
    self.0,
    checked_icon_margin_res_id,
  )
}

///|
let m_material_card_view__set_checked_icon_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconResource",
  b"(I)V", false,
)

///|
/// Sets this card's checked icon using a resource id.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconResource(int)>
pub fn MaterialCardView::set_checked_icon_resource(
  self : MaterialCardView,
  id : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_resource.invoke_void_i32(self.0, id)
}

///|
let m_material_card_view__set_checked_icon_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconSize", b"(I)V",
  false,
)

///|
/// Sets the size of the checked icon
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconSize(int)>
pub fn MaterialCardView::set_checked_icon_size(
  self : MaterialCardView,
  checked_icon_size : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_size.invoke_void_i32(
    self.0,
    checked_icon_size,
  )
}

///|
let m_material_card_view__set_checked_icon_size_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconSizeResource",
  b"(I)V", false,
)

///|
/// Sets the size of the checked icon using a resource id.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconSizeResource(int)>
pub fn MaterialCardView::set_checked_icon_size_resource(
  self : MaterialCardView,
  checked_icon_size_res_id : Int32,
) -> Unit {
  m_material_card_view__set_checked_icon_size_resource.invoke_void_i32(
    self.0,
    checked_icon_size_res_id,
  )
}

///|
let m_material_card_view__set_checked_icon_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setCheckedIconTint", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets this checked icon color tint using the specified android.content.res.ColorStateList}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setCheckedIconTint(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_checked_icon_tint(
  self : MaterialCardView,
  checked_icon_tint : T?,
) -> Unit {
  let held0 = match checked_icon_tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_material_card_view__set_checked_icon_tint.invoke_void_obj(self.0, held0)
}

///|
let m_material_card_view__set_clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setClickable", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setClickable(boolean)>
pub fn MaterialCardView::set_clickable(
  self : MaterialCardView,
  clickable : Bool,
) -> Unit {
  m_material_card_view__set_clickable.invoke_void_bool(self.0, clickable)
}

///|
let m_material_card_view__set_content_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setContentPadding", b"(IIII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setContentPadding(int,%20int,%20int,%20int)>
pub fn MaterialCardView::set_content_padding(
  self : MaterialCardView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_material_card_view__set_content_padding.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
let m_material_card_view__set_dragged : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setDragged", b"(Z)V", false,
)

///|
/// Call this when the Card is being dragged to apply the right color and elevation changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setDragged(boolean)>
pub fn MaterialCardView::set_dragged(
  self : MaterialCardView,
  dragged : Bool,
) -> Unit {
  m_material_card_view__set_dragged.invoke_void_bool(self.0, dragged)
}

///|
let m_material_card_view__set_max_card_elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setMaxCardElevation", b"(F)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setMaxCardElevation(float)>
pub fn MaterialCardView::set_max_card_elevation(
  self : MaterialCardView,
  max_card_elevation : Float,
) -> Unit {
  m_material_card_view__set_max_card_elevation.invoke_void_f32(
    self.0,
    max_card_elevation,
  )
}

///|
let m_material_card_view__set_on_checked_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setOnCheckedChangeListener",
  b"(Lcom/google/android/material/card/MaterialCardView$OnCheckedChangeListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the checked state of this Card changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setOnCheckedChangeListener(com.google.android.material.card.MaterialCardView.OnCheckedChangeListener)>
pub fn[T : IsMaterialCardView_OnCheckedChangeListener] MaterialCardView::set_on_checked_change_listener(
  self : MaterialCardView,
  listener : T?,
) -> Unit {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj.as_material_card_view_on_checked_change_listener().as_jobject()
  }
  m_material_card_view__set_on_checked_change_listener.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_material_card_view__set_prevent_corner_overlap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setPreventCornerOverlap",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setPreventCornerOverlap(boolean)>
pub fn MaterialCardView::set_prevent_corner_overlap(
  self : MaterialCardView,
  prevent_corner_overlap : Bool,
) -> Unit {
  m_material_card_view__set_prevent_corner_overlap.invoke_void_bool(
    self.0,
    prevent_corner_overlap,
  )
}

///|
let m_material_card_view__set_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setProgress", b"(F)V",
  false,
)

///|
/// Sets the interpolation on the Shape Path of the card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setProgress(float)>
pub fn MaterialCardView::set_progress(
  self : MaterialCardView,
  progress : Float,
) -> Unit {
  m_material_card_view__set_progress.invoke_void_f32(self.0, progress)
}

///|
let m_material_card_view__set_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setRadius", b"(F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setRadius(float)>
pub fn MaterialCardView::set_radius(
  self : MaterialCardView,
  radius : Float,
) -> Unit {
  m_material_card_view__set_radius.invoke_void_f32(self.0, radius)
}

///|
let m_material_card_view__set_ripple_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setRippleColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the ripple color for this card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setRippleColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_ripple_color(
  self : MaterialCardView,
  ripple_color : T?,
) -> Unit {
  let held0 = match ripple_color {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  m_material_card_view__set_ripple_color.invoke_void_obj(self.0, held0)
}

///|
let m_material_card_view__set_ripple_color_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setRippleColorResource",
  b"(I)V", false,
)

///|
/// Sets the ripple color resource for this card.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setRippleColorResource(int)>
pub fn MaterialCardView::set_ripple_color_resource(
  self : MaterialCardView,
  ripple_color_resource_id : Int32,
) -> Unit {
  m_material_card_view__set_ripple_color_resource.invoke_void_i32(
    self.0,
    ripple_color_resource_id,
  )
}

///|
let m_material_card_view__set_shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setShapeAppearanceModel",
  b"(Lcom/google/android/material/shape/ShapeAppearanceModel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setShapeAppearanceModel(com.google.android.material.shape.ShapeAppearanceModel)>
pub fn[T : @ComGoogleAndroidMaterialShape.IsShapeAppearanceModel] MaterialCardView::set_shape_appearance_model(
  self : MaterialCardView,
  shape_appearance_model : T,
) -> Unit {
  m_material_card_view__set_shape_appearance_model.invoke_void_obj(
    self.0,
    shape_appearance_model.as_shape_appearance_model().as_jobject(),
  )
}

///|
let m_material_card_view__set_stroke_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setStrokeColor", b"(Landroid/content/res/ColorStateList;)V",
  false,
)

///|
/// Sets the stroke color of this card view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setStrokeColor(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_stroke_color(
  self : MaterialCardView,
  stroke_color : T,
) -> Unit {
  m_material_card_view__set_stroke_color.invoke_void_obj(
    self.0,
    stroke_color.as_color_state_list().as_jobject(),
  )
}

///|
let m_material_card_view__set_stroke_color_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setStrokeColor", b"(I)V",
  false,
)

///|
/// Sets the stroke color of this card view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setStrokeColor(int)>
pub fn MaterialCardView::set_stroke_color_int(
  self : MaterialCardView,
  stroke_color : Int32,
) -> Unit {
  m_material_card_view__set_stroke_color_int.invoke_void_i32(
    self.0,
    stroke_color,
  )
}

///|
let m_material_card_view__set_stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setStrokeWidth", b"(I)V",
  false,
)

///|
/// Sets the stroke width of this card view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setStrokeWidth(int)>
pub fn MaterialCardView::set_stroke_width(
  self : MaterialCardView,
  stroke_width : Int32,
) -> Unit {
  m_material_card_view__set_stroke_width.invoke_void_i32(self.0, stroke_width)
}

///|
let m_material_card_view__set_use_compat_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"setUseCompatPadding", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#setUseCompatPadding(boolean)>
pub fn MaterialCardView::set_use_compat_padding(
  self : MaterialCardView,
  use_compat_padding : Bool,
) -> Unit {
  m_material_card_view__set_use_compat_padding.invoke_void_bool(
    self.0,
    use_compat_padding,
  )
}

///|
let m_material_card_view__shape_appearance_model : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getShapeAppearanceModel",
  b"()Lcom/google/android/material/shape/ShapeAppearanceModel;", false,
)

///|
/// Due to limitations in the current implementation, if you modify the returned object call `#setShapeAppearanceModel(ShapeAppearanceModel)` again with the modified value to propagate
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getShapeAppearanceModel()>
pub fn MaterialCardView::shape_appearance_model(
  self : MaterialCardView,
) -> @ComGoogleAndroidMaterialShape.ShapeAppearanceModel {
  let value = m_material_card_view__shape_appearance_model.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @ComGoogleAndroidMaterialShape.ShapeAppearanceModel::from_jobject(obj)
  }
}

///|
let m_material_card_view__stroke_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getStrokeColor", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getStrokeColor()>
pub fn MaterialCardView::stroke_color(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__stroke_color.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__stroke_color_state_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getStrokeColorStateList",
  b"()Landroid/content/res/ColorStateList;", false,
)

///|
/// Returns the stroke ColorStateList of this card view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getStrokeColorStateList()>
pub fn MaterialCardView::stroke_color_state_list(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_material_card_view__stroke_color_state_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_material_card_view__stroke_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"getStrokeWidth", b"()I",
  false,
)

///|
/// Returns the stroke width of this card view.
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#getStrokeWidth()>
pub fn MaterialCardView::stroke_width(self : MaterialCardView) -> Int32 {
  let value = m_material_card_view__stroke_width.invoke_i32_0(self.0)
  value
}

///|
let m_material_card_view__toggle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/card/MaterialCardView", b"toggle", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/card/MaterialCardView#toggle()>
pub fn MaterialCardView::toggle(self : MaterialCardView) -> Unit {
  m_material_card_view__toggle.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialCardView::cast(
  obj : T,
) -> MaterialCardView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setForegroundGravity(int)>
pub fn MaterialCardView::set_foreground_gravity(
  self : MaterialCardView,
  foreground_gravity : Int32,
) -> Unit {
  self.as_frame_layout().set_foreground_gravity(foreground_gravity)
}

///|
/// Returns a set of layout parameters with a width of `android.view.ViewGroup.LayoutParams#MATCH_PARENT`, and a height of `android.view.ViewGroup.LayoutParams#MATCH_PARENT`.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateDefaultLayoutParams()>
pub fn MaterialCardView::generate_default_layout_params(
  self : MaterialCardView,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  self.as_frame_layout().generate_default_layout_params()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn MaterialCardView::on_layout(
  self : MaterialCardView,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_frame_layout().on_layout(changed, left, top, right, bottom)
}

///|
/// Sets whether to consider all children, or just those in the VISIBLE or INVISIBLE state, when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#setMeasureAllChildren(boolean)>
pub fn MaterialCardView::set_measure_all_children(
  self : MaterialCardView,
  measure_all : Bool,
) -> Unit {
  self.as_frame_layout().set_measure_all_children(measure_all)
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getConsiderGoneChildrenWhenMeasuring()>
pub fn MaterialCardView::consider_gone_children_when_measuring(
  self : MaterialCardView,
) -> Bool {
  self.as_frame_layout().consider_gone_children_when_measuring()
}

///|
/// Determines whether all children, or just those in the VISIBLE or INVISIBLE state, are considered when measuring.
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getMeasureAllChildren()>
pub fn MaterialCardView::measure_all_children(self : MaterialCardView) -> Bool {
  self.as_frame_layout().measure_all_children()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateLayoutParams(android.util.AttributeSet)>
pub fn[T : @AndroidUtil.IsAttributeSet] MaterialCardView::generate_layout_params(
  self : MaterialCardView,
  attrs : T,
) -> @AndroidWidget.FrameLayout_LayoutParams? {
  self.as_frame_layout().generate_layout_params(attrs)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#shouldDelayChildPressedState()>
pub fn MaterialCardView::should_delay_child_pressed_state(
  self : MaterialCardView,
) -> Bool {
  self.as_frame_layout().should_delay_child_pressed_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#checkLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::check_layout_params(
  self : MaterialCardView,
  p : T,
) -> Bool {
  self.as_frame_layout().check_layout_params(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#generateLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::generate_layout_params_layout_params(
  self : MaterialCardView,
  lp : T,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_frame_layout().generate_layout_params_layout_params(lp)
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/FrameLayout#getAccessibilityClassName()>
pub fn MaterialCardView::accessibility_class_name(
  self : MaterialCardView,
) -> @JavaLang.CharSequence? {
  self.as_frame_layout().accessibility_class_name()
}

///|
/// Gets the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getDescendantFocusability()>
pub fn MaterialCardView::descendant_focusability(
  self : MaterialCardView,
) -> Int32 {
  self.as_view_group().descendant_focusability()
}

///|
/// Set the descendant focusability of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setDescendantFocusability(int)>
pub fn MaterialCardView::set_descendant_focusability(
  self : MaterialCardView,
  focusability : Int32,
) -> Unit {
  self.as_view_group().set_descendant_focusability(focusability)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildFocus(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::request_child_focus(
  self : MaterialCardView,
  child : T0,
  focused : T1,
) -> Unit {
  self.as_view_group().request_child_focus(child, focused)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#focusableViewAvailable(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::focusable_view_available(
  self : MaterialCardView,
  v : T,
) -> Unit {
  self.as_view_group().focusable_view_available(v)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::show_context_menu_for_child(
  self : MaterialCardView,
  original_view : T,
) -> Bool {
  self.as_view_group().show_context_menu_for_child(original_view)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#showContextMenuForChild(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] MaterialCardView::show_context_menu_for_child_float_float(
  self : MaterialCardView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] MaterialCardView::start_action_mode_for_child(
  self : MaterialCardView,
  original_view : T0,
  callback : T1,
) -> @AndroidView.ActionMode? {
  self.as_view_group().start_action_mode_for_child(original_view, callback)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startActionModeForChild(android.view.View,%20android.view.ActionMode.Callback,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsActionMode_Callback] MaterialCardView::start_action_mode_for_child_int(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::focus_search_view_int(
  self : MaterialCardView,
  focused : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view_group().focus_search_view_int(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestChildRectangleOnScreen(android.view.View,%20android.graphics.Rect,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] MaterialCardView::request_child_rectangle_on_screen(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::child_has_transient_state_changed(
  self : MaterialCardView,
  child : T,
  child_has_transient_state : Bool,
) -> Unit {
  self
  .as_view_group()
  .child_has_transient_state_changed(child, child_has_transient_state)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasTransientState()>
pub fn MaterialCardView::has_transient_state(self : MaterialCardView) -> Bool {
  self.as_view_group().has_transient_state()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::dispatch_unhandled_move(
  self : MaterialCardView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view_group().dispatch_unhandled_move(focused, direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearChildFocus(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::clear_child_focus(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().clear_child_focus(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#clearFocus()>
pub fn MaterialCardView::clear_focus(self : MaterialCardView) -> Unit {
  self.as_view_group().clear_focus()
}

///|
/// Returns the focused child of this view, if any.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getFocusedChild()>
pub fn MaterialCardView::focused_child(
  self : MaterialCardView,
) -> @AndroidView.View? {
  self.as_view_group().focused_child()
}

///|
/// Returns true if this view has or contains focus
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#hasFocus()>
pub fn MaterialCardView::has_focus(self : MaterialCardView) -> Bool {
  self.as_view_group().has_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findFocus()>
pub fn MaterialCardView::find_focus(
  self : MaterialCardView,
) -> @AndroidView.View? {
  self.as_view_group().find_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] MaterialCardView::add_focusables_int(
  self : MaterialCardView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view_group().add_focusables_int(views, direction, focusable_mode)
}

///|
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] MaterialCardView::add_keyboard_navigation_clusters(
  self : MaterialCardView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view_group().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Set whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTouchscreenBlocksFocus(boolean)>
pub fn MaterialCardView::set_touchscreen_blocks_focus(
  self : MaterialCardView,
  touchscreen_blocks_focus : Bool,
) -> Unit {
  self.as_view_group().set_touchscreen_blocks_focus(touchscreen_blocks_focus)
}

///|
/// Check whether this ViewGroup should ignore focus requests for itself and its children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getTouchscreenBlocksFocus()>
pub fn MaterialCardView::touchscreen_blocks_focus(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().touchscreen_blocks_focus()
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] MaterialCardView::find_views_with_text(
  self : MaterialCardView,
  out_views : T0,
  text : T1,
  flags : Int32,
) -> Unit {
  self.as_view_group().find_views_with_text(out_views, text, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowFocusChanged(boolean)>
pub fn MaterialCardView::dispatch_window_focus_changed(
  self : MaterialCardView,
  has_focus : Bool,
) -> Unit {
  self.as_view_group().dispatch_window_focus_changed(has_focus)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] MaterialCardView::add_touchables(
  self : MaterialCardView,
  views : T,
) -> Unit {
  self.as_view_group().add_touchables(views)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDisplayHint(int)>
pub fn MaterialCardView::dispatch_display_hint(
  self : MaterialCardView,
  hint : Int32,
) -> Unit {
  self.as_view_group().dispatch_display_hint(hint)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::dispatch_visibility_changed(
  self : MaterialCardView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowVisibilityChanged(int)>
pub fn MaterialCardView::dispatch_window_visibility_changed(
  self : MaterialCardView,
  visibility : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] MaterialCardView::dispatch_configuration_changed(
  self : MaterialCardView,
  new_config : T,
) -> Unit {
  self.as_view_group().dispatch_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#recomputeViewAttributes(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::recompute_view_attributes(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().recompute_view_attributes(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#bringChildToFront(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::bring_child_to_front(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().bring_child_to_front(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] MaterialCardView::dispatch_drag_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_drag_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn MaterialCardView::dispatch_window_system_ui_visiblity_changed(
  self : MaterialCardView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSystemUiVisibilityChanged(int)>
pub fn MaterialCardView::dispatch_system_ui_visibility_changed(
  self : MaterialCardView,
  visible : Int32,
) -> Unit {
  self.as_view_group().dispatch_system_ui_visibility_changed(visible)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::dispatch_key_event_pre_ime(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event_pre_ime(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::dispatch_key_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::dispatch_key_shortcut_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_key_shortcut_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_trackball_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_trackball_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_captured_pointer_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_captured_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchPointerCaptureChanged(boolean)>
pub fn MaterialCardView::dispatch_pointer_capture_changed(
  self : MaterialCardView,
  has_capture : Bool,
) -> Unit {
  self.as_view_group().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_resolve_pointer_icon(
  self : MaterialCardView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view_group().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_hover_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_hover_event(event)
}

///|
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] MaterialCardView::add_children_for_accessibility(
  self : MaterialCardView,
  out_children : T,
) -> Unit {
  self.as_view_group().add_children_for_accessibility(out_children)
}

///|
/// Implement this method to intercept hover events before they are handled by child views.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_intercept_hover_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().on_intercept_hover_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_generic_pointer_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_pointer_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_generic_focused_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view_group().dispatch_generic_focused_event(event)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_touch_event(
  self : MaterialCardView,
  ev : T,
) -> Bool {
  self.as_view_group().dispatch_touch_event(ev)
}

///|
/// Enable or disable the splitting of MotionEvents to multiple children during touch event dispatch.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setMotionEventSplittingEnabled(boolean)>
pub fn MaterialCardView::set_motion_event_splitting_enabled(
  self : MaterialCardView,
  split : Bool,
) -> Unit {
  self.as_view_group().set_motion_event_splitting_enabled(split)
}

///|
/// Returns true if MotionEvents dispatched to this ViewGroup can be split to multiple children.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isMotionEventSplittingEnabled()>
pub fn MaterialCardView::is_motion_event_splitting_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().is_motion_event_splitting_enabled()
}

///|
/// Returns true if this ViewGroup should be considered as a single entity for removal when executing an Activity transition.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isTransitionGroup()>
pub fn MaterialCardView::is_transition_group(self : MaterialCardView) -> Bool {
  self.as_view_group().is_transition_group()
}

///|
/// Changes whether or not this ViewGroup should be treated as a single entity during Activity Transitions.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setTransitionGroup(boolean)>
pub fn MaterialCardView::set_transition_group(
  self : MaterialCardView,
  is_transition_group : Bool,
) -> Unit {
  self.as_view_group().set_transition_group(is_transition_group)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestDisallowInterceptTouchEvent(boolean)>
pub fn MaterialCardView::request_disallow_intercept_touch_event(
  self : MaterialCardView,
  disallow_intercept : Bool,
) -> Unit {
  self
  .as_view_group()
  .request_disallow_intercept_touch_event(disallow_intercept)
}

///|
/// Implement this method to intercept all touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onInterceptTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_intercept_touch_event(
  self : MaterialCardView,
  ev : T,
) -> Bool {
  self.as_view_group().on_intercept_touch_event(ev)
}

///|
/// Looks for a view to give focus to respecting the setting specified by `#getDescendantFocusability()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::request_focus_int_rect(
  self : MaterialCardView,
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
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::on_request_focus_in_descendants(
  self : MaterialCardView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self
  .as_view_group()
  .on_request_focus_in_descendants(direction, previously_focused_rect)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#restoreDefaultFocus()>
pub fn MaterialCardView::restore_default_focus(self : MaterialCardView) -> Bool {
  self.as_view_group().restore_default_focus()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchStartTemporaryDetach()>
pub fn MaterialCardView::dispatch_start_temporary_detach(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().dispatch_start_temporary_detach()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFinishTemporaryDetach()>
pub fn MaterialCardView::dispatch_finish_temporary_detach(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().dispatch_finish_temporary_detach()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::dispatch_provide_structure(
  self : MaterialCardView,
  structure : T,
) -> Unit {
  self.as_view_group().dispatch_provide_structure(structure)
}

///|
/// This implementation adds in all child views of the view group, in addition to calling the default `View` implementation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::dispatch_provide_autofill_structure(
  self : MaterialCardView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view_group().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#notifySubtreeAccessibilityStateChanged(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::notify_subtree_accessibility_state_changed(
  self : MaterialCardView,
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
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidOs.IsBundle] MaterialCardView::on_nested_pre_perform_accessibility_action(
  self : MaterialCardView,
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
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::dispatch_save_instance_state(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_save_instance_state(container)
}

///|
/// Perform dispatching of a `#saveHierarchyState(android.util.SparseArray)` freeze()} to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchFreezeSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::dispatch_freeze_self_only(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_freeze_self_only(container)
}

///|
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::dispatch_restore_instance_state(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_restore_instance_state(container)
}

///|
/// Perform dispatching of a `#restoreHierarchyState(android.util.SparseArray)` to only this view, not to its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchThawSelfOnly(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::dispatch_thaw_self_only(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view_group().dispatch_thaw_self_only(container)
}

///|
/// Enables or disables the drawing cache for each child of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingCacheEnabled(boolean)>
pub fn MaterialCardView::set_children_drawing_cache_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_cache_enabled(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] MaterialCardView::dispatch_draw(
  self : MaterialCardView,
  canvas : T,
) -> Unit {
  self.as_view_group().dispatch_draw(canvas)
}

///|
/// Returns the ViewGroupOverlay for this view group, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getOverlay()>
pub fn MaterialCardView::overlay(
  self : MaterialCardView,
) -> @AndroidView.ViewGroupOverlay? {
  self.as_view_group().overlay()
}

///|
/// Converts drawing order position to container position.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int,%20int)>
pub fn MaterialCardView::get_child_drawing_order(
  self : MaterialCardView,
  child_count : Int32,
  drawing_position : Int32,
) -> Int32 {
  self.as_view_group().get_child_drawing_order(child_count, drawing_position)
}

///|
/// Converts drawing order position to container position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildDrawingOrder(int)>
pub fn MaterialCardView::get_child_drawing_order_ret_int(
  self : MaterialCardView,
  drawing_position : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view_group().get_child_drawing_order_ret_int(drawing_position)
}

///|
/// Draw one child of this View Group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#drawChild(android.graphics.Canvas,%20android.view.View,%20long)>
pub fn[T0 : @AndroidGraphics.IsCanvas, T1 : @AndroidView.IsView] MaterialCardView::draw_child(
  self : MaterialCardView,
  canvas : T0,
  child : T1,
  drawing_time : Int64,
) -> Bool {
  self.as_view_group().draw_child(canvas, child, drawing_time)
}

///|
/// Returns whether this group's children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipChildren()>
pub fn MaterialCardView::clip_children(self : MaterialCardView) -> Bool {
  self.as_view_group().clip_children()
}

///|
/// By default, children are clipped to their bounds before drawing.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipChildren(boolean)>
pub fn MaterialCardView::set_clip_children(
  self : MaterialCardView,
  clip_children : Bool,
) -> Unit {
  self.as_view_group().set_clip_children(clip_children)
}

///|
/// Sets whether this ViewGroup will clip its children to its padding and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setClipToPadding(boolean)>
pub fn MaterialCardView::set_clip_to_padding(
  self : MaterialCardView,
  clip_to_padding : Bool,
) -> Unit {
  self.as_view_group().set_clip_to_padding(clip_to_padding)
}

///|
/// Returns whether this ViewGroup will clip its children to its padding, and resize (but not clip) any EdgeEffect to the padded region, if padding is present.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getClipToPadding()>
pub fn MaterialCardView::clip_to_padding(self : MaterialCardView) -> Bool {
  self.as_view_group().clip_to_padding()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetSelected(boolean)>
pub fn MaterialCardView::dispatch_set_selected(
  self : MaterialCardView,
  selected : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_selected(selected)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetActivated(boolean)>
pub fn MaterialCardView::dispatch_set_activated(
  self : MaterialCardView,
  activated : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_activated(activated)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchSetPressed(boolean)>
pub fn MaterialCardView::dispatch_set_pressed(
  self : MaterialCardView,
  pressed : Bool,
) -> Unit {
  self.as_view_group().dispatch_set_pressed(pressed)
}

///|
/// Dispatches drawable hotspot changes to child views that meet at least one of the following criteria: Returns `false` from both `View#isClickable()` and `View#isLongClickable()` Requests
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchDrawableHotspotChanged(float,%20float)>
pub fn MaterialCardView::dispatch_drawable_hotspot_changed(
  self : MaterialCardView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view_group().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// When this property is set to true, this ViewGroup supports static transformations on children; this causes `#getChildStaticTransformation(View, android.view.animation.Transformation)`
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setStaticTransformationsEnabled(boolean)>
pub fn MaterialCardView::set_static_transformations_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_static_transformations_enabled(enabled)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::add_view(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().add_view(child)
}

///|
/// Adds a child view. If no layout parameters are already set on the child, the default parameters for this ViewGroup are set on the child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::add_view_int(
  self : MaterialCardView,
  child : T,
  index : Int32,
) -> Unit {
  self.as_view_group().add_view_int(child, index)
}

///|
/// Adds a child view with this ViewGroup's default layout parameters and the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::add_view_int_int(
  self : MaterialCardView,
  child : T,
  width : Int32,
  height : Int32,
) -> Unit {
  self.as_view_group().add_view_int_int(child, width, height)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::add_view_layout_params(
  self : MaterialCardView,
  child : T0,
  params : T1,
) -> Unit {
  self.as_view_group().add_view_layout_params(child, params)
}

///|
/// Adds a child view with the specified layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addView(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::add_view_int_layout_params(
  self : MaterialCardView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().add_view_int_layout_params(child, index, params)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#updateViewLayout(android.view.View,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::update_view_layout(
  self : MaterialCardView,
  view : T0,
  params : T1,
) -> Unit {
  self.as_view_group().update_view_layout(view, params)
}

///|
/// Register a callback to be invoked when a child is added to or removed from this view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener)>
pub fn[T : @AndroidView.IsViewGroup_OnHierarchyChangeListener] MaterialCardView::set_on_hierarchy_change_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view_group().set_on_hierarchy_change_listener(listener)
}

///|
/// Called when a new child is added to this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewAdded(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_view_added(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_added(child)
}

///|
/// Called when a child view is removed from this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onViewRemoved(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_view_removed(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().on_view_removed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDetachedFromWindow()>
pub fn MaterialCardView::on_detached_from_window(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().on_detached_from_window()
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::add_view_in_layout(
  self : MaterialCardView,
  child : T0,
  index : Int32,
  params : T2,
) -> Bool {
  self.as_view_group().add_view_in_layout(child, index, params)
}

///|
/// Adds a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addViewInLayout(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::add_view_in_layout_bool(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::cleanup_layout_state(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().cleanup_layout_state(child)
}

///|
/// Subclasses should override this method to set layout animation parameters on the supplied child.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachLayoutAnimationParameters(android.view.View,%20android.view.ViewGroup.LayoutParams,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::attach_layout_animation_parameters(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::remove_view(
  self : MaterialCardView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view(view)
}

///|
/// Removes a view during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewInLayout(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::remove_view_in_layout(
  self : MaterialCardView,
  view : T,
) -> Unit {
  self.as_view_group().remove_view_in_layout(view)
}

///|
/// Removes a range of views during layout.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewsInLayout(int,%20int)>
pub fn MaterialCardView::remove_views_in_layout(
  self : MaterialCardView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views_in_layout(start, count)
}

///|
/// Removes the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViewAt(int)>
pub fn MaterialCardView::remove_view_at(
  self : MaterialCardView,
  index : Int32,
) -> Unit {
  self.as_view_group().remove_view_at(index)
}

///|
/// Removes the specified range of views from the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeViews(int,%20int)>
pub fn MaterialCardView::remove_views(
  self : MaterialCardView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().remove_views(start, count)
}

///|
/// Call this method to remove all child views from the ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViews()>
pub fn MaterialCardView::remove_all_views(self : MaterialCardView) -> Unit {
  self.as_view_group().remove_all_views()
}

///|
/// Called by a ViewGroup subclass to remove child views from itself, when it must first know its size on screen before it can calculate how many child views it will render.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeAllViewsInLayout()>
pub fn MaterialCardView::remove_all_views_in_layout(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().remove_all_views_in_layout()
}

///|
/// Finishes the removal of a detached view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#removeDetachedView(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] MaterialCardView::remove_detached_view(
  self : MaterialCardView,
  child : T,
  animate : Bool,
) -> Unit {
  self.as_view_group().remove_detached_view(child, animate)
}

///|
/// Attaches a view to this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#attachViewToParent(android.view.View,%20int,%20android.view.ViewGroup.LayoutParams)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::attach_view_to_parent(
  self : MaterialCardView,
  child : T0,
  index : Int32,
  params : T2,
) -> Unit {
  self.as_view_group().attach_view_to_parent(child, index, params)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::detach_view_from_parent(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().detach_view_from_parent(child)
}

///|
/// Detaches a view from its parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewFromParent(int)>
pub fn MaterialCardView::detach_view_from_parent_int(
  self : MaterialCardView,
  index : Int32,
) -> Unit {
  self.as_view_group().detach_view_from_parent_int(index)
}

///|
/// Detaches a range of views from their parents.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachViewsFromParent(int,%20int)>
pub fn MaterialCardView::detach_views_from_parent(
  self : MaterialCardView,
  start : Int32,
  count : Int32,
) -> Unit {
  self.as_view_group().detach_views_from_parent(start, count)
}

///|
/// Detaches all views from the parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#detachAllViewsFromParent()>
pub fn MaterialCardView::detach_all_views_from_parent(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().detach_all_views_from_parent()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onDescendantInvalidated(android.view.View,%20android.view.View)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::on_descendant_invalidated(
  self : MaterialCardView,
  child : T0,
  target : T1,
) -> Unit {
  self.as_view_group().on_descendant_invalidated(child, target)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChild(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] MaterialCardView::invalidate_child(
  self : MaterialCardView,
  child : T0,
  dirty : T1,
) -> Unit {
  self.as_view_group().invalidate_child(child, dirty)
}

///|
/// Don't call or override this method.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#invalidateChildInParent(int[],%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::invalidate_child_in_parent(
  self : MaterialCardView,
  location : @JniRuntime.JIntArray,
  dirty : T,
) -> @AndroidView.ViewParent? {
  self.as_view_group().invalidate_child_in_parent(location, dirty)
}

///|
/// Offset a rectangle that is in a descendant's coordinate space into our coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetDescendantRectToMyCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] MaterialCardView::offset_descendant_rect_to_my_coords(
  self : MaterialCardView,
  descendant : T0,
  rect : T1,
) -> Unit {
  self.as_view_group().offset_descendant_rect_to_my_coords(descendant, rect)
}

///|
/// Offset a rectangle that is in our coordinate space into an ancestor's coordinate space.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#offsetRectIntoDescendantCoords(android.view.View,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsRect] MaterialCardView::offset_rect_into_descendant_coords(
  self : MaterialCardView,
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
] MaterialCardView::get_child_visible_rect(
  self : MaterialCardView,
  child : T0,
  r : T1,
  offset : T2,
) -> Bool {
  self.as_view_group().get_child_visible_rect(child, r, offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#layout(int,%20int,%20int,%20int)>
pub fn MaterialCardView::layout(
  self : MaterialCardView,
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
pub fn MaterialCardView::can_animate(self : MaterialCardView) -> Bool {
  self.as_view_group().can_animate()
}

///|
/// Runs the layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startLayoutAnimation()>
pub fn MaterialCardView::start_layout_animation(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().start_layout_animation()
}

///|
/// Schedules the layout animation to be played after the next layout pass of this view group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#scheduleLayoutAnimation()>
pub fn MaterialCardView::schedule_layout_animation(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().schedule_layout_animation()
}

///|
/// Indicates whether the children's drawing cache is used during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAnimationCacheEnabled()>
pub fn MaterialCardView::is_animation_cache_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().is_animation_cache_enabled()
}

///|
/// Enables or disables the children's drawing cache during a layout animation.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAnimationCacheEnabled(boolean)>
pub fn MaterialCardView::set_animation_cache_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_animation_cache_enabled(enabled)
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isAlwaysDrawnWithCacheEnabled()>
pub fn MaterialCardView::is_always_drawn_with_cache_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().is_always_drawn_with_cache_enabled()
}

///|
/// Indicates whether this ViewGroup will always try to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAlwaysDrawnWithCacheEnabled(boolean)>
pub fn MaterialCardView::set_always_drawn_with_cache_enabled(
  self : MaterialCardView,
  always : Bool,
) -> Unit {
  self.as_view_group().set_always_drawn_with_cache_enabled(always)
}

///|
/// Indicates whether the ViewGroup is currently drawing its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawnWithCacheEnabled()>
pub fn MaterialCardView::is_children_drawn_with_cache_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().is_children_drawn_with_cache_enabled()
}

///|
/// Tells the ViewGroup to draw its children using their drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawnWithCacheEnabled(boolean)>
pub fn MaterialCardView::set_children_drawn_with_cache_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawn_with_cache_enabled(enabled)
}

///|
/// Indicates whether the ViewGroup is drawing its children in the order defined by `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isChildrenDrawingOrderEnabled()>
pub fn MaterialCardView::is_children_drawing_order_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().is_children_drawing_order_enabled()
}

///|
/// Tells the ViewGroup whether to draw its children in the order defined by the method `#getChildDrawingOrder(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setChildrenDrawingOrderEnabled(boolean)>
pub fn MaterialCardView::set_children_drawing_order_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view_group().set_children_drawing_order_enabled(enabled)
}

///|
/// Returns an integer indicating what types of drawing caches are kept in memory.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getPersistentDrawingCache()>
pub fn MaterialCardView::persistent_drawing_cache(
  self : MaterialCardView,
) -> Int32 {
  self.as_view_group().persistent_drawing_cache()
}

///|
/// Indicates what types of drawing caches should be kept in memory after they have been created.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setPersistentDrawingCache(int)>
pub fn MaterialCardView::set_persistent_drawing_cache(
  self : MaterialCardView,
  drawing_cache_to_keep : Int32,
) -> Unit {
  self.as_view_group().set_persistent_drawing_cache(drawing_cache_to_keep)
}

///|
/// Returns the basis of alignment during layout operations on this ViewGroup: either `#LAYOUT_MODE_CLIP_BOUNDS` or `#LAYOUT_MODE_OPTICAL_BOUNDS`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getLayoutMode()>
pub fn MaterialCardView::layout_mode(self : MaterialCardView) -> Int32 {
  self.as_view_group().layout_mode()
}

///|
/// Sets the basis of alignment during the layout of this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setLayoutMode(int)>
pub fn MaterialCardView::set_layout_mode(
  self : MaterialCardView,
  layout_mode : Int32,
) -> Unit {
  self.as_view_group().set_layout_mode(layout_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#debug(int)>
pub fn MaterialCardView::debug(self : MaterialCardView, depth : Int32) -> Unit {
  self.as_view_group().debug(depth)
}

///|
/// Returns the position in the group of the specified child view.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#indexOfChild(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::index_of_child(
  self : MaterialCardView,
  child : T,
) -> Int32 {
  self.as_view_group().index_of_child(child)
}

///|
/// Returns the number of children in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildCount()>
pub fn MaterialCardView::child_count(self : MaterialCardView) -> Int32 {
  self.as_view_group().child_count()
}

///|
/// Returns the view at the specified position in the group.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getChildAt(int)>
pub fn MaterialCardView::get_child_at(
  self : MaterialCardView,
  index : Int32,
) -> @AndroidView.View? {
  self.as_view_group().get_child_at(index)
}

///|
/// Ask all of the children of this view to measure themselves, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChildren(int,%20int)>
pub fn MaterialCardView::measure_children(
  self : MaterialCardView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view_group().measure_children(width_measure_spec, height_measure_spec)
}

///|
/// Ask one of the children of this view to measure itself, taking into account both the MeasureSpec requirements for this view and its padding.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#measureChild(android.view.View,%20int,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::measure_child(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::measure_child_with_margins(
  self : MaterialCardView,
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
pub fn MaterialCardView::clear_disappearing_children(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().clear_disappearing_children()
}

///|
/// This method tells the ViewGroup that the given View object, which should have this ViewGroup as its parent, should be kept around (re-displayed when the ViewGroup draws its children)
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#startViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::start_view_transition(
  self : MaterialCardView,
  view : T,
) -> Unit {
  self.as_view_group().start_view_transition(view)
}

///|
/// This method should always be called following an earlier call to `#startViewTransition(View)`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#endViewTransition(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::end_view_transition(
  self : MaterialCardView,
  view : T,
) -> Unit {
  self.as_view_group().end_view_transition(view)
}

///|
/// Tells this ViewGroup to suppress all layout() calls until layout suppression is disabled with a later call to suppressLayout(false).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#suppressLayout(boolean)>
pub fn MaterialCardView::suppress_layout(
  self : MaterialCardView,
  suppress : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().suppress_layout(suppress)
}

///|
/// Returns whether layout calls on this container are currently being suppressed, due to an earlier call to `#suppressLayout(boolean)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#isLayoutSuppressed()>
pub fn MaterialCardView::is_layout_suppressed(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view_group().is_layout_suppressed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] MaterialCardView::gather_transparent_region(
  self : MaterialCardView,
  region : T,
) -> Bool {
  self.as_view_group().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#requestTransparentRegion(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::request_transparent_region(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().request_transparent_region(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] MaterialCardView::dispatch_apply_window_insets(
  self : MaterialCardView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view_group().dispatch_apply_window_insets(insets)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] MaterialCardView::set_window_insets_animation_callback(
  self : MaterialCardView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view_group().set_window_insets_animation_callback(callback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] MaterialCardView::dispatch_window_insets_animation_prepare(
  self : MaterialCardView,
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
] MaterialCardView::dispatch_window_insets_animation_start(
  self : MaterialCardView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view_group().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] MaterialCardView::dispatch_window_insets_animation_progress(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsWindowInsetsAnimation] MaterialCardView::dispatch_window_insets_animation_end(
  self : MaterialCardView,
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
] MaterialCardView::dispatch_scroll_capture_search(
  self : MaterialCardView,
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
pub fn MaterialCardView::drawable_state_changed(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().drawable_state_changed()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#jumpDrawablesToCurrentState()>
pub fn MaterialCardView::jump_drawables_to_current_state(
  self : MaterialCardView,
) -> Unit {
  self.as_view_group().jump_drawables_to_current_state()
}

///|
/// Sets whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#setAddStatesFromChildren(boolean)>
pub fn MaterialCardView::set_add_states_from_children(
  self : MaterialCardView,
  adds_states : Bool,
) -> Unit {
  self.as_view_group().set_add_states_from_children(adds_states)
}

///|
/// Returns whether this ViewGroup's drawable states also include its children's drawable states.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#addStatesFromChildren()>
pub fn MaterialCardView::add_states_from_children(
  self : MaterialCardView,
) -> Bool {
  self.as_view_group().add_states_from_children()
}

///|
/// If `#addStatesFromChildren` is true, refreshes this group's drawable state (to include the states from its children).
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#childDrawableStateChanged(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::child_drawable_state_changed(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().child_drawable_state_changed(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStartNestedScroll(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::on_start_nested_scroll(
  self : MaterialCardView,
  child : T0,
  target : T1,
  nested_scroll_axes : Int32,
) -> Bool {
  self.as_view_group().on_start_nested_scroll(child, target, nested_scroll_axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::on_nested_scroll_accepted(
  self : MaterialCardView,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  self.as_view_group().on_nested_scroll_accepted(child, target, axes)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_stop_nested_scroll(
  self : MaterialCardView,
  child : T,
) -> Unit {
  self.as_view_group().on_stop_nested_scroll(child)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedScroll(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_nested_scroll(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsView] MaterialCardView::on_nested_pre_scroll(
  self : MaterialCardView,
  target : T,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view_group().on_nested_pre_scroll(target, dx, dy, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedFling(android.view.View,%20float,%20float,%20boolean)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_nested_fling(
  self : MaterialCardView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view_group().on_nested_fling(target, velocity_x, velocity_y, consumed)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#onNestedPreFling(android.view.View,%20float,%20float)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_nested_pre_fling(
  self : MaterialCardView,
  target : T,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view_group().on_nested_pre_fling(target, velocity_x, velocity_y)
}

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup#getNestedScrollAxes()>
pub fn MaterialCardView::nested_scroll_axes(self : MaterialCardView) -> Int32 {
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
] MaterialCardView::dispatch_create_view_translation_request(
  self : MaterialCardView,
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
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] MaterialCardView::find_on_back_invoked_dispatcher_for_child(
  self : MaterialCardView,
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
pub fn MaterialCardView::request_layout(self : MaterialCardView) -> Unit {
  self.as_view_parent().request_layout()
}

///|
/// Indicates whether layout was requested on this view parent.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutRequested()>
pub fn MaterialCardView::is_layout_requested(self : MaterialCardView) -> Bool {
  self.as_view_parent().is_layout_requested()
}

///|
/// Returns the parent if it exists, or null.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParent()>
pub fn MaterialCardView::parent(
  self : MaterialCardView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent()
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::keyboard_navigation_cluster_search(
  self : MaterialCardView,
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
pub fn[T : @AndroidView.IsContextMenu] MaterialCardView::create_context_menu(
  self : MaterialCardView,
  menu : T,
) -> Unit {
  self.as_view_parent().create_context_menu(menu)
}

///|
/// Ask that a new dispatch of `View#fitSystemWindows(Rect)` View.fitSystemWindows(Rect)} be performed.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#requestFitSystemWindows()>
pub fn MaterialCardView::request_fit_system_windows(
  self : MaterialCardView,
) -> Unit {
  self.as_view_parent().request_fit_system_windows()
}

///|
/// Gets the parent of a given View for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getParentForAccessibility()>
pub fn MaterialCardView::parent_for_accessibility(
  self : MaterialCardView,
) -> @AndroidView.ViewParent? {
  self.as_view_parent().parent_for_accessibility()
}

///|
/// Tells if this view parent can resolve the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveLayoutDirection()>
pub fn MaterialCardView::can_resolve_layout_direction(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().can_resolve_layout_direction()
}

///|
/// Tells if this view parent layout direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isLayoutDirectionResolved()>
pub fn MaterialCardView::is_layout_direction_resolved(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().is_layout_direction_resolved()
}

///|
/// Return this view parent layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getLayoutDirection()>
pub fn MaterialCardView::layout_direction(self : MaterialCardView) -> Int32 {
  self.as_view_parent().layout_direction()
}

///|
/// Tells if this view parent can resolve the text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextDirection()>
pub fn MaterialCardView::can_resolve_text_direction(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().can_resolve_text_direction()
}

///|
/// Tells if this view parent text direction is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextDirectionResolved()>
pub fn MaterialCardView::is_text_direction_resolved(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().is_text_direction_resolved()
}

///|
/// Return this view parent text direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextDirection()>
pub fn MaterialCardView::text_direction(self : MaterialCardView) -> Int32 {
  self.as_view_parent().text_direction()
}

///|
/// Tells if this view parent can resolve the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#canResolveTextAlignment()>
pub fn MaterialCardView::can_resolve_text_alignment(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().can_resolve_text_alignment()
}

///|
/// Tells if this view parent text alignment is resolved.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#isTextAlignmentResolved()>
pub fn MaterialCardView::is_text_alignment_resolved(
  self : MaterialCardView,
) -> Bool {
  self.as_view_parent().is_text_alignment_resolved()
}

///|
/// Return this view parent text alignment.
/// Docs: <https://developer.android.com/reference/android/view/ViewParent#getTextAlignment()>
pub fn MaterialCardView::text_alignment(self : MaterialCardView) -> Int32 {
  self.as_view_parent().text_alignment()
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn MaterialCardView::get_attribute_resolution_stack(
  self : MaterialCardView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn MaterialCardView::attribute_source_resource_map(
  self : MaterialCardView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn MaterialCardView::explicit_style(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn MaterialCardView::is_showing_layout_bounds(
  self : MaterialCardView,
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
] MaterialCardView::save_attribute_data_for_styleable(
  self : MaterialCardView,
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
pub fn MaterialCardView::to_string_(self : MaterialCardView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn MaterialCardView::vertical_fading_edge_length(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn MaterialCardView::set_fading_edge_length(
  self : MaterialCardView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn MaterialCardView::clear_pending_credential_request(
  self : MaterialCardView,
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
] MaterialCardView::set_pending_credential_request(
  self : MaterialCardView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn MaterialCardView::horizontal_fading_edge_length(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn MaterialCardView::vertical_scrollbar_width(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn MaterialCardView::horizontal_scrollbar_height(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_vertical_scrollbar_thumb_drawable(
  self : MaterialCardView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_vertical_scrollbar_track_drawable(
  self : MaterialCardView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_horizontal_scrollbar_thumb_drawable(
  self : MaterialCardView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_horizontal_scrollbar_track_drawable(
  self : MaterialCardView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn MaterialCardView::vertical_scrollbar_thumb_drawable(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn MaterialCardView::vertical_scrollbar_track_drawable(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn MaterialCardView::horizontal_scrollbar_thumb_drawable(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn MaterialCardView::horizontal_scrollbar_track_drawable(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn MaterialCardView::set_vertical_scrollbar_position(
  self : MaterialCardView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn MaterialCardView::vertical_scrollbar_position(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn MaterialCardView::set_scroll_indicators(
  self : MaterialCardView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn MaterialCardView::set_scroll_indicators_int(
  self : MaterialCardView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn MaterialCardView::scroll_indicators(self : MaterialCardView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] MaterialCardView::set_on_scroll_change_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] MaterialCardView::set_on_focus_change_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] MaterialCardView::add_on_layout_change_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] MaterialCardView::remove_on_layout_change_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] MaterialCardView::add_on_attach_state_change_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] MaterialCardView::remove_on_attach_state_change_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn MaterialCardView::on_focus_change_listener(
  self : MaterialCardView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] MaterialCardView::set_on_click_listener(
  self : MaterialCardView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn MaterialCardView::has_on_click_listeners(
  self : MaterialCardView,
) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] MaterialCardView::set_on_long_click_listener(
  self : MaterialCardView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn MaterialCardView::has_on_long_click_listeners(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] MaterialCardView::set_on_context_click_listener(
  self : MaterialCardView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] MaterialCardView::set_on_create_context_menu_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn MaterialCardView::perform_click(self : MaterialCardView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn MaterialCardView::call_on_click(self : MaterialCardView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn MaterialCardView::perform_long_click(self : MaterialCardView) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn MaterialCardView::perform_long_click_float_float(
  self : MaterialCardView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn MaterialCardView::perform_context_click_float_float(
  self : MaterialCardView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn MaterialCardView::perform_context_click(self : MaterialCardView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn MaterialCardView::show_context_menu(self : MaterialCardView) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn MaterialCardView::show_context_menu_float_float(
  self : MaterialCardView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] MaterialCardView::start_action_mode(
  self : MaterialCardView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] MaterialCardView::start_action_mode_int(
  self : MaterialCardView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] MaterialCardView::set_on_key_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] MaterialCardView::set_on_touch_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] MaterialCardView::set_on_generic_motion_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] MaterialCardView::set_on_hover_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] MaterialCardView::set_on_drag_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn MaterialCardView::set_reveal_on_focus_hint(
  self : MaterialCardView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn MaterialCardView::reveal_on_focus_hint(self : MaterialCardView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::request_rectangle_on_screen(
  self : MaterialCardView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::request_rectangle_on_screen_bool(
  self : MaterialCardView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn MaterialCardView::has_focusable(self : MaterialCardView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn MaterialCardView::has_explicit_focusable(
  self : MaterialCardView,
) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Called by the view system when the focus state of this view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::on_focus_changed(
  self : MaterialCardView,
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
pub fn[T : @JavaLang.ToCharSequence] MaterialCardView::set_accessibility_pane_title(
  self : MaterialCardView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn MaterialCardView::accessibility_pane_title(
  self : MaterialCardView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn MaterialCardView::send_accessibility_event(
  self : MaterialCardView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MaterialCardView::announce_for_accessibility(
  self : MaterialCardView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::on_provide_structure(
  self : MaterialCardView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::on_provide_autofill_structure(
  self : MaterialCardView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::on_provide_content_capture_structure(
  self : MaterialCardView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::on_provide_virtual_structure(
  self : MaterialCardView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] MaterialCardView::on_provide_autofill_virtual_structure(
  self : MaterialCardView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] MaterialCardView::set_on_receive_content_listener(
  self : MaterialCardView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] MaterialCardView::perform_receive_content(
  self : MaterialCardView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] MaterialCardView::on_receive_content(
  self : MaterialCardView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn MaterialCardView::receive_content_mime_types(
  self : MaterialCardView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] MaterialCardView::autofill_autofill_value(
  self : MaterialCardView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::autofill(
  self : MaterialCardView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn MaterialCardView::autofill_id(
  self : MaterialCardView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn MaterialCardView::pending_credential_request(
  self : MaterialCardView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn MaterialCardView::pending_credential_callback(
  self : MaterialCardView,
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
pub fn[T : @AndroidViewAutofill.IsAutofillId] MaterialCardView::set_autofill_id(
  self : MaterialCardView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn MaterialCardView::autofill_type(self : MaterialCardView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn MaterialCardView::autofill_hints(
  self : MaterialCardView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn MaterialCardView::autofill_value(
  self : MaterialCardView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn MaterialCardView::important_for_autofill(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn MaterialCardView::set_important_for_autofill(
  self : MaterialCardView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn MaterialCardView::is_important_for_autofill(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn MaterialCardView::set_content_sensitivity(
  self : MaterialCardView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn MaterialCardView::content_sensitivity(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn MaterialCardView::is_content_sensitive(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn MaterialCardView::important_for_content_capture(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn MaterialCardView::set_important_for_content_capture(
  self : MaterialCardView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn MaterialCardView::is_important_for_content_capture(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] MaterialCardView::set_content_capture_session(
  self : MaterialCardView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn MaterialCardView::content_capture_session(
  self : MaterialCardView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn MaterialCardView::is_visible_to_user_for_autofill(
  self : MaterialCardView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn MaterialCardView::accessibility_delegate(
  self : MaterialCardView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] MaterialCardView::set_accessibility_delegate(
  self : MaterialCardView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn MaterialCardView::state_description(
  self : MaterialCardView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn MaterialCardView::content_description(
  self : MaterialCardView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MaterialCardView::set_state_description(
  self : MaterialCardView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] MaterialCardView::set_content_description(
  self : MaterialCardView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn MaterialCardView::set_accessibility_traversal_before(
  self : MaterialCardView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn MaterialCardView::accessibility_traversal_before(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn MaterialCardView::set_accessibility_traversal_after(
  self : MaterialCardView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn MaterialCardView::accessibility_traversal_after(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn MaterialCardView::label_for(self : MaterialCardView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn MaterialCardView::set_label_for(
  self : MaterialCardView,
  id : Int32,
) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn MaterialCardView::is_focused(self : MaterialCardView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn MaterialCardView::is_scroll_container(self : MaterialCardView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn MaterialCardView::set_scroll_container(
  self : MaterialCardView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn MaterialCardView::drawing_cache_quality(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn MaterialCardView::set_drawing_cache_quality(
  self : MaterialCardView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn MaterialCardView::keep_screen_on(self : MaterialCardView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn MaterialCardView::set_keep_screen_on(
  self : MaterialCardView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn MaterialCardView::next_focus_left_id(self : MaterialCardView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn MaterialCardView::set_next_focus_left_id(
  self : MaterialCardView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn MaterialCardView::next_focus_right_id(self : MaterialCardView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn MaterialCardView::set_next_focus_right_id(
  self : MaterialCardView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn MaterialCardView::next_focus_up_id(self : MaterialCardView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn MaterialCardView::set_next_focus_up_id(
  self : MaterialCardView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn MaterialCardView::next_focus_down_id(self : MaterialCardView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn MaterialCardView::set_next_focus_down_id(
  self : MaterialCardView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn MaterialCardView::next_focus_forward_id(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn MaterialCardView::set_next_focus_forward_id(
  self : MaterialCardView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn MaterialCardView::next_cluster_forward_id(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn MaterialCardView::set_next_cluster_forward_id(
  self : MaterialCardView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn MaterialCardView::is_shown(self : MaterialCardView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::fit_system_windows(
  self : MaterialCardView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] MaterialCardView::on_apply_window_insets(
  self : MaterialCardView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] MaterialCardView::set_on_apply_window_insets_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] MaterialCardView::set_system_gesture_exclusion_rects(
  self : MaterialCardView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn MaterialCardView::system_gesture_exclusion_rects(
  self : MaterialCardView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn MaterialCardView::set_prefer_keep_clear(
  self : MaterialCardView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn MaterialCardView::is_prefer_keep_clear(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] MaterialCardView::set_prefer_keep_clear_rects(
  self : MaterialCardView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn MaterialCardView::prefer_keep_clear_rects(
  self : MaterialCardView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn MaterialCardView::set_handwriting_bounds_offsets(
  self : MaterialCardView,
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
pub fn MaterialCardView::handwriting_bounds_offset_left(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn MaterialCardView::handwriting_bounds_offset_top(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn MaterialCardView::handwriting_bounds_offset_right(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn MaterialCardView::handwriting_bounds_offset_bottom(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::set_handwriting_delegator_callback(
  self : MaterialCardView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn MaterialCardView::handwriting_delegator_callback(
  self : MaterialCardView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn MaterialCardView::set_allowed_handwriting_delegate_package(
  self : MaterialCardView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn MaterialCardView::allowed_handwriting_delegate_package_name(
  self : MaterialCardView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn MaterialCardView::set_is_handwriting_delegate(
  self : MaterialCardView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn MaterialCardView::is_handwriting_delegate(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn MaterialCardView::set_allowed_handwriting_delegator_package(
  self : MaterialCardView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn MaterialCardView::allowed_handwriting_delegator_package_name(
  self : MaterialCardView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn MaterialCardView::set_handwriting_delegate_flags(
  self : MaterialCardView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn MaterialCardView::handwriting_delegate_flags(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn MaterialCardView::get_location_in_surface(
  self : MaterialCardView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn MaterialCardView::root_window_insets(
  self : MaterialCardView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn MaterialCardView::window_insets_controller(
  self : MaterialCardView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn MaterialCardView::find_on_back_invoked_dispatcher(
  self : MaterialCardView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] MaterialCardView::compute_system_window_insets(
  self : MaterialCardView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn MaterialCardView::set_fits_system_windows(
  self : MaterialCardView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn MaterialCardView::fits_system_windows(self : MaterialCardView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn MaterialCardView::request_apply_insets(self : MaterialCardView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn MaterialCardView::visibility(self : MaterialCardView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Set the visibility state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setVisibility(int)>
pub fn MaterialCardView::set_visibility(
  self : MaterialCardView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_visibility(visibility)
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn MaterialCardView::is_enabled(self : MaterialCardView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn MaterialCardView::set_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn MaterialCardView::set_focusable(
  self : MaterialCardView,
  focusable : Bool,
) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn MaterialCardView::set_focusable_int(
  self : MaterialCardView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn MaterialCardView::set_focusable_in_touch_mode(
  self : MaterialCardView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn MaterialCardView::set_autofill_hints(
  self : MaterialCardView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn MaterialCardView::set_sound_effects_enabled(
  self : MaterialCardView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn MaterialCardView::is_sound_effects_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn MaterialCardView::set_haptic_feedback_enabled(
  self : MaterialCardView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn MaterialCardView::is_haptic_feedback_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn MaterialCardView::set_layout_direction(
  self : MaterialCardView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn MaterialCardView::set_has_transient_state(
  self : MaterialCardView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn MaterialCardView::is_attached_to_window(self : MaterialCardView) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn MaterialCardView::is_laid_out(self : MaterialCardView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn MaterialCardView::set_will_not_draw(
  self : MaterialCardView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn MaterialCardView::will_not_draw(self : MaterialCardView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn MaterialCardView::set_will_not_cache_drawing(
  self : MaterialCardView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn MaterialCardView::will_not_cache_drawing(
  self : MaterialCardView,
) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn MaterialCardView::is_clickable(self : MaterialCardView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn MaterialCardView::set_allow_click_when_disabled(
  self : MaterialCardView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn MaterialCardView::is_long_clickable(self : MaterialCardView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn MaterialCardView::set_long_clickable(
  self : MaterialCardView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn MaterialCardView::is_context_clickable(self : MaterialCardView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn MaterialCardView::set_context_clickable(
  self : MaterialCardView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn MaterialCardView::set_pressed(
  self : MaterialCardView,
  pressed : Bool,
) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn MaterialCardView::is_pressed(self : MaterialCardView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn MaterialCardView::is_save_enabled(self : MaterialCardView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn MaterialCardView::set_save_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn MaterialCardView::filter_touches_when_obscured(
  self : MaterialCardView,
) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn MaterialCardView::set_filter_touches_when_obscured(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn MaterialCardView::is_save_from_parent_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn MaterialCardView::set_save_from_parent_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn MaterialCardView::is_focusable(self : MaterialCardView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn MaterialCardView::focusable(self : MaterialCardView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn MaterialCardView::is_focusable_in_touch_mode(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn MaterialCardView::is_screen_reader_focusable(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn MaterialCardView::set_screen_reader_focusable(
  self : MaterialCardView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn MaterialCardView::is_accessibility_heading(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn MaterialCardView::set_accessibility_heading(
  self : MaterialCardView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn MaterialCardView::focus_search(
  self : MaterialCardView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn MaterialCardView::is_keyboard_navigation_cluster(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn MaterialCardView::set_keyboard_navigation_cluster(
  self : MaterialCardView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn MaterialCardView::is_focused_by_default(self : MaterialCardView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn MaterialCardView::set_focused_by_default(
  self : MaterialCardView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn MaterialCardView::set_default_focus_highlight_enabled(
  self : MaterialCardView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn MaterialCardView::default_focus_highlight_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn MaterialCardView::get_focusables(
  self : MaterialCardView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] MaterialCardView::add_focusables(
  self : MaterialCardView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn MaterialCardView::touchables(
  self : MaterialCardView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn MaterialCardView::is_accessibility_focused(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn MaterialCardView::request_focus(self : MaterialCardView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn MaterialCardView::request_focus_int(
  self : MaterialCardView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn MaterialCardView::request_focus_from_touch(
  self : MaterialCardView,
) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Gets the mode for determining whether this View is important for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAccessibility()>
pub fn MaterialCardView::important_for_accessibility(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().important_for_accessibility()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn MaterialCardView::set_accessibility_live_region(
  self : MaterialCardView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn MaterialCardView::accessibility_live_region(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn MaterialCardView::set_important_for_accessibility(
  self : MaterialCardView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn MaterialCardView::is_important_for_accessibility(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn MaterialCardView::is_accessibility_data_sensitive(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn MaterialCardView::set_accessibility_data_sensitive(
  self : MaterialCardView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn MaterialCardView::set_transition_visibility(
  self : MaterialCardView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MaterialCardView::dispatch_nested_pre_perform_accessibility_action(
  self : MaterialCardView,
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
pub fn[T : @AndroidOs.IsBundle] MaterialCardView::perform_accessibility_action(
  self : MaterialCardView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn MaterialCardView::is_temporarily_detached(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn MaterialCardView::on_start_temporary_detach(
  self : MaterialCardView,
) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn MaterialCardView::on_finish_temporary_detach(
  self : MaterialCardView,
) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn MaterialCardView::key_dispatcher_state(
  self : MaterialCardView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_filter_touch_event_for_security(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::dispatch_generic_motion_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn MaterialCardView::on_window_focus_changed(
  self : MaterialCardView,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn MaterialCardView::has_window_focus(self : MaterialCardView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] MaterialCardView::on_visibility_changed(
  self : MaterialCardView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn MaterialCardView::on_display_hint(
  self : MaterialCardView,
  hint : Int32,
) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Called when the window containing has change its visibility (between `#GONE`, `#INVISIBLE`, and `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowVisibilityChanged(int)>
pub fn MaterialCardView::on_window_visibility_changed(
  self : MaterialCardView,
  visibility : Int32,
) -> Unit {
  self.as_view().on_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn MaterialCardView::on_visibility_aggregated(
  self : MaterialCardView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn MaterialCardView::window_visibility(self : MaterialCardView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_window_visible_display_frame(
  self : MaterialCardView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] MaterialCardView::on_configuration_changed(
  self : MaterialCardView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn MaterialCardView::is_in_touch_mode(self : MaterialCardView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn MaterialCardView::context(
  self : MaterialCardView,
) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_pre_ime(
  self : MaterialCardView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyDown(int, KeyEvent)` KeyEvent.Callback.onKeyDown()}: perform press of the view when `KeyEvent#KEYCODE_DPAD_CENTER` or `KeyEvent#KEYCODE_ENTER` is
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_down(
  self : MaterialCardView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_down(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_long_press(
  self : MaterialCardView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_up(
  self : MaterialCardView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_multiple(
  self : MaterialCardView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] MaterialCardView::on_key_shortcut(
  self : MaterialCardView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn MaterialCardView::on_check_is_text_editor(
  self : MaterialCardView,
) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] MaterialCardView::check_input_connection_proxy(
  self : MaterialCardView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn MaterialCardView::context_menu_info(
  self : MaterialCardView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] MaterialCardView::on_create_context_menu(
  self : MaterialCardView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle trackball motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_trackball_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_trackball_event(event)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_generic_motion_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_hover_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn MaterialCardView::is_hovered(self : MaterialCardView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn MaterialCardView::set_hovered(
  self : MaterialCardView,
  hovered : Bool,
) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn MaterialCardView::on_hover_changed(
  self : MaterialCardView,
  hovered : Bool,
) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Implement this method to handle touch screen motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_touch_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_touch_event(event)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn MaterialCardView::cancel_long_press(self : MaterialCardView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] MaterialCardView::set_touch_delegate(
  self : MaterialCardView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn MaterialCardView::touch_delegate(
  self : MaterialCardView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::request_unbuffered_dispatch(
  self : MaterialCardView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn MaterialCardView::request_unbuffered_dispatch_int(
  self : MaterialCardView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn MaterialCardView::bring_to_front(self : MaterialCardView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn MaterialCardView::on_scroll_changed(
  self : MaterialCardView,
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
pub fn MaterialCardView::on_size_changed(
  self : MaterialCardView,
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
pub fn MaterialCardView::set_scroll_x(
  self : MaterialCardView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn MaterialCardView::set_scroll_y(
  self : MaterialCardView,
  value : Int32,
) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn MaterialCardView::scroll_x(self : MaterialCardView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn MaterialCardView::scroll_y(self : MaterialCardView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn MaterialCardView::width(self : MaterialCardView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn MaterialCardView::height(self : MaterialCardView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_drawing_rect(
  self : MaterialCardView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn MaterialCardView::measured_width(self : MaterialCardView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn MaterialCardView::measured_width_and_state(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn MaterialCardView::measured_height(self : MaterialCardView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn MaterialCardView::measured_height_and_state(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn MaterialCardView::measured_state(self : MaterialCardView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn MaterialCardView::matrix(
  self : MaterialCardView,
) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn MaterialCardView::camera_distance(self : MaterialCardView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn MaterialCardView::set_camera_distance(
  self : MaterialCardView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn MaterialCardView::rotation(self : MaterialCardView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn MaterialCardView::set_rotation(
  self : MaterialCardView,
  rotation : Float,
) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn MaterialCardView::rotation_y(self : MaterialCardView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn MaterialCardView::set_rotation_y(
  self : MaterialCardView,
  rotation_y : Float,
) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn MaterialCardView::rotation_x(self : MaterialCardView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn MaterialCardView::set_rotation_x(
  self : MaterialCardView,
  rotation_x : Float,
) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn MaterialCardView::scale_x(self : MaterialCardView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn MaterialCardView::set_scale_x(
  self : MaterialCardView,
  scale_x : Float,
) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn MaterialCardView::scale_y(self : MaterialCardView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn MaterialCardView::set_scale_y(
  self : MaterialCardView,
  scale_y : Float,
) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn MaterialCardView::pivot_x(self : MaterialCardView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn MaterialCardView::set_pivot_x(
  self : MaterialCardView,
  pivot_x : Float,
) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn MaterialCardView::pivot_y(self : MaterialCardView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn MaterialCardView::set_pivot_y(
  self : MaterialCardView,
  pivot_y : Float,
) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn MaterialCardView::is_pivot_set(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn MaterialCardView::reset_pivot(
  self : MaterialCardView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn MaterialCardView::alpha(self : MaterialCardView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn MaterialCardView::force_has_overlapping_rendering(
  self : MaterialCardView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn MaterialCardView::get_has_overlapping_rendering(
  self : MaterialCardView,
) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// Returns whether this View has content which overlaps.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOverlappingRendering()>
pub fn MaterialCardView::has_overlapping_rendering(
  self : MaterialCardView,
) -> Bool {
  self.as_view().has_overlapping_rendering()
}

///|
/// Sets the opacity of the view to a value from 0 to 1, where 0 means the view is completely transparent and 1 means the view is completely opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#setAlpha(float)>
pub fn MaterialCardView::set_alpha(
  self : MaterialCardView,
  alpha : Float,
) -> Unit {
  self.as_view().set_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn MaterialCardView::set_transition_alpha(
  self : MaterialCardView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn MaterialCardView::transition_alpha(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn MaterialCardView::set_force_dark_allowed(
  self : MaterialCardView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn MaterialCardView::is_force_dark_allowed(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn MaterialCardView::top(self : MaterialCardView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn MaterialCardView::set_top(self : MaterialCardView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn MaterialCardView::bottom(self : MaterialCardView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn MaterialCardView::is_dirty(self : MaterialCardView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn MaterialCardView::set_bottom(
  self : MaterialCardView,
  bottom : Int32,
) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn MaterialCardView::left(self : MaterialCardView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn MaterialCardView::set_left(
  self : MaterialCardView,
  left : Int32,
) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn MaterialCardView::right(self : MaterialCardView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn MaterialCardView::set_right(
  self : MaterialCardView,
  right : Int32,
) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn MaterialCardView::x(self : MaterialCardView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn MaterialCardView::set_x(self : MaterialCardView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn MaterialCardView::y(self : MaterialCardView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn MaterialCardView::set_y(self : MaterialCardView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn MaterialCardView::z(self : MaterialCardView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn MaterialCardView::set_z(self : MaterialCardView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn MaterialCardView::elevation(self : MaterialCardView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn MaterialCardView::set_elevation(
  self : MaterialCardView,
  elevation : Float,
) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn MaterialCardView::translation_x(self : MaterialCardView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn MaterialCardView::set_translation_x(
  self : MaterialCardView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn MaterialCardView::translation_y(self : MaterialCardView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn MaterialCardView::set_translation_y(
  self : MaterialCardView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn MaterialCardView::translation_z(self : MaterialCardView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn MaterialCardView::set_translation_z(
  self : MaterialCardView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] MaterialCardView::set_animation_matrix(
  self : MaterialCardView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn MaterialCardView::animation_matrix(
  self : MaterialCardView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn MaterialCardView::clip_to_outline(self : MaterialCardView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn MaterialCardView::set_clip_to_outline(
  self : MaterialCardView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] MaterialCardView::set_outline_provider(
  self : MaterialCardView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn MaterialCardView::outline_provider(
  self : MaterialCardView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn MaterialCardView::invalidate_outline(self : MaterialCardView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn MaterialCardView::set_outline_spot_shadow_color(
  self : MaterialCardView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn MaterialCardView::outline_spot_shadow_color(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn MaterialCardView::set_outline_ambient_shadow_color(
  self : MaterialCardView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn MaterialCardView::outline_ambient_shadow_color(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_hit_rect(
  self : MaterialCardView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_focused_rect(
  self : MaterialCardView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] MaterialCardView::get_global_visible_rect_point(
  self : MaterialCardView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_global_visible_rect(
  self : MaterialCardView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_local_visible_rect(
  self : MaterialCardView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn MaterialCardView::offset_top_and_bottom(
  self : MaterialCardView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn MaterialCardView::offset_left_and_right(
  self : MaterialCardView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn MaterialCardView::layout_params(
  self : MaterialCardView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] MaterialCardView::set_layout_params(
  self : MaterialCardView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn MaterialCardView::scroll_to(
  self : MaterialCardView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn MaterialCardView::scroll_by(
  self : MaterialCardView,
  x : Int32,
  y : Int32,
) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn MaterialCardView::awaken_scroll_bars(self : MaterialCardView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn MaterialCardView::awaken_scroll_bars_int(
  self : MaterialCardView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn MaterialCardView::awaken_scroll_bars_int_bool(
  self : MaterialCardView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::invalidate_rect(
  self : MaterialCardView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn MaterialCardView::invalidate_int_int_int_int(
  self : MaterialCardView,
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
pub fn MaterialCardView::invalidate(self : MaterialCardView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn MaterialCardView::is_opaque(self : MaterialCardView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn MaterialCardView::handler(
  self : MaterialCardView,
) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::post(
  self : MaterialCardView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::post_delayed(
  self : MaterialCardView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::post_on_animation(
  self : MaterialCardView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::post_on_animation_delayed(
  self : MaterialCardView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] MaterialCardView::remove_callbacks(
  self : MaterialCardView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn MaterialCardView::post_invalidate(self : MaterialCardView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn MaterialCardView::post_invalidate_int_int_int_int(
  self : MaterialCardView,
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
pub fn MaterialCardView::post_invalidate_delayed(
  self : MaterialCardView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn MaterialCardView::post_invalidate_delayed_int_int_int_int(
  self : MaterialCardView,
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
pub fn MaterialCardView::post_invalidate_on_animation(
  self : MaterialCardView,
) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn MaterialCardView::post_invalidate_on_animation_int_int_int_int(
  self : MaterialCardView,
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
pub fn MaterialCardView::compute_scroll(self : MaterialCardView) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn MaterialCardView::is_horizontal_fading_edge_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn MaterialCardView::set_horizontal_fading_edge_enabled(
  self : MaterialCardView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn MaterialCardView::is_vertical_fading_edge_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn MaterialCardView::set_vertical_fading_edge_enabled(
  self : MaterialCardView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn MaterialCardView::top_fading_edge_strength(
  self : MaterialCardView,
) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn MaterialCardView::bottom_fading_edge_strength(
  self : MaterialCardView,
) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn MaterialCardView::left_fading_edge_strength(
  self : MaterialCardView,
) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn MaterialCardView::right_fading_edge_strength(
  self : MaterialCardView,
) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn MaterialCardView::is_horizontal_scroll_bar_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn MaterialCardView::set_horizontal_scroll_bar_enabled(
  self : MaterialCardView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn MaterialCardView::is_vertical_scroll_bar_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn MaterialCardView::set_vertical_scroll_bar_enabled(
  self : MaterialCardView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn MaterialCardView::set_scrollbar_fading_enabled(
  self : MaterialCardView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn MaterialCardView::is_scrollbar_fading_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn MaterialCardView::scroll_bar_default_delay_before_fade(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn MaterialCardView::set_scroll_bar_default_delay_before_fade(
  self : MaterialCardView,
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
pub fn MaterialCardView::scroll_bar_fade_duration(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn MaterialCardView::set_scroll_bar_fade_duration(
  self : MaterialCardView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn MaterialCardView::scroll_bar_size(self : MaterialCardView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn MaterialCardView::set_scroll_bar_size(
  self : MaterialCardView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn MaterialCardView::set_scroll_bar_style(
  self : MaterialCardView,
  style : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn MaterialCardView::scroll_bar_style(self : MaterialCardView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn MaterialCardView::compute_horizontal_scroll_range(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn MaterialCardView::compute_horizontal_scroll_offset(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn MaterialCardView::compute_horizontal_scroll_extent(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn MaterialCardView::compute_vertical_scroll_range(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn MaterialCardView::compute_vertical_scroll_offset(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn MaterialCardView::compute_vertical_scroll_extent(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn MaterialCardView::can_scroll_horizontally(
  self : MaterialCardView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn MaterialCardView::can_scroll_vertically(
  self : MaterialCardView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] MaterialCardView::on_draw_scroll_bars(
  self : MaterialCardView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] MaterialCardView::on_draw(
  self : MaterialCardView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn MaterialCardView::on_screen_state_changed(
  self : MaterialCardView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn MaterialCardView::on_rtl_properties_changed(
  self : MaterialCardView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn MaterialCardView::window_attach_count(self : MaterialCardView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn MaterialCardView::window_token(
  self : MaterialCardView,
) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn MaterialCardView::window_id(
  self : MaterialCardView,
) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn MaterialCardView::application_window_token(
  self : MaterialCardView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn MaterialCardView::display(
  self : MaterialCardView,
) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn MaterialCardView::cancel_pending_input_events(
  self : MaterialCardView,
) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn MaterialCardView::on_cancel_pending_input_events(
  self : MaterialCardView,
) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::save_hierarchy_state(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn MaterialCardView::on_save_instance_state(
  self : MaterialCardView,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] MaterialCardView::restore_hierarchy_state(
  self : MaterialCardView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] MaterialCardView::on_restore_instance_state(
  self : MaterialCardView,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn MaterialCardView::drawing_time(self : MaterialCardView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn MaterialCardView::set_duplicate_parent_state_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn MaterialCardView::is_duplicate_parent_state_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] MaterialCardView::set_layer_type(
  self : MaterialCardView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] MaterialCardView::set_render_effect(
  self : MaterialCardView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] MaterialCardView::set_layer_paint(
  self : MaterialCardView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn MaterialCardView::layer_type(self : MaterialCardView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn MaterialCardView::build_layer(self : MaterialCardView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn MaterialCardView::set_drawing_cache_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn MaterialCardView::is_drawing_cache_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn MaterialCardView::drawing_cache(
  self : MaterialCardView,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn MaterialCardView::get_drawing_cache(
  self : MaterialCardView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn MaterialCardView::destroy_drawing_cache(self : MaterialCardView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn MaterialCardView::set_drawing_cache_background_color(
  self : MaterialCardView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn MaterialCardView::drawing_cache_background_color(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn MaterialCardView::build_drawing_cache(self : MaterialCardView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn MaterialCardView::build_drawing_cache_bool(
  self : MaterialCardView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn MaterialCardView::is_in_edit_mode(self : MaterialCardView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn MaterialCardView::is_padding_offset_required(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn MaterialCardView::left_padding_offset(self : MaterialCardView) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn MaterialCardView::right_padding_offset(self : MaterialCardView) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn MaterialCardView::top_padding_offset(self : MaterialCardView) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn MaterialCardView::bottom_padding_offset(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn MaterialCardView::is_hardware_accelerated(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Sets a rectangular area on this view to which the view will be clipped when it is drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::set_clip_bounds(
  self : MaterialCardView,
  clip_bounds : T,
) -> Unit {
  self.as_view().set_clip_bounds(clip_bounds)
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn MaterialCardView::clip_bounds(
  self : MaterialCardView,
) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] MaterialCardView::get_clip_bounds(
  self : MaterialCardView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Manually render this view (and all of its children) to the given Canvas.
/// Docs: <https://developer.android.com/reference/android/view/View#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] MaterialCardView::draw(
  self : MaterialCardView,
  canvas : T,
) -> Unit {
  self.as_view().draw(canvas)
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn MaterialCardView::solid_color(self : MaterialCardView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn MaterialCardView::set_left_top_right_bottom(
  self : MaterialCardView,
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
pub fn MaterialCardView::on_finish_inflate(self : MaterialCardView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn MaterialCardView::resources(
  self : MaterialCardView,
) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::invalidate_drawable(
  self : MaterialCardView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] MaterialCardView::schedule_drawable(
  self : MaterialCardView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] MaterialCardView::unschedule_drawable_runnable(
  self : MaterialCardView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::unschedule_drawable(
  self : MaterialCardView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::verify_drawable(
  self : MaterialCardView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn MaterialCardView::drawable_hotspot_changed(
  self : MaterialCardView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn MaterialCardView::refresh_drawable_state(
  self : MaterialCardView,
) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn MaterialCardView::drawable_state(
  self : MaterialCardView,
) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn MaterialCardView::set_background_color(
  self : MaterialCardView,
  color : Int32,
) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn MaterialCardView::set_background_resource(
  self : MaterialCardView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn MaterialCardView::background(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_background_tint_list(
  self : MaterialCardView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn MaterialCardView::background_tint_list(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] MaterialCardView::set_background_tint_mode(
  self : MaterialCardView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] MaterialCardView::set_background_tint_blend_mode(
  self : MaterialCardView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn MaterialCardView::background_tint_mode(
  self : MaterialCardView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn MaterialCardView::background_tint_blend_mode(
  self : MaterialCardView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn MaterialCardView::foreground(
  self : MaterialCardView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] MaterialCardView::set_foreground(
  self : MaterialCardView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn MaterialCardView::foreground_gravity(self : MaterialCardView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] MaterialCardView::set_foreground_tint_list(
  self : MaterialCardView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn MaterialCardView::foreground_tint_list(
  self : MaterialCardView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] MaterialCardView::set_foreground_tint_mode(
  self : MaterialCardView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] MaterialCardView::set_foreground_tint_blend_mode(
  self : MaterialCardView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn MaterialCardView::foreground_tint_mode(
  self : MaterialCardView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn MaterialCardView::foreground_tint_blend_mode(
  self : MaterialCardView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] MaterialCardView::on_draw_foreground(
  self : MaterialCardView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn MaterialCardView::source_layout_res_id(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn MaterialCardView::padding_top(self : MaterialCardView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn MaterialCardView::padding_bottom(self : MaterialCardView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn MaterialCardView::padding_left(self : MaterialCardView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn MaterialCardView::padding_start(self : MaterialCardView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn MaterialCardView::padding_right(self : MaterialCardView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn MaterialCardView::padding_end(self : MaterialCardView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn MaterialCardView::is_padding_relative(self : MaterialCardView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn MaterialCardView::set_selected(
  self : MaterialCardView,
  selected : Bool,
) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn MaterialCardView::is_selected(self : MaterialCardView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn MaterialCardView::set_activated(
  self : MaterialCardView,
  activated : Bool,
) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn MaterialCardView::is_activated(self : MaterialCardView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn MaterialCardView::view_tree_observer(
  self : MaterialCardView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn MaterialCardView::root_view(
  self : MaterialCardView,
) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] MaterialCardView::transform_matrix_to_global(
  self : MaterialCardView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] MaterialCardView::transform_matrix_to_local(
  self : MaterialCardView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn MaterialCardView::get_location_on_screen(
  self : MaterialCardView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn MaterialCardView::get_location_in_window(
  self : MaterialCardView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn MaterialCardView::find_view_by_id(
  self : MaterialCardView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn MaterialCardView::require_view_by_id(
  self : MaterialCardView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] MaterialCardView::find_view_with_tag(
  self : MaterialCardView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn MaterialCardView::set_id(self : MaterialCardView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn MaterialCardView::id(self : MaterialCardView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn MaterialCardView::unique_drawing_id(
  self : MaterialCardView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn MaterialCardView::tag(self : MaterialCardView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MaterialCardView::set_tag(
  self : MaterialCardView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn MaterialCardView::get_tag(
  self : MaterialCardView,
  key : Int32,
) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MaterialCardView::set_tag_int_object(
  self : MaterialCardView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn MaterialCardView::baseline(self : MaterialCardView) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn MaterialCardView::is_in_layout(self : MaterialCardView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn MaterialCardView::force_layout(self : MaterialCardView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn MaterialCardView::measure(
  self : MaterialCardView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn MaterialCardView::set_measured_dimension(
  self : MaterialCardView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn MaterialCardView::suggested_minimum_height(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn MaterialCardView::suggested_minimum_width(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn MaterialCardView::minimum_height(self : MaterialCardView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn MaterialCardView::minimum_width(self : MaterialCardView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn MaterialCardView::clear_animation(self : MaterialCardView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn MaterialCardView::on_animation_start(self : MaterialCardView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn MaterialCardView::on_animation_end(self : MaterialCardView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Invoked if there is a Transform that involves alpha.
/// Docs: <https://developer.android.com/reference/android/view/View#onSetAlpha(int)>
pub fn MaterialCardView::on_set_alpha(
  self : MaterialCardView,
  alpha : Int32,
) -> Bool {
  self.as_view().on_set_alpha(alpha)
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn MaterialCardView::play_sound_effect(
  self : MaterialCardView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn MaterialCardView::perform_haptic_feedback(
  self : MaterialCardView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn MaterialCardView::perform_haptic_feedback_int(
  self : MaterialCardView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn MaterialCardView::set_system_ui_visibility(
  self : MaterialCardView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn MaterialCardView::system_ui_visibility(self : MaterialCardView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn MaterialCardView::window_system_ui_visibility(
  self : MaterialCardView,
) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn MaterialCardView::on_window_system_ui_visibility_changed(
  self : MaterialCardView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] MaterialCardView::set_on_system_ui_visibility_change_listener(
  self : MaterialCardView,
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
] MaterialCardView::start_drag(
  self : MaterialCardView,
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
] MaterialCardView::start_drag_and_drop(
  self : MaterialCardView,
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
pub fn MaterialCardView::cancel_drag_and_drop(self : MaterialCardView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] MaterialCardView::update_drag_shadow(
  self : MaterialCardView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] MaterialCardView::on_drag_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn MaterialCardView::over_scroll_by(
  self : MaterialCardView,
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
pub fn MaterialCardView::on_over_scrolled(
  self : MaterialCardView,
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
pub fn MaterialCardView::over_scroll_mode(self : MaterialCardView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn MaterialCardView::set_over_scroll_mode(
  self : MaterialCardView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn MaterialCardView::set_nested_scrolling_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn MaterialCardView::is_nested_scrolling_enabled(
  self : MaterialCardView,
) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn MaterialCardView::start_nested_scroll(
  self : MaterialCardView,
  axes : Int32,
) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn MaterialCardView::stop_nested_scroll(self : MaterialCardView) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn MaterialCardView::has_nested_scrolling_parent(
  self : MaterialCardView,
) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn MaterialCardView::dispatch_nested_scroll(
  self : MaterialCardView,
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
pub fn MaterialCardView::dispatch_nested_pre_scroll(
  self : MaterialCardView,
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
pub fn MaterialCardView::dispatch_nested_fling(
  self : MaterialCardView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn MaterialCardView::dispatch_nested_pre_fling(
  self : MaterialCardView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn MaterialCardView::set_text_direction(
  self : MaterialCardView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn MaterialCardView::set_text_alignment(
  self : MaterialCardView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] MaterialCardView::set_pointer_icon(
  self : MaterialCardView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn MaterialCardView::pointer_icon(
  self : MaterialCardView,
) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn MaterialCardView::has_pointer_capture(self : MaterialCardView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn MaterialCardView::request_pointer_capture(
  self : MaterialCardView,
) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn MaterialCardView::release_pointer_capture(
  self : MaterialCardView,
) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn MaterialCardView::on_pointer_capture_change(
  self : MaterialCardView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MaterialCardView::on_captured_pointer_event(
  self : MaterialCardView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] MaterialCardView::set_on_captured_pointer_listener(
  self : MaterialCardView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn MaterialCardView::animate(
  self : MaterialCardView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn MaterialCardView::set_transition_name(
  self : MaterialCardView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn MaterialCardView::transition_name(self : MaterialCardView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn MaterialCardView::scroll_capture_hint(
  self : MaterialCardView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn MaterialCardView::set_scroll_capture_hint(
  self : MaterialCardView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] MaterialCardView::set_scroll_capture_callback(
  self : MaterialCardView,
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
] MaterialCardView::on_scroll_capture_search(
  self : MaterialCardView,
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
pub fn[T : @JavaLang.ToCharSequence] MaterialCardView::set_tooltip_text(
  self : MaterialCardView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn MaterialCardView::tooltip_text(
  self : MaterialCardView,
) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] MaterialCardView::add_on_unhandled_key_event_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] MaterialCardView::remove_on_unhandled_key_event_listener(
  self : MaterialCardView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn MaterialCardView::set_is_credential(
  self : MaterialCardView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn MaterialCardView::is_credential(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn MaterialCardView::set_auto_handwriting_enabled(
  self : MaterialCardView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn MaterialCardView::is_auto_handwriting_enabled(
  self : MaterialCardView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] MaterialCardView::on_create_view_translation_request(
  self : MaterialCardView,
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
pub fn[T : @JavaUtilFunction.IsConsumer] MaterialCardView::on_create_virtual_view_translation_requests(
  self : MaterialCardView,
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
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] MaterialCardView::set_view_translation_callback(
  self : MaterialCardView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn MaterialCardView::clear_view_translation_callback(
  self : MaterialCardView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn MaterialCardView::view_translation_response(
  self : MaterialCardView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] MaterialCardView::on_view_translation_response(
  self : MaterialCardView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] MaterialCardView::on_virtual_view_translation_responses(
  self : MaterialCardView,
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
] MaterialCardView::generate_display_hash(
  self : MaterialCardView,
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
pub fn MaterialCardView::root_surface_control(
  self : MaterialCardView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn MaterialCardView::set_frame_content_velocity(
  self : MaterialCardView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn MaterialCardView::frame_content_velocity(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn MaterialCardView::set_requested_frame_rate(
  self : MaterialCardView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn MaterialCardView::requested_frame_rate(
  self : MaterialCardView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
