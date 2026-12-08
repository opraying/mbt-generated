///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate>
/// java: androidx.appcompat.app.ActionBarDrawerToggle$Delegate
pub struct ActionBarDrawerToggle_Delegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_Delegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_Delegate with fn from_jobject(
  obj,
) {
  ActionBarDrawerToggle_Delegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBarDrawerToggle_Delegate with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate")
}

///|
pub impl Eq for ActionBarDrawerToggle_Delegate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBarDrawerToggle_Delegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBarDrawerToggle_Delegate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBarDrawerToggle_Delegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBarDrawerToggle_Delegate with Eq::{equal, not_equal}

///|
pub extend ActionBarDrawerToggle_Delegate with Hash::{hash_combine, hash}

///|
pub extend ActionBarDrawerToggle_Delegate with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBarDrawerToggle_Delegate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBarDrawerToggle_Delegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBarDrawerToggle_Delegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBarDrawerToggle_Delegate {
  fn as_action_bar_drawer_toggle_delegate(Self) -> ActionBarDrawerToggle_Delegate
}

///|
pub impl IsActionBarDrawerToggle_Delegate for ActionBarDrawerToggle_Delegate with fn as_action_bar_drawer_toggle_delegate(
  self,
) {
  self
}

///|
pub extend ActionBarDrawerToggle_Delegate with IsActionBarDrawerToggle_Delegate::{
  as_action_bar_drawer_toggle_delegate,
}

///|
pub impl @JavaLang.IsObject for ActionBarDrawerToggle_Delegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBarDrawerToggle_Delegate with @JavaLang.IsObject::{as_object}

///|
let m_action_bar_drawer_toggle_delegate__action_bar_themed_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate", b"getActionBarThemedContext",
  b"()Landroid/content/Context;", false,
)

///|
/// Returns the context of ActionBar
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate#getActionBarThemedContext()>
pub fn ActionBarDrawerToggle_Delegate::action_bar_themed_context(
  self : ActionBarDrawerToggle_Delegate,
) -> @AndroidContent.Context? {
  let value = m_action_bar_drawer_toggle_delegate__action_bar_themed_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Context::from_jobject(obj))
  }
}

///|
let m_action_bar_drawer_toggle_delegate__is_navigation_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate", b"isNavigationVisible",
  b"()Z", false,
)

///|
/// Returns whether navigation icon is visible or not.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate#isNavigationVisible()>
pub fn ActionBarDrawerToggle_Delegate::is_navigation_visible(
  self : ActionBarDrawerToggle_Delegate,
) -> Bool {
  let value = m_action_bar_drawer_toggle_delegate__is_navigation_visible.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_action_bar_drawer_toggle_delegate__set_action_bar_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate", b"setActionBarDescription",
  b"(I)V", false,
)

///|
/// Set the Action Bar's up indicator content description.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate#setActionBarDescription(int)>
pub fn ActionBarDrawerToggle_Delegate::set_action_bar_description(
  self : ActionBarDrawerToggle_Delegate,
  content_desc_res : Int32,
) -> Unit {
  m_action_bar_drawer_toggle_delegate__set_action_bar_description.invoke_void_i32(
    self.0,
    content_desc_res,
  )
}

///|
let m_action_bar_drawer_toggle_delegate__set_action_bar_up_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate", b"setActionBarUpIndicator",
  b"(Landroid/graphics/drawable/Drawable;I)V", false,
)

///|
/// Set the Action Bar's up indicator drawable and content description.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate#setActionBarUpIndicator(android.graphics.drawable.Drawable,%20int)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] ActionBarDrawerToggle_Delegate::set_action_bar_up_indicator(
  self : ActionBarDrawerToggle_Delegate,
  up_drawable : T,
  content_desc_res : Int32,
) -> Unit {
  m_action_bar_drawer_toggle_delegate__set_action_bar_up_indicator.invoke_void_obj_i32(
    self.0,
    up_drawable.as_drawable().as_jobject(),
    content_desc_res,
  )
}

///|
let m_action_bar_drawer_toggle_delegate__theme_up_indicator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate", b"getThemeUpIndicator",
  b"()Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Returns the drawable to be set as up button when DrawerToggle is disabled
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBarDrawerToggle.Delegate#getThemeUpIndicator()>
pub fn ActionBarDrawerToggle_Delegate::theme_up_indicator(
  self : ActionBarDrawerToggle_Delegate,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_action_bar_drawer_toggle_delegate__theme_up_indicator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBarDrawerToggle_Delegate::cast(
  obj : T,
) -> ActionBarDrawerToggle_Delegate? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBarDrawerToggle$Delegate`.
pub fn ActionBarDrawerToggle_Delegate::implement(
  set_action_bar_up_indicator? : (@AndroidGraphicsDrawable.Drawable?, Int32) -> Unit raise?,
  set_action_bar_description? : (Int32) -> Unit raise?,
  theme_up_indicator? : () -> @AndroidGraphicsDrawable.Drawable? raise?,
  action_bar_themed_context? : () -> @AndroidContent.Context? raise?,
  is_navigation_visible? : () -> Bool raise?,
) -> ActionBarDrawerToggle_Delegate raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBarDrawerToggle$Delegate"],
    (__sig, __args) => {
      if __sig ==
        "setActionBarUpIndicator(Landroid/graphics/drawable/Drawable;I)V" &&
        __args.length() >= 2 {
        match set_action_bar_up_indicator {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphicsDrawable.Drawable? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "setActionBarDescription(I)V" && __args.length() >= 1 {
        match set_action_bar_description {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "getThemeUpIndicator()Landroid/graphics/drawable/Drawable;" {
        match theme_up_indicator {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "getActionBarThemedContext()Landroid/content/Context;" {
        match action_bar_themed_context {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else if __sig == "isNavigationVisible()Z" {
        match is_navigation_visible {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else {
        None
      }
    },
  )
  ActionBarDrawerToggle_Delegate::from_jobject(__proxy)
}
