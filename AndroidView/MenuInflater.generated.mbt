/// This class is used to instantiate menu XML files into Menu objects.
/// Docs: <https://developer.android.com/reference/android/view/MenuInflater>
/// java: android.view.MenuInflater
pub struct MenuInflater(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MenuInflater with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MenuInflater with from_jobject(obj) {
  MenuInflater(obj)
}

pub impl @JniRuntime.JavaObject for MenuInflater with static_class_name() {
  Some(b"android/view/MenuInflater")
}

pub impl Eq for MenuInflater with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MenuInflater with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MenuInflater with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MenuInflater with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MenuInflater with Eq::{equal, not_equal}

pub extend MenuInflater with Hash::{hash_combine, hash}

pub extend MenuInflater with Show::{output, to_string}

pub impl @debug.Debug for MenuInflater with to_repr(self) {
  @debug.Repr::opaque_("MenuInflater", @debug.Repr::literal(self.0.to_string()))
}

pub extend MenuInflater with @debug.Debug::{to_repr}

pub(open) trait IsMenuInflater {
  as_menu_inflater(Self) -> MenuInflater
}

pub impl IsMenuInflater for MenuInflater with as_menu_inflater(self) {
  self
}

pub extend MenuInflater with IsMenuInflater::{as_menu_inflater}

pub impl @JavaLang.IsObject for MenuInflater with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MenuInflater with @JavaLang.IsObject::{as_object}

let m_menu_inflater__inflate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/MenuInflater", b"inflate", b"(ILandroid/view/Menu;)V", false)
/// Inflate a menu hierarchy from the specified XML resource.
/// Docs: <https://developer.android.com/reference/android/view/MenuInflater#inflate(int,%20android.view.Menu)>
pub fn[T : IsMenu] MenuInflater::inflate(self : MenuInflater, menu_res : Int, menu : T) -> Unit {
  let args = m_menu_inflater__inflate.borrow_args(2)
  args.set_i32(0, menu_res)
  let held1 = menu.as_menu().as_jobject()
  args.set_obj(1, held1)
  m_menu_inflater__inflate.invoke_void(self.0, args)
  m_menu_inflater__inflate.release_args()
  @JniRuntime.keepalive(held1)
}

let m_menu_inflater__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/MenuInflater", b"<init>", b"(Landroid/content/Context;)V", false)
/// Constructs a menu inflater.
/// Docs: <https://developer.android.com/reference/android/view/MenuInflater#MenuInflater(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MenuInflater::new(context : T) -> MenuInflater {
  let made = m_menu_inflater__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => MenuInflater::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MenuInflater::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] MenuInflater::cast(obj : T) -> MenuInflater? {
  @JniRuntime.cast(obj.as_jobject())
}

