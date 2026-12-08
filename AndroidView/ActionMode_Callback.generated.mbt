///|
/// Callback interface for action modes.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback>
/// java: android.view.ActionMode$Callback
pub struct ActionMode_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn from_jobject(
  obj,
) {
  ActionMode_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn static_class_name() {
  Some(b"android/view/ActionMode$Callback")
}

///|
pub impl Eq for ActionMode_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMode_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMode_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMode_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMode_Callback with Eq::{equal, not_equal}

///|
pub extend ActionMode_Callback with Hash::{hash_combine, hash}

///|
pub extend ActionMode_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMode_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionMode_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionMode_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMode_Callback {
  fn as_action_mode_callback(Self) -> ActionMode_Callback
}

///|
pub impl IsActionMode_Callback for ActionMode_Callback with fn as_action_mode_callback(
  self,
) {
  self
}

///|
pub extend ActionMode_Callback with IsActionMode_Callback::{
  as_action_mode_callback,
}

///|
pub impl @JavaLang.IsObject for ActionMode_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionMode_Callback with @JavaLang.IsObject::{as_object}

///|
let m_action_mode_callback__on_action_item_clicked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback", b"onActionItemClicked", b"(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z",
  false,
)

///|
/// Called to report a user click on an action button.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onActionItemClicked(android.view.ActionMode,%20android.view.MenuItem)>
pub fn[T0 : IsActionMode, T1 : IsMenuItem] ActionMode_Callback::on_action_item_clicked(
  self : ActionMode_Callback,
  mode : T0,
  item : T1,
) -> Bool {
  let args = m_action_mode_callback__on_action_item_clicked.borrow_args(2)
  let held0 = mode.as_action_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_mode_callback__on_action_item_clicked.invoke_bool(
    self.0,
    args,
  )
  m_action_mode_callback__on_action_item_clicked.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_action_mode_callback__on_create_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback", b"onCreateActionMode", b"(Landroid/view/ActionMode;Landroid/view/Menu;)Z",
  false,
)

///|
/// Called when action mode is first created.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onCreateActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : IsActionMode, T1 : IsMenu] ActionMode_Callback::on_create_action_mode(
  self : ActionMode_Callback,
  mode : T0,
  menu : T1,
) -> Bool {
  let args = m_action_mode_callback__on_create_action_mode.borrow_args(2)
  let held0 = mode.as_action_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_mode_callback__on_create_action_mode.invoke_bool(
    self.0,
    args,
  )
  m_action_mode_callback__on_create_action_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_action_mode_callback__on_destroy_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback", b"onDestroyActionMode", b"(Landroid/view/ActionMode;)V",
  false,
)

///|
/// Called when an action mode is about to be exited and destroyed.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onDestroyActionMode(android.view.ActionMode)>
pub fn[T : IsActionMode] ActionMode_Callback::on_destroy_action_mode(
  self : ActionMode_Callback,
  mode : T,
) -> Unit {
  m_action_mode_callback__on_destroy_action_mode.invoke_void_obj(
    self.0,
    mode.as_action_mode().as_jobject(),
  )
}

///|
let m_action_mode_callback__on_prepare_action_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ActionMode$Callback", b"onPrepareActionMode", b"(Landroid/view/ActionMode;Landroid/view/Menu;)Z",
  false,
)

///|
/// Called to refresh an action mode's action menu whenever it is invalidated.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onPrepareActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : IsActionMode, T1 : IsMenu] ActionMode_Callback::on_prepare_action_mode(
  self : ActionMode_Callback,
  mode : T0,
  menu : T1,
) -> Bool {
  let args = m_action_mode_callback__on_prepare_action_mode.borrow_args(2)
  let held0 = mode.as_action_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  let value = m_action_mode_callback__on_prepare_action_mode.invoke_bool(
    self.0,
    args,
  )
  m_action_mode_callback__on_prepare_action_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionMode_Callback::cast(
  obj : T,
) -> ActionMode_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ActionMode$Callback`.
pub fn ActionMode_Callback::implement(
  on_create_action_mode? : (ActionMode?, Menu?) -> Bool raise?,
  on_prepare_action_mode? : (ActionMode?, Menu?) -> Bool raise?,
  on_action_item_clicked? : (ActionMode?, MenuItem?) -> Bool raise?,
  on_destroy_action_mode? : (ActionMode?) -> Unit raise?,
) -> ActionMode_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ActionMode$Callback"],
    (__sig, __args) => {
      if __sig ==
        "onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z" &&
        __args.length() >= 2 {
        match on_create_action_mode {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(ActionMode::from_jobject(obj))
            }
            let __a1 : Menu? = match __args[1] {
              None => None
              Some(obj) => Some(Menu::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig ==
        "onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z" &&
        __args.length() >= 2 {
        match on_prepare_action_mode {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(ActionMode::from_jobject(obj))
            }
            let __a1 : Menu? = match __args[1] {
              None => None
              Some(obj) => Some(Menu::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig ==
        "onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z" &&
        __args.length() >= 2 {
        match on_action_item_clicked {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(ActionMode::from_jobject(obj))
            }
            let __a1 : MenuItem? = match __args[1] {
              None => None
              Some(obj) => Some(MenuItem::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig == "onDestroyActionMode(Landroid/view/ActionMode;)V" &&
        __args.length() >= 1 {
        match on_destroy_action_mode {
          None => None
          Some(__cb) => {
            let __a0 : ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(ActionMode::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ActionMode_Callback::from_jobject(__proxy)
}
