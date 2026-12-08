///|
/// Creates an image that the system displays during the drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder>
/// java: android.view.View$DragShadowBuilder
pub struct View_DragShadowBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_DragShadowBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_DragShadowBuilder with fn from_jobject(
  obj,
) {
  View_DragShadowBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_DragShadowBuilder with fn static_class_name() {
  Some(b"android/view/View$DragShadowBuilder")
}

///|
pub impl Eq for View_DragShadowBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_DragShadowBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_DragShadowBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_DragShadowBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_DragShadowBuilder with Eq::{equal, not_equal}

///|
pub extend View_DragShadowBuilder with Hash::{hash_combine, hash}

///|
pub extend View_DragShadowBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for View_DragShadowBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_DragShadowBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_DragShadowBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_DragShadowBuilder {
  fn as_view_drag_shadow_builder(Self) -> View_DragShadowBuilder
}

///|
pub impl IsView_DragShadowBuilder for View_DragShadowBuilder with fn as_view_drag_shadow_builder(
  self,
) {
  self
}

///|
pub extend View_DragShadowBuilder with IsView_DragShadowBuilder::{
  as_view_drag_shadow_builder,
}

///|
pub impl @JavaLang.IsObject for View_DragShadowBuilder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_DragShadowBuilder with @JavaLang.IsObject::{as_object}

///|
let m_view_drag_shadow_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$DragShadowBuilder", b"<init>", b"()V", false,
)

///|
/// Construct a shadow builder object with no associated View.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder#DragShadowBuilder()>
pub fn View_DragShadowBuilder::new() -> View_DragShadowBuilder {
  let made = m_view_drag_shadow_builder__new.invoke_new_0()
  match made {
    Some(obj) => View_DragShadowBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_DragShadowBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_drag_shadow_builder__new_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$DragShadowBuilder", b"<init>", b"(Landroid/view/View;)V", false,
)

///|
/// Constructs a shadow image builder based on a View.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder#DragShadowBuilder(android.view.View)>
pub fn[T : IsView] View_DragShadowBuilder::new_view(
  view : T,
) -> View_DragShadowBuilder {
  let made = m_view_drag_shadow_builder__new_view.invoke_new_obj(
    view.as_view().as_jobject(),
  )
  match made {
    Some(obj) => View_DragShadowBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_DragShadowBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_drag_shadow_builder__on_draw_shadow : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$DragShadowBuilder", b"onDrawShadow", b"(Landroid/graphics/Canvas;)V",
  false,
)

///|
/// Draws the shadow image.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder#onDrawShadow(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] View_DragShadowBuilder::on_draw_shadow(
  self : View_DragShadowBuilder,
  canvas : T,
) -> Unit {
  m_view_drag_shadow_builder__on_draw_shadow.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
let m_view_drag_shadow_builder__on_provide_shadow_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$DragShadowBuilder", b"onProvideShadowMetrics", b"(Landroid/graphics/Point;Landroid/graphics/Point;)V",
  false,
)

///|
/// Provides the metrics for the shadow image.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder#onProvideShadowMetrics(android.graphics.Point,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsPoint, T1 : @AndroidGraphics.IsPoint] View_DragShadowBuilder::on_provide_shadow_metrics(
  self : View_DragShadowBuilder,
  out_shadow_size : T0,
  out_shadow_touch_point : T1,
) -> Unit {
  m_view_drag_shadow_builder__on_provide_shadow_metrics.invoke_void_obj_obj(
    self.0,
    out_shadow_size.as_point().as_jobject(),
    out_shadow_touch_point.as_point().as_jobject(),
  )
}

///|
let m_view_drag_shadow_builder__view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$DragShadowBuilder", b"getView", b"()Landroid/view/View;", false,
)

///|
/// Returns the View object that had been passed to the `#DragShadowBuilder(View)` constructor.
/// Docs: <https://developer.android.com/reference/android/view/View.DragShadowBuilder#getView()>
pub fn View_DragShadowBuilder::view(self : View_DragShadowBuilder) -> View? {
  let value = m_view_drag_shadow_builder__view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] View_DragShadowBuilder::cast(
  obj : T,
) -> View_DragShadowBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
