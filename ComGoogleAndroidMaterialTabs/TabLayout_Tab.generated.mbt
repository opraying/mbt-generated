///|
/// A tab in this layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab>
/// java: com.google.android.material.tabs.TabLayout$Tab
pub struct TabLayout_Tab(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayout_Tab with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_Tab with fn from_jobject(obj) {
  TabLayout_Tab(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayout_Tab with fn static_class_name() {
  Some(b"com/google/android/material/tabs/TabLayout$Tab")
}

///|
pub impl Eq for TabLayout_Tab with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayout_Tab with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayout_Tab with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayout_Tab with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayout_Tab with Eq::{equal, not_equal}

///|
pub extend TabLayout_Tab with Hash::{hash_combine, hash}

///|
pub extend TabLayout_Tab with Show::{output, to_string}

///|
pub impl @debug.Debug for TabLayout_Tab with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TabLayout_Tab",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayout_Tab with @debug.Debug::{to_repr}

///|
pub(open) trait IsTabLayout_Tab {
  fn as_tab_layout_tab(Self) -> TabLayout_Tab
}

///|
pub impl IsTabLayout_Tab for TabLayout_Tab with fn as_tab_layout_tab(self) {
  self
}

///|
pub extend TabLayout_Tab with IsTabLayout_Tab::{as_tab_layout_tab}

///|
pub impl @JavaLang.IsObject for TabLayout_Tab with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayout_Tab with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#INVALID_POSITION>
pub const TabLayout_Tab_INVALID_POSITION : Int32 = -1

///|
let f_tab_layout_tab__parent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"parent", b"Lcom/google/android/material/tabs/TabLayout;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#parent>
pub fn TabLayout_Tab::get_parent(self : TabLayout_Tab) -> TabLayout? {
  match f_tab_layout_tab__parent.get_obj(self.0) {
    None => None
    Some(obj) => Some(TabLayout::from_jobject(obj))
  }
}

///|
pub fn TabLayout_Tab::set_parent(
  self : TabLayout_Tab,
  value : TabLayout?,
) -> Unit {
  f_tab_layout_tab__parent.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_tab_layout_tab__view : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"view", b"Lcom/google/android/material/tabs/TabLayout$TabView;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#view>
pub fn TabLayout_Tab::get_view(self : TabLayout_Tab) -> TabLayout_TabView {
  match f_tab_layout_tab__view.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      TabLayout_TabView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_TabView::from_jobject(obj)
  }
}

///|
pub fn TabLayout_Tab::set_view(
  self : TabLayout_Tab,
  value : TabLayout_TabView,
) -> Unit {
  f_tab_layout_tab__view.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_tab_layout_tab__badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getBadge", b"()Lcom/google/android/material/badge/BadgeDrawable;",
  false,
)

///|
/// Returns an instance of `BadgeDrawable` associated with this tab, null if none was initialized.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getBadge()>
pub fn TabLayout_Tab::badge(
  self : TabLayout_Tab,
) -> @ComGoogleAndroidMaterialBadge.BadgeDrawable? {
  let value = m_tab_layout_tab__badge.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@ComGoogleAndroidMaterialBadge.BadgeDrawable::from_jobject(obj))
  }
}

///|
let m_tab_layout_tab__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getContentDescription", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Gets a brief description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getContentDescription()>
pub fn TabLayout_Tab::content_description(
  self : TabLayout_Tab,
) -> @JavaLang.CharSequence? {
  let value = m_tab_layout_tab__content_description.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_tab_layout_tab__custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getCustomView", b"()Landroid/view/View;",
  false,
)

///|
/// Returns the custom view used for this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getCustomView()>
pub fn TabLayout_Tab::custom_view(self : TabLayout_Tab) -> @AndroidView.View? {
  let value = m_tab_layout_tab__custom_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
let m_tab_layout_tab__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getIcon", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Return the icon associated with this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getIcon()>
pub fn TabLayout_Tab::icon(
  self : TabLayout_Tab,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_tab_layout_tab__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_tab_layout_tab__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getId", b"()I", false,
)

///|
/// Returns the id for this tab, `View.NO_ID` if not set.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getId()>
pub fn TabLayout_Tab::id(self : TabLayout_Tab) -> Int32 {
  let value = m_tab_layout_tab__id.invoke_i32_0(self.0)
  value
}

///|
let m_tab_layout_tab__is_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"isSelected", b"()Z", false,
)

///|
/// Returns true if this tab is currently selected.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#isSelected()>
pub fn TabLayout_Tab::is_selected(self : TabLayout_Tab) -> Bool {
  let value = m_tab_layout_tab__is_selected.invoke_bool_0(self.0)
  value
}

///|
let m_tab_layout_tab__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#Tab()>
pub fn TabLayout_Tab::new() -> TabLayout_Tab {
  let made = m_tab_layout_tab__new.invoke_new_0()
  match made {
    Some(obj) => TabLayout_Tab::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tab_layout_tab__or_create_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getOrCreateBadge", b"()Lcom/google/android/material/badge/BadgeDrawable;",
  false,
)

///|
/// Creates an instance of `BadgeDrawable` if none exists.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getOrCreateBadge()>
pub fn TabLayout_Tab::or_create_badge(
  self : TabLayout_Tab,
) -> @ComGoogleAndroidMaterialBadge.BadgeDrawable {
  let value = m_tab_layout_tab__or_create_badge.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @ComGoogleAndroidMaterialBadge.BadgeDrawable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @ComGoogleAndroidMaterialBadge.BadgeDrawable::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getPosition", b"()I", false,
)

///|
/// Return the current position of this tab in the tab layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getPosition()>
pub fn TabLayout_Tab::position(self : TabLayout_Tab) -> Int32 {
  let value = m_tab_layout_tab__position.invoke_i32_0(self.0)
  value
}

///|
let m_tab_layout_tab__remove_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"removeBadge", b"()V", false,
)

///|
/// Removes the `BadgeDrawable`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#removeBadge()>
pub fn TabLayout_Tab::remove_badge(self : TabLayout_Tab) -> Unit {
  m_tab_layout_tab__remove_badge.invoke_void_0(self.0)
}

///|
let m_tab_layout_tab__select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"select", b"()V", false,
)

