///|
/// Interface for views that represent the Navigation Bar menu items.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView>
/// java: com.google.android.material.navigation.NavigationBarMenuItemView
pub struct NavigationBarMenuItemView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with fn from_jobject(
  obj,
) {
  NavigationBarMenuItemView(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarMenuItemView with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarMenuItemView")
}

///|
pub impl Eq for NavigationBarMenuItemView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarMenuItemView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarMenuItemView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarMenuItemView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarMenuItemView with Eq::{equal, not_equal}

///|
pub extend NavigationBarMenuItemView with Hash::{hash_combine, hash}

///|
pub extend NavigationBarMenuItemView with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarMenuItemView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarMenuItemView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarMenuItemView with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarMenuItemView {
  fn as_navigation_bar_menu_item_view(Self) -> NavigationBarMenuItemView
}

///|
pub impl IsNavigationBarMenuItemView for NavigationBarMenuItemView with fn as_navigation_bar_menu_item_view(
  self,
) {
  self
}

///|
pub extend NavigationBarMenuItemView with IsNavigationBarMenuItemView::{
  as_navigation_bar_menu_item_view,
}

///|
pub impl @AndroidxAppcompatViewMenu.IsMenuView_ItemView for NavigationBarMenuItemView with fn as_menu_view_item_view(
  self,
) {
  @AndroidxAppcompatViewMenu.MenuView_ItemView::from_jobject(self.0)
}

///|
pub extend NavigationBarMenuItemView with @AndroidxAppcompatViewMenu.IsMenuView_ItemView::{
  as_menu_view_item_view,
}

///|
pub impl @JavaLang.IsObject for NavigationBarMenuItemView with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarMenuItemView with @JavaLang.IsObject::{as_object}

///|
let m_navigation_bar_menu_item_view__is_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuItemView", b"isExpanded",
  b"()Z", false,
)

///|
/// Whether or not the item's bar expanded state is expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#isExpanded()>
pub fn NavigationBarMenuItemView::is_expanded(
  self : NavigationBarMenuItemView,
) -> Bool {
  let value = m_navigation_bar_menu_item_view__is_expanded.invoke_bool_0(self.0)
  value
}

///|
let m_navigation_bar_menu_item_view__is_only_visible_when_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuItemView", b"isOnlyVisibleWhenExpanded",
  b"()Z", false,
)

///|
/// Whether or not to only show the item when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#isOnlyVisibleWhenExpanded()>
pub fn NavigationBarMenuItemView::is_only_visible_when_expanded(
  self : NavigationBarMenuItemView,
) -> Bool {
  let value = m_navigation_bar_menu_item_view__is_only_visible_when_expanded.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_navigation_bar_menu_item_view__set_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuItemView", b"setExpanded",
  b"(Z)V", false,
)

///|
/// Update the bar expanded state in item.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#setExpanded(boolean)>
pub fn NavigationBarMenuItemView::set_expanded(
  self : NavigationBarMenuItemView,
  expanded : Bool,
) -> Unit {
  m_navigation_bar_menu_item_view__set_expanded.invoke_void_bool(
    self.0,
    expanded,
  )
}

///|
let m_navigation_bar_menu_item_view__set_only_show_when_expanded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/navigation/NavigationBarMenuItemView", b"setOnlyShowWhenExpanded",
  b"(Z)V", false,
)

///|
/// Set whether or not to only show the item when expanded.
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarMenuItemView#setOnlyShowWhenExpanded(boolean)>
pub fn NavigationBarMenuItemView::set_only_show_when_expanded(
  self : NavigationBarMenuItemView,
  only_show_when_expanded : Bool,
) -> Unit {
  m_navigation_bar_menu_item_view__set_only_show_when_expanded.invoke_void_bool(
    self.0,
    only_show_when_expanded,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarMenuItemView::cast(
  obj : T,
) -> NavigationBarMenuItemView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarMenuItemView`.
pub fn NavigationBarMenuItemView::implement(
  set_expanded? : (Bool) -> Unit raise?,
  is_expanded? : () -> Bool raise?,
  set_only_show_when_expanded? : (Bool) -> Unit raise?,
  is_only_visible_when_expanded? : () -> Bool raise?,
  initialize? : (@AndroidxAppcompatViewMenu.MenuItemImpl?, Int32) -> Unit raise?,
  item_data? : () -> @AndroidxAppcompatViewMenu.MenuItemImpl? raise?,
  set_title? : (@JavaLang.CharSequence?) -> Unit raise?,
  set_enabled? : (Bool) -> Unit raise?,
  set_checkable? : (Bool) -> Unit raise?,
  set_checked? : (Bool) -> Unit raise?,
  set_shortcut? : (Bool, UInt16) -> Unit raise?,
  set_icon? : (@AndroidGraphicsDrawable.Drawable?) -> Unit raise?,
  prefers_condensed_title? : () -> Bool raise?,
  shows_icon? : () -> Bool raise?,
) -> NavigationBarMenuItemView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/navigation/NavigationBarMenuItemView"],
    (__sig, __args) => {
      if __sig == "setExpanded(Z)V" && __args.length() >= 1 {
        match set_expanded {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "isExpanded()Z" {
        match is_expanded {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "setOnlyShowWhenExpanded(Z)V" && __args.length() >= 1 {
        match set_only_show_when_expanded {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "isOnlyVisibleWhenExpanded()Z" {
        match is_only_visible_when_expanded {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig ==
        "initialize(Landroidx/appcompat/view/menu/MenuItemImpl;I)V" &&
        __args.length() >= 2 {
        match initialize {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxAppcompatViewMenu.MenuItemImpl? = match
              __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidxAppcompatViewMenu.MenuItemImpl::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "getItemData()Landroidx/appcompat/view/menu/MenuItemImpl;" {
        match item_data {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "setTitle(Ljava/lang/CharSequence;)V" &&
        __args.length() >= 1 {
        match set_title {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence? = match __args[0] {
              None => None
              Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "setEnabled(Z)V" && __args.length() >= 1 {
        match set_enabled {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "setCheckable(Z)V" && __args.length() >= 1 {
        match set_checkable {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "setChecked(Z)V" && __args.length() >= 1 {
        match set_checked {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "setShortcut(ZC)V" && __args.length() >= 2 {
        match set_shortcut {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_bool(__args[0])
            let __a1 = @JniRuntime.unbox_char(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "setIcon(Landroid/graphics/drawable/Drawable;)V" &&
        __args.length() >= 1 {
        match set_icon {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphicsDrawable.Drawable? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "prefersCondensedTitle()Z" {
        match prefers_condensed_title {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig == "showsIcon()Z" {
        match shows_icon {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  NavigationBarMenuItemView::from_jobject(__proxy)
}
