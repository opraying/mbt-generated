///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication>
/// java: androidx.wear.watchface.CanvasComplication
pub struct CanvasComplication(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CanvasComplication with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplication with fn from_jobject(obj) {
  CanvasComplication(obj)
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplication with fn static_class_name() {
  Some(b"androidx/wear/watchface/CanvasComplication")
}

///|
pub impl Eq for CanvasComplication with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CanvasComplication with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CanvasComplication with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CanvasComplication with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CanvasComplication with Eq::{equal, not_equal}

///|
pub extend CanvasComplication with Hash::{hash_combine, hash}

///|
pub extend CanvasComplication with Show::{output, to_string}

///|
pub impl @debug.Debug for CanvasComplication with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CanvasComplication",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CanvasComplication with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvasComplication {
  fn as_canvas_complication(Self) -> CanvasComplication
}

///|
pub impl IsCanvasComplication for CanvasComplication with fn as_canvas_complication(
  self,
) {
  self
}

///|
pub extend CanvasComplication with IsCanvasComplication::{
  as_canvas_complication,
}

///|
pub impl @JavaLang.IsObject for CanvasComplication with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CanvasComplication with @JavaLang.IsObject::{as_object}

///|
let m_canvas_complication__data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"getData", b"()Landroidx/wear/watchface/complications/data/ComplicationData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#getData()>
pub fn CanvasComplication::data(
  self : CanvasComplication,
) -> @AndroidxWearWatchfaceComplicationsData.ComplicationData {
  let value = m_canvas_complication__data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
        obj,
      )
  }
}

///|
let m_canvas_complication__draw_highlight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"drawHighlight", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;ILjava/time/ZonedDateTime;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#drawHighlight(android.graphics.Canvas,%20android.graphics.Rect,%20int,%20java.time.ZonedDateTime,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T3 : @JavaTime.IsZonedDateTime,
] CanvasComplication::draw_highlight(
  self : CanvasComplication,
  canvas : T0,
  bounds : T1,
  boundsType : Int32,
  zonedDateTime : T3,
  color : Int32,
) -> Unit {
  let args = m_canvas_complication__draw_highlight.borrow_args(5)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, boundsType)
  let held3 = zonedDateTime.as_zoned_date_time().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, color)
  m_canvas_complication__draw_highlight.invoke_void(self.0, args)
  m_canvas_complication__draw_highlight.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_canvas_complication__draw_highlight_bounding_arc : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"drawHighlight", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;ILjava/time/ZonedDateTime;ILandroidx/wear/watchface/BoundingArc;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#drawHighlight(android.graphics.Canvas,%20android.graphics.Rect,%20int,%20java.time.ZonedDateTime,%20int,%20androidx.wear.watchface.BoundingArc)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T3 : @JavaTime.IsZonedDateTime,
  T5 : IsBoundingArc,
] CanvasComplication::draw_highlight_bounding_arc(
  self : CanvasComplication,
  canvas : T0,
  bounds : T1,
  bounds_type : Int32,
  zoned_date_time : T3,
  color : Int32,
  bounding_arc : T5?,
) -> Unit {
  let args = m_canvas_complication__draw_highlight_bounding_arc.borrow_args(6)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, bounds_type)
  let held3 = zoned_date_time.as_zoned_date_time().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, color)
  let held5 = match bounding_arc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bounding_arc().as_jobject()
  }
  args.set_obj(5, held5)
  m_canvas_complication__draw_highlight_bounding_arc.invoke_void(self.0, args)
  m_canvas_complication__draw_highlight_bounding_arc.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
}

///|
let m_canvas_complication__load_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"loadData", b"(Landroidx/wear/watchface/complications/data/ComplicationData;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#loadData(androidx.wear.watchface.complications.data.ComplicationData,%20boolean)>
pub fn[T : @AndroidxWearWatchfaceComplicationsData.IsComplicationData] CanvasComplication::load_data(
  self : CanvasComplication,
  arg0 : T,
  arg1 : Bool,
) -> Unit {
  let args = m_canvas_complication__load_data.borrow_args(2)
  let held0 = arg0.as_complication_data().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, arg1)
  m_canvas_complication__load_data.invoke_void(self.0, args)
  m_canvas_complication__load_data.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_canvas_complication__on_renderer_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"onRendererCreated", b"(Landroidx/wear/watchface/Renderer;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#onRendererCreated(androidx.wear.watchface.Renderer)>
