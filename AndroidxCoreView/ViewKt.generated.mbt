///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt>
/// java: androidx.core.view.ViewKt
pub struct ViewKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn from_jobject(obj) {
  ViewKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewKt with fn static_class_name() {
  Some(b"androidx/core/view/ViewKt")
}

///|
pub impl Eq for ViewKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewKt with Eq::{equal, not_equal}

///|
pub extend ViewKt with Hash::{hash_combine, hash}

///|
pub extend ViewKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewKt with fn to_repr(self) {
  @debug.Repr::opaque_("ViewKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewKt {
  fn as_view_kt(Self) -> ViewKt
}

///|
pub impl IsViewKt for ViewKt with fn as_view_kt(self) {
  self
}

///|
pub extend ViewKt with IsViewKt::{as_view_kt}

///|
pub impl @JavaLang.IsObject for ViewKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewKt with @JavaLang.IsObject::{as_object}

///|
let m_view_kt__do_on_attach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"doOnAttach", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#doOnAttach(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::do_on_attach(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_kt__do_on_attach.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_kt__do_on_attach.invoke_static_void(args)
  m_view_kt__do_on_attach.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_kt__do_on_detach : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"doOnDetach", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#doOnDetach(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::do_on_detach(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_kt__do_on_detach.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_kt__do_on_detach.invoke_static_void(args)
  m_view_kt__do_on_detach.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_kt__do_on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"doOnLayout", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#doOnLayout(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::do_on_layout(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_kt__do_on_layout.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_kt__do_on_layout.invoke_static_void(args)
  m_view_kt__do_on_layout.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_kt__do_on_next_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"doOnNextLayout", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#doOnNextLayout(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::do_on_next_layout(
  receiver : T0,
  action : T1,
) -> Unit {
  let args = m_view_kt__do_on_next_layout.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_kt__do_on_next_layout.invoke_static_void(args)
  m_view_kt__do_on_next_layout.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_kt__do_on_pre_draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"doOnPreDraw", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)Landroidx/core/view/OneShotPreDrawListener;",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/View;Lkotlin/Unit;>;)Landroidx/core/view/OneShotPreDrawListener;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#doOnPreDraw(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::do_on_pre_draw(
  receiver : T0,
  action : T1,
) -> OneShotPreDrawListener {
  let args = m_view_kt__do_on_pre_draw.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = action.as_function1().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_kt__do_on_pre_draw.invoke_static_obj(args)
  m_view_kt__do_on_pre_draw.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      OneShotPreDrawListener::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OneShotPreDrawListener::from_jobject(obj)
  }
}

///|
let m_view_kt__draw_to_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"drawToBitmap", b"(Landroid/view/View;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#drawToBitmap(android.view.View,%20android.graphics.Bitmap.Config)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidGraphics.IsBitmap_Config] ViewKt::draw_to_bitmap(
  receiver : T0,
  config : T1,
) -> @AndroidGraphics.Bitmap {
  let args = m_view_kt__draw_to_bitmap.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_bitmap_config().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_kt__draw_to_bitmap.invoke_static_obj(args)
  m_view_kt__draw_to_bitmap.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.Bitmap::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.Bitmap::from_jobject(obj)
  }
}

///|
let m_view_kt__get_all_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getAllViews", b"(Landroid/view/View;)Lkotlin/sequences/Sequence;",
  true,
)

///|
/// signature: (Landroid/view/View;)Lkotlin/sequences/Sequence<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getAllViews(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_all_views(
  receiver : T,
) -> @KotlinSequences.Sequence[@AndroidView.View] {
  let value = m_view_kt__get_all_views.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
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
let m_view_kt__get_ancestors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getAncestors", b"(Landroid/view/View;)Lkotlin/sequences/Sequence;",
  true,
)

///|
/// signature: (Landroid/view/View;)Lkotlin/sequences/Sequence<Landroid/view/ViewParent;>;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getAncestors(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_ancestors(
  receiver : T,
) -> @KotlinSequences.Sequence[@AndroidView.ViewParent] {
  let value = m_view_kt__get_ancestors.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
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
let m_view_kt__get_margin_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginBottom", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginBottom(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_bottom(
  receiver : T,
) -> Int32 {
  let value = m_view_kt__get_margin_bottom.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__get_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginEnd", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginEnd(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_end(receiver : T) -> Int32 {
  let value = m_view_kt__get_margin_end.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__get_margin_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginLeft", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginLeft(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_left(receiver : T) -> Int32 {
  let value = m_view_kt__get_margin_left.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__get_margin_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginRight", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginRight(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_right(receiver : T) -> Int32 {
  let value = m_view_kt__get_margin_right.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__get_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginStart", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginStart(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_start(receiver : T) -> Int32 {
  let value = m_view_kt__get_margin_start.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__get_margin_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"getMarginTop", b"(Landroid/view/View;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#getMarginTop(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::get_margin_top(receiver : T) -> Int32 {
  let value = m_view_kt__get_margin_top.invoke_static_i32_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__is_gone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"isGone", b"(Landroid/view/View;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#isGone(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::is_gone(receiver : T) -> Bool {
  let value = m_view_kt__is_gone.invoke_static_bool_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__is_invisible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"isInvisible", b"(Landroid/view/View;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#isInvisible(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::is_invisible(receiver : T) -> Bool {
  let value = m_view_kt__is_invisible.invoke_static_bool_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__is_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"isVisible", b"(Landroid/view/View;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#isVisible(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewKt::is_visible(receiver : T) -> Bool {
  let value = m_view_kt__is_visible.invoke_static_bool_obj(
    receiver.as_view().as_jobject(),
  )
  value
}

