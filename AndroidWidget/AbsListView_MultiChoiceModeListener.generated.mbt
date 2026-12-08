///|
/// A MultiChoiceModeListener receives events for `AbsListView#CHOICE_MODE_MULTIPLE_MODAL`.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.MultiChoiceModeListener>
/// java: android.widget.AbsListView$MultiChoiceModeListener
pub struct AbsListView_MultiChoiceModeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsListView_MultiChoiceModeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_MultiChoiceModeListener with fn from_jobject(
  obj,
) {
  AbsListView_MultiChoiceModeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsListView_MultiChoiceModeListener with fn static_class_name() {
  Some(b"android/widget/AbsListView$MultiChoiceModeListener")
}

///|
pub impl Eq for AbsListView_MultiChoiceModeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsListView_MultiChoiceModeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsListView_MultiChoiceModeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsListView_MultiChoiceModeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsListView_MultiChoiceModeListener with Eq::{equal, not_equal}

///|
pub extend AbsListView_MultiChoiceModeListener with Hash::{hash_combine, hash}

///|
pub extend AbsListView_MultiChoiceModeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsListView_MultiChoiceModeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AbsListView_MultiChoiceModeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsListView_MultiChoiceModeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsListView_MultiChoiceModeListener {
  fn as_abs_list_view_multi_choice_mode_listener(Self) -> AbsListView_MultiChoiceModeListener
}

///|
pub impl IsAbsListView_MultiChoiceModeListener for AbsListView_MultiChoiceModeListener with fn as_abs_list_view_multi_choice_mode_listener(
  self,
) {
  self
}

///|
pub extend AbsListView_MultiChoiceModeListener with IsAbsListView_MultiChoiceModeListener::{
  as_abs_list_view_multi_choice_mode_listener,
}

///|
pub impl @AndroidView.IsActionMode_Callback for AbsListView_MultiChoiceModeListener with fn as_action_mode_callback(
  self,
) {
  @AndroidView.ActionMode_Callback::from_jobject(self.0)
}

///|
pub extend AbsListView_MultiChoiceModeListener with @AndroidView.IsActionMode_Callback::{
  as_action_mode_callback,
}

///|
pub impl @JavaLang.IsObject for AbsListView_MultiChoiceModeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsListView_MultiChoiceModeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_abs_list_view_multi_choice_mode_listener__on_item_checked_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsListView$MultiChoiceModeListener", b"onItemCheckedStateChanged",
  b"(Landroid/view/ActionMode;IJZ)V", false,
)

///|
/// Called when an item is checked or unchecked during selection mode.
/// Docs: <https://developer.android.com/reference/android/widget/AbsListView.MultiChoiceModeListener#onItemCheckedStateChanged(android.view.ActionMode,%20int,%20long,%20boolean)>
pub fn[T : @AndroidView.IsActionMode] AbsListView_MultiChoiceModeListener::on_item_checked_state_changed(
  self : AbsListView_MultiChoiceModeListener,
  mode : T,
  position : Int32,
  id : Int64,
  checked : Bool,
) -> Unit {
  let args = m_abs_list_view_multi_choice_mode_listener__on_item_checked_state_changed.borrow_args(
    4,
  )
  let held0 = mode.as_action_mode().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, position)
  args.set_i64(2, id)
  args.set_bool(3, checked)
  m_abs_list_view_multi_choice_mode_listener__on_item_checked_state_changed.invoke_void(
    self.0,
    args,
  )
  m_abs_list_view_multi_choice_mode_listener__on_item_checked_state_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsListView_MultiChoiceModeListener::cast(
  obj : T,
) -> AbsListView_MultiChoiceModeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when action mode is first created.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onCreateActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : @AndroidView.IsActionMode, T1 : @AndroidView.IsMenu] AbsListView_MultiChoiceModeListener::on_create_action_mode(
  self : AbsListView_MultiChoiceModeListener,
  mode : T0,
  menu : T1,
) -> Bool {
  self.as_action_mode_callback().on_create_action_mode(mode, menu)
}

///|
/// Called to refresh an action mode's action menu whenever it is invalidated.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onPrepareActionMode(android.view.ActionMode,%20android.view.Menu)>
pub fn[T0 : @AndroidView.IsActionMode, T1 : @AndroidView.IsMenu] AbsListView_MultiChoiceModeListener::on_prepare_action_mode(
  self : AbsListView_MultiChoiceModeListener,
  mode : T0,
  menu : T1,
) -> Bool {
  self.as_action_mode_callback().on_prepare_action_mode(mode, menu)
}

///|
/// Called to report a user click on an action button.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onActionItemClicked(android.view.ActionMode,%20android.view.MenuItem)>
pub fn[T0 : @AndroidView.IsActionMode, T1 : @AndroidView.IsMenuItem] AbsListView_MultiChoiceModeListener::on_action_item_clicked(
  self : AbsListView_MultiChoiceModeListener,
  mode : T0,
  item : T1,
) -> Bool {
  self.as_action_mode_callback().on_action_item_clicked(mode, item)
}

///|
/// Called when an action mode is about to be exited and destroyed.
/// Docs: <https://developer.android.com/reference/android/view/ActionMode.Callback#onDestroyActionMode(android.view.ActionMode)>
pub fn[T : @AndroidView.IsActionMode] AbsListView_MultiChoiceModeListener::on_destroy_action_mode(
  self : AbsListView_MultiChoiceModeListener,
  mode : T,
) -> Unit {
  self.as_action_mode_callback().on_destroy_action_mode(mode)
}

///|
/// Proxy implementing `android.widget.AbsListView$MultiChoiceModeListener`.
pub fn AbsListView_MultiChoiceModeListener::implement(
  on_item_checked_state_changed? : (
    @AndroidView.ActionMode?,
    Int32,
    Int64,
    Bool,
  ) -> Unit raise?,
  on_create_action_mode? : (@AndroidView.ActionMode?, @AndroidView.Menu?) -> Bool raise?,
  on_prepare_action_mode? : (@AndroidView.ActionMode?, @AndroidView.Menu?) -> Bool raise?,
  on_action_item_clicked? : (@AndroidView.ActionMode?, @AndroidView.MenuItem?) -> Bool raise?,
  on_destroy_action_mode? : (@AndroidView.ActionMode?) -> Unit raise?,
) -> AbsListView_MultiChoiceModeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/AbsListView$MultiChoiceModeListener"],
    (__sig, __args) => {
      if __sig == "onItemCheckedStateChanged(Landroid/view/ActionMode;IJZ)V" &&
        __args.length() >= 4 {
        match on_item_checked_state_changed {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_long(__args[2])
            let __a3 = @JniRuntime.unbox_bool(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig ==
        "onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z" &&
        __args.length() >= 2 {
        match on_create_action_mode {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidView.ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
            }
            let __a1 : @AndroidView.Menu? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.Menu::from_jobject(obj))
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
            let __a0 : @AndroidView.ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
            }
            let __a1 : @AndroidView.Menu? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.Menu::from_jobject(obj))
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
            let __a0 : @AndroidView.ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
            }
            let __a1 : @AndroidView.MenuItem? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidView.MenuItem::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig == "onDestroyActionMode(Landroid/view/ActionMode;)V" &&
        __args.length() >= 1 {
        match on_destroy_action_mode {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidView.ActionMode? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidView.ActionMode::from_jobject(obj))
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
  AbsListView_MultiChoiceModeListener::from_jobject(__proxy)
}