pub fn[T : IsRenderer] CanvasComplication::on_renderer_created(
  self : CanvasComplication,
  renderer : T,
) -> Unit {
  m_canvas_complication__on_renderer_created.invoke_void_obj(
    self.0,
    renderer.as_renderer().as_jobject(),
  )
}

///|
let m_canvas_complication__render : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication", b"render", b"(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/RenderParameters;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication#render(android.graphics.Canvas,%20android.graphics.Rect,%20java.time.ZonedDateTime,%20androidx.wear.watchface.RenderParameters,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaTime.IsZonedDateTime,
  T3 : IsRenderParameters,
] CanvasComplication::render(
  self : CanvasComplication,
  canvas : T0,
  bounds : T1,
  zonedDateTime : T2,
  renderParameters : T3,
  slotId : Int32,
) -> Unit {
  let args = m_canvas_complication__render.borrow_args(5)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = zonedDateTime.as_zoned_date_time().as_jobject()
  args.set_obj(2, held2)
  let held3 = renderParameters.as_render_parameters().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, slotId)
  m_canvas_complication__render.invoke_void(self.0, args)
  m_canvas_complication__render.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn[T : @JniRuntime.JavaObject] CanvasComplication::cast(
  obj : T,
) -> CanvasComplication? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.CanvasComplication`.
pub fn CanvasComplication::implement(
  render? : (
    @AndroidGraphics.Canvas,
    @AndroidGraphics.Rect,
    @JavaTime.ZonedDateTime,
    RenderParameters,
    Int32,
  ) -> Unit raise?,
  draw_highlight? : (
    @AndroidGraphics.Canvas,
    @AndroidGraphics.Rect,
    Int32,
    @JavaTime.ZonedDateTime,
    Int32,
  ) -> Unit raise?,
  data~ : () -> @AndroidxWearWatchfaceComplicationsData.ComplicationData raise?,
  load_data? : (@AndroidxWearWatchfaceComplicationsData.ComplicationData, Bool) -> Unit raise?,
) -> CanvasComplication raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/CanvasComplication"],
    (__sig, __args) => {
      if __sig ==
        "render(Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/time/ZonedDateTime;Landroidx/wear/watchface/RenderParameters;I)V" &&
        __args.length() >= 5 {
        match render {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Canvas = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
            }
            let __a1 : @AndroidGraphics.Rect = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
            }
            let __a2 : @JavaTime.ZonedDateTime = match __args[2] {
              None => {
                @JniRuntime.abort_null()
                @JavaTime.ZonedDateTime::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaTime.ZonedDateTime::from_jobject(obj)
            }
            let __a3 : RenderParameters = match __args[3] {
              None => {
                @JniRuntime.abort_null()
                RenderParameters::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => RenderParameters::from_jobject(obj)
            }
            let __a4 = @JniRuntime.unbox_int(__args[4])
            __cb(__a0, __a1, __a2, __a3, __a4)
            None
          }
        }
      } else if __sig ==
        "drawHighlight(Landroid/graphics/Canvas;Landroid/graphics/Rect;ILjava/time/ZonedDateTime;I)V" &&
        __args.length() >= 5 {
        match draw_highlight {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidGraphics.Canvas = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.Canvas::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidGraphics.Canvas::from_jobject(obj)
            }
            let __a1 : @AndroidGraphics.Rect = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @AndroidGraphics.Rect::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidGraphics.Rect::from_jobject(obj)
            }
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 : @JavaTime.ZonedDateTime = match __args[3] {
              None => {
                @JniRuntime.abort_null()
                @JavaTime.ZonedDateTime::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaTime.ZonedDateTime::from_jobject(obj)
            }
            let __a4 = @JniRuntime.unbox_int(__args[4])
            __cb(__a0, __a1, __a2, __a3, __a4)
            None
          }
        }
      } else if __sig ==
        "getData()Landroidx/wear/watchface/complications/data/ComplicationData;" {
        Some(data().as_jobject())
      } else if __sig ==
        "loadData(Landroidx/wear/watchface/complications/data/ComplicationData;Z)V" &&
        __args.length() >= 2 {
        match load_data {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidxWearWatchfaceComplicationsData.ComplicationData = match
              __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
                  @JniRuntime.null_object(),
                )
              }
              Some(obj) =>
                @AndroidxWearWatchfaceComplicationsData.ComplicationData::from_jobject(
                  obj,
                )
            }
            let __a1 = @JniRuntime.unbox_bool(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else {
        None
      }
    },
  )
  CanvasComplication::from_jobject(__proxy)
}
