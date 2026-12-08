///|
/// Interface definition for a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View.OnCreateContextMenuListener>
/// java: android.view.View$OnCreateContextMenuListener
pub struct View_OnCreateContextMenuListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnCreateContextMenuListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnCreateContextMenuListener with fn from_jobject(
  obj,
) {
  View_OnCreateContextMenuListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnCreateContextMenuListener with fn static_class_name() {
  Some(b"android/view/View$OnCreateContextMenuListener")
}

///|
pub impl Eq for View_OnCreateContextMenuListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnCreateContextMenuListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnCreateContextMenuListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnCreateContextMenuListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnCreateContextMenuListener with Eq::{equal, not_equal}

///|
pub extend View_OnCreateContextMenuListener with Hash::{hash_combine, hash}

///|
pub extend View_OnCreateContextMenuListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnCreateContextMenuListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnCreateContextMenuListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnCreateContextMenuListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnCreateContextMenuListener {
  fn as_view_on_create_context_menu_listener(Self) -> View_OnCreateContextMenuListener
}

///|
pub impl IsView_OnCreateContextMenuListener for View_OnCreateContextMenuListener with fn as_view_on_create_context_menu_listener(
  self,
) {
  self
}

///|
pub extend View_OnCreateContextMenuListener with IsView_OnCreateContextMenuListener::{
  as_view_on_create_context_menu_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnCreateContextMenuListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnCreateContextMenuListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_create_context_menu_listener__on_create_context_menu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnCreateContextMenuListener", b"onCreateContextMenu", b"(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V",
  false,
)

///|
/// Called when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View.OnCreateContextMenuListener#onCreateContextMenu(android.view.ContextMenu,%20android.view.View,%20android.view.ContextMenu.ContextMenuInfo)>
pub fn[T0 : IsContextMenu, T1 : IsView, T2 : IsContextMenu_ContextMenuInfo] View_OnCreateContextMenuListener::on_create_context_menu(
  self : View_OnCreateContextMenuListener,
  menu : T0,
  v : T1,
  menu_info : T2,
) -> Unit {
  let args = m_view_on_create_context_menu_listener__on_create_context_menu.borrow_args(
    3,
  )
  let held0 = menu.as_context_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = v.as_view().as_jobject()
  args.set_obj(1, held1)
  let held2 = menu_info.as_context_menu_context_menu_info().as_jobject()
  args.set_obj(2, held2)
  m_view_on_create_context_menu_listener__on_create_context_menu.invoke_void(
    self.0,
    args,
  )
  m_view_on_create_context_menu_listener__on_create_context_menu.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnCreateContextMenuListener::cast(
  obj : T,
) -> View_OnCreateContextMenuListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnCreateContextMenuListener.onCreateContextMenu`.
pub fn View_OnCreateContextMenuListener::implement(
  on_create_context_menu : (ContextMenu?, View?, ContextMenu_ContextMenuInfo?) -> Unit raise?,
) -> View_OnCreateContextMenuListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnCreateContextMenuListener"],
    (__sig, __args) => {
      if __sig ==
        "onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V" &&
        __args.length() >= 3 {
        let __a0 : ContextMenu? = match __args[0] {
          None => None
          Some(obj) => Some(ContextMenu::from_jobject(obj))
        }
        let __a1 : View? = match __args[1] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a2 : ContextMenu_ContextMenuInfo? = match __args[2] {
          None => None
          Some(obj) => Some(ContextMenu_ContextMenuInfo::from_jobject(obj))
        }
        on_create_context_menu(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  View_OnCreateContextMenuListener::from_jobject(__proxy)
}
