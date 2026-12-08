///|
/// Callback interface invoked when a tab is focused, unfocused, added, or removed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.TabListener>
/// java: androidx.appcompat.app.ActionBar$TabListener
pub struct ActionBar_TabListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar_TabListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_TabListener with fn from_jobject(
  obj,
) {
  ActionBar_TabListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_TabListener with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$TabListener")
}

///|
pub impl Eq for ActionBar_TabListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar_TabListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar_TabListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar_TabListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar_TabListener with Eq::{equal, not_equal}

///|
pub extend ActionBar_TabListener with Hash::{hash_combine, hash}

///|
pub extend ActionBar_TabListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar_TabListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBar_TabListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBar_TabListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar_TabListener {
  fn as_action_bar_tab_listener(Self) -> ActionBar_TabListener
}

///|
pub impl IsActionBar_TabListener for ActionBar_TabListener with fn as_action_bar_tab_listener(
  self,
) {
  self
}

///|
pub extend ActionBar_TabListener with IsActionBar_TabListener::{
  as_action_bar_tab_listener,
}

///|
pub impl @JavaLang.IsObject for ActionBar_TabListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar_TabListener with @JavaLang.IsObject::{as_object}

///|
let m_action_bar_tab_listener__on_tab_reselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$TabListener", b"onTabReselected", b"(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V",
  false,
)

///|
/// Called when a tab that is already selected is chosen again by the user.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.TabListener#onTabReselected(androidx.appcompat.app.ActionBar.Tab,%20androidx.fragment.app.FragmentTransaction)>
pub fn[T0 : IsActionBar_Tab, T1 : @AndroidxFragmentApp.IsFragmentTransaction] ActionBar_TabListener::on_tab_reselected(
  self : ActionBar_TabListener,
  tab : T0,
  ft : T1,
) -> Unit {
  m_action_bar_tab_listener__on_tab_reselected.invoke_void_obj_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
    ft.as_fragment_transaction().as_jobject(),
  )
}

///|
let m_action_bar_tab_listener__on_tab_selected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$TabListener", b"onTabSelected", b"(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V",
  false,
)

///|
/// Called when a tab enters the selected state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.TabListener#onTabSelected(androidx.appcompat.app.ActionBar.Tab,%20androidx.fragment.app.FragmentTransaction)>
pub fn[T0 : IsActionBar_Tab, T1 : @AndroidxFragmentApp.IsFragmentTransaction] ActionBar_TabListener::on_tab_selected(
  self : ActionBar_TabListener,
  tab : T0,
  ft : T1,
) -> Unit {
  m_action_bar_tab_listener__on_tab_selected.invoke_void_obj_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
    ft.as_fragment_transaction().as_jobject(),
  )
}

///|
let m_action_bar_tab_listener__on_tab_unselected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/ActionBar$TabListener", b"onTabUnselected", b"(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V",
  false,
)

///|
/// Called when a tab exits the selected state.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.TabListener#onTabUnselected(androidx.appcompat.app.ActionBar.Tab,%20androidx.fragment.app.FragmentTransaction)>
pub fn[T0 : IsActionBar_Tab, T1 : @AndroidxFragmentApp.IsFragmentTransaction] ActionBar_TabListener::on_tab_unselected(
  self : ActionBar_TabListener,
  tab : T0,
  ft : T1,
) -> Unit {
  m_action_bar_tab_listener__on_tab_unselected.invoke_void_obj_obj(
    self.0,
    tab.as_action_bar_tab().as_jobject(),
    ft.as_fragment_transaction().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar_TabListener::cast(
  obj : T,
) -> ActionBar_TabListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBar$TabListener`.
pub fn ActionBar_TabListener::implement(
  on_tab_selected? : (ActionBar_Tab?, @AndroidxFragmentApp.FragmentTransaction?) -> Unit raise?,
  on_tab_unselected? : (
    ActionBar_Tab?,
    @AndroidxFragmentApp.FragmentTransaction?,
  ) -> Unit raise?,
  on_tab_reselected? : (
    ActionBar_Tab?,
    @AndroidxFragmentApp.FragmentTransaction?,
  ) -> Unit raise?,
) -> ActionBar_TabListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBar$TabListener"],
    (__sig, __args) => {
      if __sig ==
        "onTabSelected(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V" &&
        __args.length() >= 2 {
        match on_tab_selected {
          None => None
          Some(__cb) => {
            let __a0 : ActionBar_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
            }
            let __a1 : @AndroidxFragmentApp.FragmentTransaction? = match
              __args[1] {
              None => None
              Some(obj) =>
                Some(
                  @AndroidxFragmentApp.FragmentTransaction::from_jobject(obj),
                )
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onTabUnselected(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V" &&
        __args.length() >= 2 {
        match on_tab_unselected {
          None => None
          Some(__cb) => {
            let __a0 : ActionBar_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
            }
            let __a1 : @AndroidxFragmentApp.FragmentTransaction? = match
              __args[1] {
              None => None
              Some(obj) =>
                Some(
                  @AndroidxFragmentApp.FragmentTransaction::from_jobject(obj),
                )
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig ==
        "onTabReselected(Landroidx/appcompat/app/ActionBar$Tab;Landroidx/fragment/app/FragmentTransaction;)V" &&
        __args.length() >= 2 {
        match on_tab_reselected {
          None => None
          Some(__cb) => {
            let __a0 : ActionBar_Tab? = match __args[0] {
              None => None
              Some(obj) => Some(ActionBar_Tab::from_jobject(obj))
            }
            let __a1 : @AndroidxFragmentApp.FragmentTransaction? = match
              __args[1] {
              None => None
              Some(obj) =>
                Some(
                  @AndroidxFragmentApp.FragmentTransaction::from_jobject(obj),
                )
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ActionBar_TabListener::from_jobject(__proxy)
}
