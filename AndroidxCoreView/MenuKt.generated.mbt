///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt>
/// java: androidx.core.view.MenuKt
pub struct MenuKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MenuKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MenuKt with fn from_jobject(obj) {
  MenuKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for MenuKt with fn static_class_name() {
  Some(b"androidx/core/view/MenuKt")
}

///|
pub impl Eq for MenuKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MenuKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MenuKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MenuKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MenuKt with Eq::{equal, not_equal}

///|
pub extend MenuKt with Hash::{hash_combine, hash}

///|
pub extend MenuKt with Show::{output, to_string}

///|
pub impl @debug.Debug for MenuKt with fn to_repr(self) {
  @debug.Repr::opaque_("MenuKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MenuKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsMenuKt {
  fn as_menu_kt(Self) -> MenuKt
}

///|
pub impl IsMenuKt for MenuKt with fn as_menu_kt(self) {
  self
}

///|
pub extend MenuKt with IsMenuKt::{as_menu_kt}

///|
pub impl @JavaLang.IsObject for MenuKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MenuKt with @JavaLang.IsObject::{as_object}

///|
let m_menu_kt__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"contains", b"(Landroid/view/Menu;Landroid/view/MenuItem;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#contains(android.view.Menu,%20android.view.MenuItem)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuItem] MenuKt::contains(
  receiver : T0,
  item : T1,
) -> Bool {
  let args = m_menu_kt__contains.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  let value = m_menu_kt__contains.invoke_static_bool(args)
  m_menu_kt__contains.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_menu_kt__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"forEach", b"(Landroid/view/Menu;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/Menu;Lkotlin/jvm/functions/Function1<-Landroid/view/MenuItem;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#forEach(android.view.Menu,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @KotlinJvmFunctions.IsFunction1] MenuKt::for_each(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_menu_kt__for_each.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_menu_kt__for_each.invoke_static_void(args)
  m_menu_kt__for_each.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_kt__for_each_indexed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"forEachIndexed", b"(Landroid/view/Menu;Lkotlin/jvm/functions/Function2;)V",
  true,
)

///|
/// signature: (Landroid/view/Menu;Lkotlin/jvm/functions/Function2<-Ljava/lang/Integer;-Landroid/view/MenuItem;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#forEachIndexed(android.view.Menu,%20kotlin.jvm.functions.Function2)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @KotlinJvmFunctions.IsFunction2] MenuKt::for_each_indexed(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_menu_kt__for_each_indexed.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function2().as_jobject()
  args.set_obj(1, held1)
  m_menu_kt__for_each_indexed.invoke_static_void(args)
  m_menu_kt__for_each_indexed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_kt__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"get", b"(Landroid/view/Menu;I)Landroid/view/MenuItem;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#get(android.view.Menu,%20int)>
pub fn[T : @AndroidView.IsMenu] MenuKt::get(
  receiver : T,
  index : Int32,
) -> @AndroidView.MenuItem {
  let args = m_menu_kt__get.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_menu_kt__get.invoke_static_obj(args)
  m_menu_kt__get.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.MenuItem::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.MenuItem::from_jobject(obj)
  }
}

///|
let m_menu_kt__get_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"getChildren", b"(Landroid/view/Menu;)Lkotlin/sequences/Sequence;",
  true,
)

///|
/// signature: (Landroid/view/Menu;)Lkotlin/sequences/Sequence<Landroid/view/MenuItem;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#getChildren(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuKt::get_children(
  receiver : T,
) -> @KotlinSequences.Sequence[@AndroidView.MenuItem] {
  let value = m_menu_kt__get_children.invoke_static_obj_obj(
    receiver.as_menu().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinSequences.Sequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinSequences.Sequence::from_jobject(obj)
  }
}

///|
let m_menu_kt__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"getSize", b"(Landroid/view/Menu;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#getSize(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuKt::get_size(receiver : T) -> Int32 {
  let value = m_menu_kt__get_size.invoke_static_i32_obj(
    receiver.as_menu().as_jobject(),
  )
  value
}

///|
let m_menu_kt__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"isEmpty", b"(Landroid/view/Menu;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#isEmpty(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuKt::is_empty(receiver : T) -> Bool {
  let value = m_menu_kt__is_empty.invoke_static_bool_obj(
    receiver.as_menu().as_jobject(),
  )
  value
}

///|
let m_menu_kt__is_not_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"isNotEmpty", b"(Landroid/view/Menu;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#isNotEmpty(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuKt::is_not_empty(receiver : T) -> Bool {
  let value = m_menu_kt__is_not_empty.invoke_static_bool_obj(
    receiver.as_menu().as_jobject(),
  )
  value
}

///|
let m_menu_kt__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"iterator", b"(Landroid/view/Menu;)Ljava/util/Iterator;",
  true,
)

///|
/// signature: (Landroid/view/Menu;)Ljava/util/Iterator<Landroid/view/MenuItem;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#iterator(android.view.Menu)>
pub fn[T : @AndroidView.IsMenu] MenuKt::iterator(
  receiver : T,
) -> @JavaUtil.Iterator[@AndroidView.MenuItem] {
  let value = m_menu_kt__iterator.invoke_static_obj_obj(
    receiver.as_menu().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Iterator::from_jobject(obj)
  }
}

///|
let m_menu_kt__minus_assign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"minusAssign", b"(Landroid/view/Menu;Landroid/view/MenuItem;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#minusAssign(android.view.Menu,%20android.view.MenuItem)>
pub fn[T0 : @AndroidView.IsMenu, T1 : @AndroidView.IsMenuItem] MenuKt::minus_assign(
  receiver : T0,
  item : T1,
) -> Unit {
  let args = m_menu_kt__minus_assign.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  let held1 = item.as_menu_item().as_jobject()
  args.set_obj(1, held1)
  m_menu_kt__minus_assign.invoke_static_void(args)
  m_menu_kt__minus_assign.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_menu_kt__remove_item_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MenuKt", b"removeItemAt", b"(Landroid/view/Menu;I)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MenuKt#removeItemAt(android.view.Menu,%20int)>
pub fn[T : @AndroidView.IsMenu] MenuKt::remove_item_at(
  receiver : T,
  index : Int32,
) -> Unit {
  let args = m_menu_kt__remove_item_at.borrow_args(2)
  let held0 = receiver.as_menu().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  m_menu_kt__remove_item_at.invoke_static_void(args)
  m_menu_kt__remove_item_at.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MenuKt::cast(obj : T) -> MenuKt? {
  @JniRuntime.cast(obj.as_jobject())
}
