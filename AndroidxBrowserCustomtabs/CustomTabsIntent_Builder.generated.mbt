///|
/// Builder class for `CustomTabsIntent` objects.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder>
/// java: androidx.browser.customtabs.CustomTabsIntent$Builder
pub struct CustomTabsIntent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_Builder with fn from_jobject(
  obj,
) {
  CustomTabsIntent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_Builder with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$Builder")
}

///|
pub impl Eq for CustomTabsIntent_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_Builder with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_Builder with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_Builder {
  fn as_custom_tabs_intent_builder(Self) -> CustomTabsIntent_Builder
}

///|
pub impl IsCustomTabsIntent_Builder for CustomTabsIntent_Builder with fn as_custom_tabs_intent_builder(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_Builder with IsCustomTabsIntent_Builder::{
  as_custom_tabs_intent_builder,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_Builder with @JavaLang.IsObject::{as_object}

///|
let m_custom_tabs_intent_builder__add_custom_content_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"addCustomContentAction",
  b"(Landroidx/browser/customtabs/CustomContentAction;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Adds a custom content action that can be invoked by the user on specific content types (image or link) within the Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#addCustomContentAction(androidx.browser.customtabs.CustomContentAction)>
pub fn[T : IsCustomContentAction] CustomTabsIntent_Builder::add_custom_content_action(
  self : CustomTabsIntent_Builder,
  action : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__add_custom_content_action.invoke_obj_obj(
    self.0,
    action.as_custom_content_action().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__add_default_share_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"addDefaultShareMenuItem",
  b"()Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Adds a default share item to the menu.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#addDefaultShareMenuItem()>
pub fn CustomTabsIntent_Builder::add_default_share_menu_item(
  self : CustomTabsIntent_Builder,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__add_default_share_menu_item.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__add_menu_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"addMenuItem", b"(Ljava/lang/String;Landroid/app/PendingIntent;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Adds a menu item.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#addMenuItem(java.lang.String,%20android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::add_menu_item(
  self : CustomTabsIntent_Builder,
  label : String,
  pending_intent : T,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__add_menu_item.borrow_args(2)
  args.set_string(0, label)
  let held1 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let value = m_custom_tabs_intent_builder__add_menu_item.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_custom_tabs_intent_builder__add_menu_item.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__add_toolbar_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"addToolbarItem", b"(ILandroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/PendingIntent;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Adds an action button to the custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#addToolbarItem(int,%20android.graphics.Bitmap,%20java.lang.String,%20android.app.PendingIntent)>
pub fn[T1 : @AndroidGraphics.IsBitmap, T3 : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::add_toolbar_item(
  self : CustomTabsIntent_Builder,
  id : Int32,
  icon : T1,
  description : String,
  pending_intent : T3,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__add_toolbar_item.borrow_args(4)
  args.set_i32(0, id)
  let held1 = icon.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, description)
  let held3 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(3, held3)
  let value = m_custom_tabs_intent_builder__add_toolbar_item.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_custom_tabs_intent_builder__add_toolbar_item.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"build", b"()Landroidx/browser/customtabs/CustomTabsIntent;",
  false,
)

///|
/// Combines all the options that have been set and returns a new `CustomTabsIntent` object.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#build()>
pub fn CustomTabsIntent_Builder::build(
  self : CustomTabsIntent_Builder,
) -> CustomTabsIntent {
  let value = m_custom_tabs_intent_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__enable_url_bar_hiding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"enableUrlBarHiding",
  b"()Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables the url bar to hide as the user scrolls down on the page.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#enableUrlBarHiding()>
pub fn CustomTabsIntent_Builder::enable_url_bar_hiding(
  self : CustomTabsIntent_Builder,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__enable_url_bar_hiding.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"<init>", b"()V", false,
)

///|
/// Creates a `CustomTabsIntent.Builder` object associated with no `CustomTabsSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#Builder()>
pub fn CustomTabsIntent_Builder::new() -> CustomTabsIntent_Builder {
  let made = m_custom_tabs_intent_builder__new.invoke_new_0()
  match made {
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_custom_tabs_intent_builder__new_custom_tabs_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"<init>", b"(Landroidx/browser/customtabs/CustomTabsSession;)V",
  false,
)

///|
/// Creates a `CustomTabsIntent.Builder` object associated with a given `CustomTabsSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#Builder(androidx.browser.customtabs.CustomTabsSession)>
pub fn[T : IsCustomTabsSession] CustomTabsIntent_Builder::new_custom_tabs_session(
  session : T?,
) -> CustomTabsIntent_Builder {
  let held0 = match session {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_custom_tabs_session().as_jobject()
  }
  let made = m_custom_tabs_intent_builder__new_custom_tabs_session.invoke_new_obj(
    held0,
  )
  match made {
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_custom_tabs_intent_builder__set_action_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActionButton", b"(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/PendingIntent;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the action button that is displayed in the Toolbar with default tinting behavior.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActionButton(android.graphics.Bitmap,%20java.lang.String,%20android.app.PendingIntent)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T2 : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::set_action_button(
  self : CustomTabsIntent_Builder,
  icon : T0,
  description : String,
  pending_intent : T2,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_action_button.borrow_args(3)
  let held0 = icon.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, description)
  let held2 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_intent_builder__set_action_button.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_custom_tabs_intent_builder__set_action_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_action_button_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActionButton", b"(Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/app/PendingIntent;Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the action button that is displayed in the Toolbar.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActionButton(android.graphics.Bitmap,%20java.lang.String,%20android.app.PendingIntent,%20boolean)>
pub fn[T0 : @AndroidGraphics.IsBitmap, T2 : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::set_action_button_bool(
  self : CustomTabsIntent_Builder,
  icon : T0,
  description : String,
  pending_intent : T2,
  should_tint : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_action_button_bool.borrow_args(4)
  let held0 = icon.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, description)
  let held2 = pending_intent.as_pending_intent().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, should_tint)
  let value = m_custom_tabs_intent_builder__set_action_button_bool.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_custom_tabs_intent_builder__set_action_button_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_activity_side_sheet_breakpoint_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActivitySideSheetBreakpointDp",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's transition breakpoint in DP.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActivitySideSheetBreakpointDp(int)>
pub fn CustomTabsIntent_Builder::set_activity_side_sheet_breakpoint_dp(
  self : CustomTabsIntent_Builder,
  breakpoint_dp : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_activity_side_sheet_breakpoint_dp.invoke_obj_i32(
    self.0,
    breakpoint_dp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_activity_side_sheet_decoration_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActivitySideSheetDecorationType",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's decoration type that will be displayed when it is acting as a side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActivitySideSheetDecorationType(int)>
pub fn CustomTabsIntent_Builder::set_activity_side_sheet_decoration_type(
  self : CustomTabsIntent_Builder,
  decoration_type : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_activity_side_sheet_decoration_type.invoke_obj_i32(
    self.0,
    decoration_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_activity_side_sheet_maximization_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActivitySideSheetMaximizationEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables or disables the maximization button for when the Custom Tab Activity is acting as a side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActivitySideSheetMaximizationEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_activity_side_sheet_maximization_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_activity_side_sheet_maximization_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_activity_side_sheet_maximization_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_activity_side_sheet_maximization_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_activity_side_sheet_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActivitySideSheetPosition",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's position when acting as a side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActivitySideSheetPosition(int)>
pub fn CustomTabsIntent_Builder::set_activity_side_sheet_position(
  self : CustomTabsIntent_Builder,
  position : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_activity_side_sheet_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_activity_side_sheet_rounded_corners_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setActivitySideSheetRoundedCornersPosition",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's rounded corners position when it is acting as a side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setActivitySideSheetRoundedCornersPosition(int)>
pub fn CustomTabsIntent_Builder::set_activity_side_sheet_rounded_corners_position(
  self : CustomTabsIntent_Builder,
  rounded_corners_position : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_activity_side_sheet_rounded_corners_position.invoke_obj_i32(
    self.0,
    rounded_corners_position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_background_interaction_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setBackgroundInteractionEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables the capability of the interaction with background.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setBackgroundInteractionEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_background_interaction_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_background_interaction_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_background_interaction_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_background_interaction_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_bookmarks_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setBookmarksButtonEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables or disables the bookmarks button in the overflow menu.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setBookmarksButtonEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_bookmarks_button_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_bookmarks_button_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_bookmarks_button_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_bookmarks_button_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_close_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setCloseButtonEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets whether to enable the close button for custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setCloseButtonEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_close_button_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_close_button_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_close_button_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_close_button_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_close_button_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setCloseButtonIcon",
  b"(Landroid/graphics/Bitmap;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the Close button icon for the custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setCloseButtonIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] CustomTabsIntent_Builder::set_close_button_icon(
  self : CustomTabsIntent_Builder,
  icon : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_close_button_icon.invoke_obj_obj(
    self.0,
    icon.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_close_button_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setCloseButtonPosition",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the position of the close button.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setCloseButtonPosition(int)>
pub fn CustomTabsIntent_Builder::set_close_button_position(
  self : CustomTabsIntent_Builder,
  position : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_close_button_position.invoke_obj_i32(
    self.0,
    position,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_color_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setColorScheme", b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the color scheme that should be applied to the user interface in the custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setColorScheme(int)>
pub fn CustomTabsIntent_Builder::set_color_scheme(
  self : CustomTabsIntent_Builder,
  color_scheme : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_color_scheme.invoke_obj_i32(
    self.0,
    color_scheme,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_color_scheme_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setColorSchemeParams",
  b"(ILandroidx/browser/customtabs/CustomTabColorSchemeParams;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets `CustomTabColorSchemeParams` for the given color scheme.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setColorSchemeParams(int,%20androidx.browser.customtabs.CustomTabColorSchemeParams)>
pub fn[T : IsCustomTabColorSchemeParams] CustomTabsIntent_Builder::set_color_scheme_params(
  self : CustomTabsIntent_Builder,
  color_scheme : Int32,
  params : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_color_scheme_params.invoke_obj_i32_obj(
    self.0,
    color_scheme,
    params.as_custom_tab_color_scheme_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_default_color_scheme_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setDefaultColorSchemeParams",
  b"(Landroidx/browser/customtabs/CustomTabColorSchemeParams;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the default `CustomTabColorSchemeParams`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setDefaultColorSchemeParams(androidx.browser.customtabs.CustomTabColorSchemeParams)>
pub fn[T : IsCustomTabColorSchemeParams] CustomTabsIntent_Builder::set_default_color_scheme_params(
  self : CustomTabsIntent_Builder,
  params : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_default_color_scheme_params.invoke_obj_obj(
    self.0,
    params.as_custom_tab_color_scheme_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_default_share_menu_item_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setDefaultShareMenuItemEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Set whether a default share item is added to the menu.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setDefaultShareMenuItemEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_default_share_menu_item_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_default_share_menu_item_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_default_share_menu_item_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_default_share_menu_item_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_download_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setDownloadButtonEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables or disables the download button in the overflow menu.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setDownloadButtonEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_download_button_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_download_button_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_download_button_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_download_button_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_ephemeral_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setEphemeralBrowsingEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets whether to enable ephemeral browsing within the Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setEphemeralBrowsingEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_ephemeral_browsing_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_ephemeral_browsing_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_ephemeral_browsing_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_ephemeral_browsing_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_exit_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setExitAnimations",
  b"(Landroid/content/Context;II)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the exit animations.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setExitAnimations(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] CustomTabsIntent_Builder::set_exit_animations(
  self : CustomTabsIntent_Builder,
  context : T,
  enter_res_id : Int32,
  exit_res_id : Int32,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_exit_animations.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, enter_res_id)
  args.set_i32(2, exit_res_id)
  let value = m_custom_tabs_intent_builder__set_exit_animations.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_exit_animations.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_initial_activity_height_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setInitialActivityHeightPx",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's initial height in pixels with default resize behavior.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setInitialActivityHeightPx(int)>
pub fn CustomTabsIntent_Builder::set_initial_activity_height_px(
  self : CustomTabsIntent_Builder,
  initial_height_px : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_initial_activity_height_px.invoke_obj_i32(
    self.0,
    initial_height_px,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_initial_activity_height_px_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setInitialActivityHeightPx",
  b"(II)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's initial height in pixels and the desired resize behavior.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setInitialActivityHeightPx(int,%20int)>
pub fn CustomTabsIntent_Builder::set_initial_activity_height_px_int(
  self : CustomTabsIntent_Builder,
  initial_height_px : Int32,
  activity_height_resize_behavior : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_initial_activity_height_px_int.invoke_obj_i32_i32(
    self.0,
    initial_height_px,
    activity_height_resize_behavior,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_initial_activity_width_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setInitialActivityWidthPx",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the Custom Tab Activity's initial width in pixels.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setInitialActivityWidthPx(int)>
pub fn CustomTabsIntent_Builder::set_initial_activity_width_px(
  self : CustomTabsIntent_Builder,
  initial_width_px : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_initial_activity_width_px.invoke_obj_i32(
    self.0,
    initial_width_px,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_initial_navigation_allowed_to_leave_browser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setInitialNavigationAllowedToLeaveBrowser",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Allows the Custom Tab to forward the initial URL sent to the Custom Tab to the default handling app for that URL instead of loading it (including following any redirects) in the Custom
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setInitialNavigationAllowedToLeaveBrowser(boolean)>
pub fn CustomTabsIntent_Builder::set_initial_navigation_allowed_to_leave_browser(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_initial_navigation_allowed_to_leave_browser.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_initial_navigation_allowed_to_leave_browser.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_initial_navigation_allowed_to_leave_browser.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_instant_apps_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setInstantAppsEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets whether Instant Apps is enabled for this Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setInstantAppsEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_instant_apps_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_instant_apps_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_instant_apps_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_instant_apps_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_navigation_bar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setNavigationBarColor",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the navigation bar color.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setNavigationBarColor(int)>
pub fn CustomTabsIntent_Builder::set_navigation_bar_color(
  self : CustomTabsIntent_Builder,
  color : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_navigation_bar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_navigation_bar_divider_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setNavigationBarDividerColor",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the navigation bar divider color.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setNavigationBarDividerColor(int)>
pub fn CustomTabsIntent_Builder::set_navigation_bar_divider_color(
  self : CustomTabsIntent_Builder,
  color : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_navigation_bar_divider_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setNetwork", b"(Landroid/net/Network;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the target network `Network` to bind when launching a custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setNetwork(android.net.Network)>
pub fn[T : @AndroidNet.IsNetwork] CustomTabsIntent_Builder::set_network(
  self : CustomTabsIntent_Builder,
  network : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_network.invoke_obj_obj(
    self.0,
    network.as_network().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_open_in_browser_button_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setOpenInBrowserButtonState",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the state for the Open in Browser button in the toolbar for this Custom Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setOpenInBrowserButtonState(int)>
pub fn CustomTabsIntent_Builder::set_open_in_browser_button_state(
  self : CustomTabsIntent_Builder,
  open_in_browser_state : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_open_in_browser_button_state.invoke_obj_i32(
    self.0,
    open_in_browser_state,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_pending_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setPendingSession",
  b"(Landroidx/browser/customtabs/CustomTabsSession$PendingSession;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Associates the `Intent` with the given `CustomTabsSession.PendingSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setPendingSession(androidx.browser.customtabs.CustomTabsSession.PendingSession)>
pub fn[T : IsCustomTabsSession_PendingSession] CustomTabsIntent_Builder::set_pending_session(
  self : CustomTabsIntent_Builder,
  session : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_pending_session.invoke_obj_obj(
    self.0,
    session.as_custom_tabs_session_pending_session().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_secondary_toolbar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setSecondaryToolbarColor",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the color of the secondary toolbar.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setSecondaryToolbarColor(int)>
pub fn CustomTabsIntent_Builder::set_secondary_toolbar_color(
  self : CustomTabsIntent_Builder,
  color : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_secondary_toolbar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_secondary_toolbar_swipe_up_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setSecondaryToolbarSwipeUpGesture",
  b"(Landroid/app/PendingIntent;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the `PendingIntent` to be sent when the user swipes up from the secondary (bottom) toolbar.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setSecondaryToolbarSwipeUpGesture(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::set_secondary_toolbar_swipe_up_gesture(
  self : CustomTabsIntent_Builder,
  pending_intent : T?,
) -> CustomTabsIntent_Builder {
  let held0 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_custom_tabs_intent_builder__set_secondary_toolbar_swipe_up_gesture.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_secondary_toolbar_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setSecondaryToolbarViews",
  b"(Landroid/widget/RemoteViews;[ILandroid/app/PendingIntent;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the remote views displayed in the secondary toolbar in a custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setSecondaryToolbarViews(android.widget.RemoteViews,%20int[],%20android.app.PendingIntent)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T2 : @AndroidApp.IsPendingIntent] CustomTabsIntent_Builder::set_secondary_toolbar_views(
  self : CustomTabsIntent_Builder,
  remote_views : T0,
  clickable_i_ds : @JniRuntime.JIntArray?,
  pending_intent : T2?,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_secondary_toolbar_views.borrow_args(
    3,
  )
  let held0 = remote_views.as_remote_views().as_jobject()
  args.set_obj(0, held0)
  let held1 = match clickable_i_ds {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_intent_builder__set_secondary_toolbar_views.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_secondary_toolbar_views.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_send_to_external_default_handler_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setSendToExternalDefaultHandlerEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Enables sending any redirects off of the initial URL sent to the Custom Tab to default handling apps.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setSendToExternalDefaultHandlerEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_send_to_external_default_handler_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_send_to_external_default_handler_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_send_to_external_default_handler_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_send_to_external_default_handler_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setSession", b"(Landroidx/browser/customtabs/CustomTabsSession;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Associates the `Intent` with the given `CustomTabsSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setSession(androidx.browser.customtabs.CustomTabsSession)>
pub fn[T : IsCustomTabsSession] CustomTabsIntent_Builder::set_session(
  self : CustomTabsIntent_Builder,
  session : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_session.invoke_obj_obj(
    self.0,
    session.as_custom_tabs_session().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_share_identity_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setShareIdentityEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Allow Custom Tabs to obtain the caller's identity i.e.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setShareIdentityEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_share_identity_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_share_identity_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_share_identity_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_share_identity_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_share_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setShareState", b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the share state that should be applied to the custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setShareState(int)>
pub fn CustomTabsIntent_Builder::set_share_state(
  self : CustomTabsIntent_Builder,
  share_state : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_share_state.invoke_obj_i32(
    self.0,
    share_state,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_show_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setShowTitle", b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets whether the title should be shown in the custom tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setShowTitle(boolean)>
pub fn CustomTabsIntent_Builder::set_show_title(
  self : CustomTabsIntent_Builder,
  show_title : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_show_title.borrow_args(1)
  args.set_bool(0, show_title)
  let value = m_custom_tabs_intent_builder__set_show_title.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_show_title.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_start_animations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setStartAnimations",
  b"(Landroid/content/Context;II)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the start animations.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setStartAnimations(android.content.Context,%20int,%20int)>
pub fn[T : @AndroidContent.IsContext] CustomTabsIntent_Builder::set_start_animations(
  self : CustomTabsIntent_Builder,
  context : T,
  enter_res_id : Int32,
  exit_res_id : Int32,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_start_animations.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, enter_res_id)
  args.set_i32(2, exit_res_id)
  let value = m_custom_tabs_intent_builder__set_start_animations.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_start_animations.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_toolbar_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setToolbarColor", b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Sets the toolbar color.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setToolbarColor(int)>
pub fn CustomTabsIntent_Builder::set_toolbar_color(
  self : CustomTabsIntent_Builder,
  color : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_toolbar_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_toolbar_corner_radius_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setToolbarCornerRadiusDp",
  b"(I)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Sets the toolbar's top corner radii in dp.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setToolbarCornerRadiusDp(int)>
pub fn CustomTabsIntent_Builder::set_toolbar_corner_radius_dp(
  self : CustomTabsIntent_Builder,
  corner_radius_dp : Int32,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_toolbar_corner_radius_dp.invoke_obj_i32(
    self.0,
    corner_radius_dp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_translate_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setTranslateLocale",
  b"(Ljava/util/Locale;)Landroidx/browser/customtabs/CustomTabsIntent$Builder;",
  false,
)

///|
/// Specifies the target locale the Translate UI should be triggered with.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setTranslateLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] CustomTabsIntent_Builder::set_translate_locale(
  self : CustomTabsIntent_Builder,
  locale : T,
) -> CustomTabsIntent_Builder {
  let value = m_custom_tabs_intent_builder__set_translate_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent_builder__set_url_bar_hiding_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent$Builder", b"setUrlBarHidingEnabled",
  b"(Z)Landroidx/browser/customtabs/CustomTabsIntent$Builder;", false,
)

///|
/// Set whether the url bar should hide as the user scrolls down on the page.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.Builder#setUrlBarHidingEnabled(boolean)>
pub fn CustomTabsIntent_Builder::set_url_bar_hiding_enabled(
  self : CustomTabsIntent_Builder,
  enabled : Bool,
) -> CustomTabsIntent_Builder {
  let args = m_custom_tabs_intent_builder__set_url_bar_hiding_enabled.borrow_args(
    1,
  )
  args.set_bool(0, enabled)
  let value = m_custom_tabs_intent_builder__set_url_bar_hiding_enabled.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_intent_builder__set_url_bar_hiding_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsIntent_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsIntent_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_Builder::cast(
  obj : T,
) -> CustomTabsIntent_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