///|
/// Select this tab. Only valid if the tab has been added to the tab layout.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#select()>
pub fn TabLayout_Tab::select(self : TabLayout_Tab) -> Unit {
  m_tab_layout_tab__select.invoke_void_0(self.0)
}

///|
let m_tab_layout_tab__set_content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setContentDescription", b"(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set a description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TabLayout_Tab::set_content_description(
  self : TabLayout_Tab,
  content_desc : T,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_content_description.invoke_obj_obj(
    self.0,
    content_desc.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_content_description_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setContentDescription", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set a description of this tab's content for use in accessibility support.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setContentDescription(int)>
pub fn TabLayout_Tab::set_content_description_int(
  self : TabLayout_Tab,
  res_id : Int32,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_content_description_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setCustomView", b"(Landroid/view/View;)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set a custom view to be used for this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setCustomView(android.view.View)>
pub fn[T : @AndroidView.IsView] TabLayout_Tab::set_custom_view(
  self : TabLayout_Tab,
  view : T?,
) -> TabLayout_Tab {
  let held0 = match view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let value = m_tab_layout_tab__set_custom_view.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_custom_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setCustomView", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set a custom view to be used for this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setCustomView(int)>
pub fn TabLayout_Tab::set_custom_view_int(
  self : TabLayout_Tab,
  res_id : Int32,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_custom_view_int.invoke_obj_i32(
    self.0,
    res_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set the icon displayed on this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] TabLayout_Tab::set_icon(
  self : TabLayout_Tab,
  icon : T?,
) -> TabLayout_Tab {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let value = m_tab_layout_tab__set_icon.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setIcon", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set the icon displayed on this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setIcon(int)>
pub fn TabLayout_Tab::set_icon_int(
  self : TabLayout_Tab,
  res_id : Int32,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_icon_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setId", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Give this tab an id, useful for testing.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setId(int)>
pub fn TabLayout_Tab::set_id(self : TabLayout_Tab, id : Int32) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_id.invoke_obj_i32(self.0, id)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_tab_label_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setTabLabelVisibility", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Sets the visibility mode for the Labels in this Tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setTabLabelVisibility(int)>
pub fn TabLayout_Tab::set_tab_label_visibility(
  self : TabLayout_Tab,
  mode : Int32,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_tab_label_visibility.invoke_obj_i32(
    self.0,
    mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setTag", b"(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Give this Tab an arbitrary object to hold for later use.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TabLayout_Tab::set_tag(
  self : TabLayout_Tab,
  tag : T?,
) -> TabLayout_Tab {
  let held0 = match tag {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_tab_layout_tab__set_tag.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setText", b"(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set the text displayed on this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] TabLayout_Tab::set_text(
  self : TabLayout_Tab,
  text : T,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_text.invoke_obj_obj(
    self.0,
    text.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__set_text_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"setText", b"(I)Lcom/google/android/material/tabs/TabLayout$Tab;",
  false,
)

///|
/// Set the text displayed on this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#setText(int)>
pub fn TabLayout_Tab::set_text_int(
  self : TabLayout_Tab,
  res_id : Int32,
) -> TabLayout_Tab {
  let value = m_tab_layout_tab__set_text_int.invoke_obj_i32(self.0, res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      TabLayout_Tab::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TabLayout_Tab::from_jobject(obj)
  }
}

///|
let m_tab_layout_tab__tab_label_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getTabLabelVisibility", b"()I",
  false,
)

///|
/// Gets the visibility mode for the Labels in this Tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getTabLabelVisibility()>
pub fn TabLayout_Tab::tab_label_visibility(self : TabLayout_Tab) -> Int32 {
  let value = m_tab_layout_tab__tab_label_visibility.invoke_i32_0(self.0)
  value
}

///|
let m_tab_layout_tab__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getTag", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getTag()>
pub fn TabLayout_Tab::tag(self : TabLayout_Tab) -> @JavaLang.Object? {
  let value = m_tab_layout_tab__tag.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_tab_layout_tab__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayout$Tab", b"getText", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Return the text of this tab.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayout.Tab#getText()>
pub fn TabLayout_Tab::text(self : TabLayout_Tab) -> @JavaLang.CharSequence? {
  let value = m_tab_layout_tab__text.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayout_Tab::cast(
  obj : T,
) -> TabLayout_Tab? {
  @JniRuntime.cast(obj.as_jobject())
}
