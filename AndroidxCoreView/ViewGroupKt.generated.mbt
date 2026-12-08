///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt>
/// java: androidx.core.view.ViewGroupKt
pub struct ViewGroupKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroupKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupKt with fn from_jobject(obj) {
  ViewGroupKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroupKt with fn static_class_name() {
  Some(b"androidx/core/view/ViewGroupKt")
}

///|
pub impl Eq for ViewGroupKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroupKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroupKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroupKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroupKt with Eq::{equal, not_equal}

///|
pub extend ViewGroupKt with Hash::{hash_combine, hash}

///|
pub extend ViewGroupKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroupKt with fn to_repr(self) {
  @debug.Repr::opaque_("ViewGroupKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewGroupKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroupKt {
  fn as_view_group_kt(Self) -> ViewGroupKt
}

///|
pub impl IsViewGroupKt for ViewGroupKt with fn as_view_group_kt(self) {
  self
}

///|
pub extend ViewGroupKt with IsViewGroupKt::{as_view_group_kt}

///|
pub impl @JavaLang.IsObject for ViewGroupKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroupKt with @JavaLang.IsObject::{as_object}

///|
let m_view_group_kt__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"contains", b"(Landroid/view/ViewGroup;Landroid/view/View;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#contains(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] ViewGroupKt::contains(
  receiver : T0,
  view : T1,
) -> Bool {
  let args = m_view_group_kt__contains.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_group_kt__contains.invoke_static_bool(args)
  m_view_group_kt__contains.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_view_group_kt__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"forEach", b"(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#forEach(android.view.ViewGroup,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @KotlinJvmFunctions.IsFunction1] ViewGroupKt::for_each(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_group_kt__for_each.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_group_kt__for_each.invoke_static_void(args)
  m_view_group_kt__for_each.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group_kt__for_each_indexed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"forEachIndexed", b"(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;)V",
  true,
)

///|
/// signature: (Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2<-Ljava/lang/Integer;-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#forEachIndexed(android.view.ViewGroup,%20kotlin.jvm.functions.Function2)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @KotlinJvmFunctions.IsFunction2] ViewGroupKt::for_each_indexed(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_group_kt__for_each_indexed.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function2().as_jobject()
  args.set_obj(1, held1)
  m_view_group_kt__for_each_indexed.invoke_static_void(args)
  m_view_group_kt__for_each_indexed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group_kt__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"get", b"(Landroid/view/ViewGroup;I)Landroid/view/View;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#get(android.view.ViewGroup,%20int)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::get(
  receiver : T,
  index : Int32,
) -> @AndroidView.View {
  let args = m_view_group_kt__get.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_view_group_kt__get.invoke_static_obj(args)
  m_view_group_kt__get.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.View::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.View::from_jobject(obj)
  }
}

///|
let m_view_group_kt__get_children : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"getChildren", b"(Landroid/view/ViewGroup;)Lkotlin/sequences/Sequence;",
  true,
)

