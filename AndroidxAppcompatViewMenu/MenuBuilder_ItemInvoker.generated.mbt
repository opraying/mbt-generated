///|
/// java: androidx.appcompat.view.menu.MenuBuilder$ItemInvoker
/// shell: name only
pub struct MenuBuilder_ItemInvoker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_ItemInvoker with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_ItemInvoker with fn from_jobject(
  obj,
) {
  MenuBuilder_ItemInvoker(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuBuilder_ItemInvoker with fn static_class_name() {
  Some(b"androidx/appcompat/view/menu/MenuBuilder$ItemInvoker")
}

///|
pub impl Eq for MenuBuilder_ItemInvoker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuBuilder_ItemInvoker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuBuilder_ItemInvoker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuBuilder_ItemInvoker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuBuilder_ItemInvoker with Eq::{equal, not_equal}

///|
pub extend MenuBuilder_ItemInvoker with Hash::{hash_combine, hash}

///|
pub extend MenuBuilder_ItemInvoker with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuBuilder_ItemInvoker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MenuBuilder_ItemInvoker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MenuBuilder_ItemInvoker with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuBuilder_ItemInvoker {
  fn as_menu_builder_item_invoker(Self) -> MenuBuilder_ItemInvoker
}

///|
pub impl IsMenuBuilder_ItemInvoker for MenuBuilder_ItemInvoker with fn as_menu_builder_item_invoker(
  self,
) {
  self
}

///|
pub extend MenuBuilder_ItemInvoker with IsMenuBuilder_ItemInvoker::{
  as_menu_builder_item_invoker,
}
