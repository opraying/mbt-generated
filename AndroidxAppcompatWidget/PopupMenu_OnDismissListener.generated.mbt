///|
/// Callback interface used to notify the application that the menu has closed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu.OnDismissListener>
/// java: androidx.appcompat.widget.PopupMenu$OnDismissListener
pub struct PopupMenu_OnDismissListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnDismissListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnDismissListener with fn from_jobject(
  obj,
) {
  PopupMenu_OnDismissListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PopupMenu_OnDismissListener with fn static_class_name() {
  Some(b"androidx/appcompat/widget/PopupMenu$OnDismissListener")
}

///|
pub impl Eq for PopupMenu_OnDismissListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PopupMenu_OnDismissListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PopupMenu_OnDismissListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PopupMenu_OnDismissListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PopupMenu_OnDismissListener with Eq::{equal, not_equal}

///|
pub extend PopupMenu_OnDismissListener with Hash::{hash_combine, hash}

///|
pub extend PopupMenu_OnDismissListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PopupMenu_OnDismissListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PopupMenu_OnDismissListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PopupMenu_OnDismissListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPopupMenu_OnDismissListener {
  fn as_popup_menu_on_dismiss_listener(Self) -> PopupMenu_OnDismissListener
}

///|
pub impl IsPopupMenu_OnDismissListener for PopupMenu_OnDismissListener with fn as_popup_menu_on_dismiss_listener(
  self,
) {
  self
}

///|
pub extend PopupMenu_OnDismissListener with IsPopupMenu_OnDismissListener::{
  as_popup_menu_on_dismiss_listener,
}

///|
pub impl @JavaLang.IsObject for PopupMenu_OnDismissListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PopupMenu_OnDismissListener with @JavaLang.IsObject::{as_object}

///|
let m_popup_menu_on_dismiss_listener__on_dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/PopupMenu$OnDismissListener", b"onDismiss", b"(Landroidx/appcompat/widget/PopupMenu;)V",
  false,
)

///|
/// Called when the associated menu has been dismissed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/PopupMenu.OnDismissListener#onDismiss(androidx.appcompat.widget.PopupMenu)>
pub fn[T : IsPopupMenu] PopupMenu_OnDismissListener::on_dismiss(
  self : PopupMenu_OnDismissListener,
  menu : T,
) -> Unit {
  m_popup_menu_on_dismiss_listener__on_dismiss.invoke_void_obj(
    self.0,
    menu.as_popup_menu().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PopupMenu_OnDismissListener::cast(
  obj : T,
) -> PopupMenu_OnDismissListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.PopupMenu$OnDismissListener.onDismiss`.
pub fn PopupMenu_OnDismissListener::implement(
  on_dismiss : (PopupMenu?) -> Unit raise?,
) -> PopupMenu_OnDismissListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/PopupMenu$OnDismissListener"],
    (__sig, __args) => {
      if __sig == "onDismiss(Landroidx/appcompat/widget/PopupMenu;)V" &&
        __args.length() >= 1 {
        let __a0 : PopupMenu? = match __args[0] {
          None => None
          Some(obj) => Some(PopupMenu::from_jobject(obj))
        }
        on_dismiss(__a0)
        None
      } else {
        None
      }
    },
  )
  PopupMenu_OnDismissListener::from_jobject(__proxy)
}