///|
/// signature: (Landroid/view/ViewGroup;)Lkotlin/sequences/Sequence<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#getChildren(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::get_children(
  receiver : T,
) -> @KotlinSequences.Sequence[@AndroidView.View] {
  let value = m_view_group_kt__get_children.invoke_static_obj_obj(
    receiver.as_view_group().as_jobject(),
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
let m_view_group_kt__get_descendants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"getDescendants", b"(Landroid/view/ViewGroup;)Lkotlin/sequences/Sequence;",
  true,
)

///|
/// signature: (Landroid/view/ViewGroup;)Lkotlin/sequences/Sequence<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#getDescendants(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::get_descendants(
  receiver : T,
) -> @KotlinSequences.Sequence[@AndroidView.View] {
  let value = m_view_group_kt__get_descendants.invoke_static_obj_obj(
    receiver.as_view_group().as_jobject(),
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
let m_view_group_kt__get_indices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"getIndices", b"(Landroid/view/ViewGroup;)Lkotlin/ranges/IntRange;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#getIndices(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::get_indices(
  receiver : T,
) -> @KotlinRanges.IntRange {
  let value = m_view_group_kt__get_indices.invoke_static_obj_obj(
    receiver.as_view_group().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinRanges.IntRange::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinRanges.IntRange::from_jobject(obj)
  }
}

///|
let m_view_group_kt__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"getSize", b"(Landroid/view/ViewGroup;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#getSize(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::get_size(
  receiver : T,
) -> Int32 {
  let value = m_view_group_kt__get_size.invoke_static_i32_obj(
    receiver.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_kt__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"isEmpty", b"(Landroid/view/ViewGroup;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#isEmpty(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::is_empty(
  receiver : T,
) -> Bool {
  let value = m_view_group_kt__is_empty.invoke_static_bool_obj(
    receiver.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_kt__is_not_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"isNotEmpty", b"(Landroid/view/ViewGroup;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#isNotEmpty(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::is_not_empty(
  receiver : T,
) -> Bool {
  let value = m_view_group_kt__is_not_empty.invoke_static_bool_obj(
    receiver.as_view_group().as_jobject(),
  )
  value
}

///|
let m_view_group_kt__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"iterator", b"(Landroid/view/ViewGroup;)Ljava/util/Iterator;",
  true,
)

///|
/// signature: (Landroid/view/ViewGroup;)Ljava/util/Iterator<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#iterator(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] ViewGroupKt::iterator(
  receiver : T,
) -> @JavaUtil.Iterator[@AndroidView.View] {
  let value = m_view_group_kt__iterator.invoke_static_obj_obj(
    receiver.as_view_group().as_jobject(),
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
let m_view_group_kt__minus_assign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"minusAssign", b"(Landroid/view/ViewGroup;Landroid/view/View;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#minusAssign(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] ViewGroupKt::minus_assign(
  receiver : T0,
  view : T1,
) -> Unit {
  let args = m_view_group_kt__minus_assign.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_group_kt__minus_assign.invoke_static_void(args)
  m_view_group_kt__minus_assign.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group_kt__plus_assign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"plusAssign", b"(Landroid/view/ViewGroup;Landroid/view/View;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#plusAssign(android.view.ViewGroup,%20android.view.View)>
pub fn[T0 : @AndroidView.IsViewGroup, T1 : @AndroidView.IsView] ViewGroupKt::plus_assign(
  receiver : T0,
  view : T1,
) -> Unit {
  let args = m_view_group_kt__plus_assign.borrow_args(2)
  let held0 = receiver.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_group_kt__plus_assign.invoke_static_void(args)
  m_view_group_kt__plus_assign.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_group_kt__set_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"setMargins", b"(Landroid/view/ViewGroup$MarginLayoutParams;I)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#setMargins(android.view.ViewGroup.MarginLayoutParams,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] ViewGroupKt::set_margins(
  receiver : T,
  size : Int32,
) -> Unit {
  let args = m_view_group_kt__set_margins.borrow_args(2)
  let held0 = receiver.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  m_view_group_kt__set_margins.invoke_static_void(args)
  m_view_group_kt__set_margins.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group_kt__update_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"updateMargins", b"(Landroid/view/ViewGroup$MarginLayoutParams;IIII)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#updateMargins(android.view.ViewGroup.MarginLayoutParams,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] ViewGroupKt::update_margins(
  receiver : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_group_kt__update_margins.borrow_args(5)
  let held0 = receiver.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_view_group_kt__update_margins.invoke_static_void(args)
  m_view_group_kt__update_margins.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_group_kt__update_margins_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewGroupKt", b"updateMarginsRelative", b"(Landroid/view/ViewGroup$MarginLayoutParams;IIII)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewGroupKt#updateMarginsRelative(android.view.ViewGroup.MarginLayoutParams,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] ViewGroupKt::update_margins_relative(
  receiver : T,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_group_kt__update_margins_relative.borrow_args(5)
  let held0 = receiver.as_view_group_margin_layout_params().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, top)
  args.set_i32(3, end)
  args.set_i32(4, bottom)
  m_view_group_kt__update_margins_relative.invoke_static_void(args)
  m_view_group_kt__update_margins_relative.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroupKt::cast(obj : T) -> ViewGroupKt? {
  @JniRuntime.cast(obj.as_jobject())
}