///|
let m_view_kt__post_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"postDelayed", b"(Landroid/view/View;JLkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;",
  true,
)

///|
/// signature: (Landroid/view/View;JLkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Ljava/lang/Runnable;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#postDelayed(android.view.View,%20long,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : @AndroidView.IsView, T2 : @KotlinJvmFunctions.IsFunction0] ViewKt::post_delayed(
  receiver : T0,
  delay_in_millis : Int64,
  action : T2,
) -> @JavaLang.Runnable {
  let args = m_view_kt__post_delayed.borrow_args(3)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_in_millis)
  let held2 = action.as_function0().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_kt__post_delayed.invoke_static_obj(args)
  m_view_kt__post_delayed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
let m_view_kt__post_on_animation_delayed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"postOnAnimationDelayed", b"(Landroid/view/View;JLkotlin/jvm/functions/Function0;)Ljava/lang/Runnable;",
  true,
)

///|
/// signature: (Landroid/view/View;JLkotlin/jvm/functions/Function0<Lkotlin/Unit;>;)Ljava/lang/Runnable;
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#postOnAnimationDelayed(android.view.View,%20long,%20kotlin.jvm.functions.Function0)>
pub fn[T0 : @AndroidView.IsView, T2 : @KotlinJvmFunctions.IsFunction0] ViewKt::post_on_animation_delayed(
  receiver : T0,
  delay_in_millis : Int64,
  action : T2,
) -> @JavaLang.Runnable {
  let args = m_view_kt__post_on_animation_delayed.borrow_args(3)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, delay_in_millis)
  let held2 = action.as_function0().as_jobject()
  args.set_obj(2, held2)
  let value = m_view_kt__post_on_animation_delayed.invoke_static_obj(args)
  m_view_kt__post_on_animation_delayed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Runnable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Runnable::from_jobject(obj)
  }
}

///|
let m_view_kt__set_gone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"setGone", b"(Landroid/view/View;Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#setGone(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewKt::set_gone(
  receiver : T,
  value : Bool,
) -> Unit {
  let args = m_view_kt__set_gone.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, value)
  m_view_kt__set_gone.invoke_static_void(args)
  m_view_kt__set_gone.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_kt__set_invisible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"setInvisible", b"(Landroid/view/View;Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#setInvisible(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewKt::set_invisible(
  receiver : T,
  value : Bool,
) -> Unit {
  let args = m_view_kt__set_invisible.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, value)
  m_view_kt__set_invisible.invoke_static_void(args)
  m_view_kt__set_invisible.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_kt__set_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"setPadding", b"(Landroid/view/View;I)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#setPadding(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] ViewKt::set_padding(
  receiver : T,
  size : Int32,
) -> Unit {
  let args = m_view_kt__set_padding.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  m_view_kt__set_padding.invoke_static_void(args)
  m_view_kt__set_padding.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_kt__set_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"setVisible", b"(Landroid/view/View;Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#setVisible(android.view.View,%20boolean)>
pub fn[T : @AndroidView.IsView] ViewKt::set_visible(
  receiver : T,
  value : Bool,
) -> Unit {
  let args = m_view_kt__set_visible.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, value)
  m_view_kt__set_visible.invoke_static_void(args)
  m_view_kt__set_visible.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_kt__update_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"updateLayoutParams", b"(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V",
  true,
)

///|
/// signature: (Landroid/view/View;Lkotlin/jvm/functions/Function1<-Landroid/view/ViewGroup$LayoutParams;Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#updateLayoutParams(android.view.View,%20kotlin.jvm.functions.Function1)>
pub fn[T0 : @AndroidView.IsView, T1 : @KotlinJvmFunctions.IsFunction1] ViewKt::update_layout_params(
  receiver : T0,
  block : T1,
) -> Unit {
  let args = m_view_kt__update_layout_params.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = block.as_function1().as_jobject()
  args.set_obj(1, held1)
  m_view_kt__update_layout_params.invoke_static_void(args)
  m_view_kt__update_layout_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_kt__update_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"updatePadding", b"(Landroid/view/View;IIII)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#updatePadding(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewKt::update_padding(
  receiver : T,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_kt__update_padding.borrow_args(5)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_view_kt__update_padding.invoke_static_void(args)
  m_view_kt__update_padding.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_view_kt__update_padding_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewKt", b"updatePaddingRelative", b"(Landroid/view/View;IIII)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewKt#updatePaddingRelative(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] ViewKt::update_padding_relative(
  receiver : T,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_view_kt__update_padding_relative.borrow_args(5)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, top)
  args.set_i32(3, end)
  args.set_i32(4, bottom)
  m_view_kt__update_padding_relative.invoke_static_void(args)
  m_view_kt__update_padding_relative.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewKt::cast(obj : T) -> ViewKt? {
  @JniRuntime.cast(obj.as_jobject())
}
