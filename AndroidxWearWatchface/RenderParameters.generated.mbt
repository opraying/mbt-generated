///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters>
/// java: androidx.wear.watchface.RenderParameters
pub struct RenderParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters with fn from_jobject(obj) {
  RenderParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderParameters with fn static_class_name() {
  Some(b"androidx/wear/watchface/RenderParameters")
}

///|
pub impl Eq for RenderParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderParameters with Eq::{equal, not_equal}

///|
pub extend RenderParameters with Hash::{hash_combine, hash}

///|
pub extend RenderParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderParameters {
  fn as_render_parameters(Self) -> RenderParameters
}

///|
pub impl IsRenderParameters for RenderParameters with fn as_render_parameters(
  self,
) {
  self
}

///|
pub extend RenderParameters with IsRenderParameters::{as_render_parameters}

///|
pub impl @JavaLang.IsObject for RenderParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderParameters with @JavaLang.IsObject::{as_object}

///|
let f_render_parameters__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/RenderParameters", b"Companion", b"Landroidx/wear/watchface/RenderParameters$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#Companion>
pub fn RenderParameters::get_companion() -> RenderParameters_Companion {
  match f_render_parameters__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RenderParameters_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderParameters_Companion::from_jobject(obj)
  }
}

///|
let f_render_parameters__default_interactive : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/RenderParameters", b"DEFAULT_INTERACTIVE", b"Landroidx/wear/watchface/RenderParameters;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#DEFAULT_INTERACTIVE>
pub fn RenderParameters::get_default_interactive() -> RenderParameters {
  match f_render_parameters__default_interactive.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RenderParameters::from_jobject(obj)
  }
}

///|
let m_render_parameters__draw_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"getDrawMode", b"()Landroidx/wear/watchface/DrawMode;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#getDrawMode()>
pub fn RenderParameters::draw_mode(self : RenderParameters) -> DrawMode {
  let value = m_render_parameters__draw_mode.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DrawMode::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DrawMode::from_jobject(obj)
  }
}

///|
let m_render_parameters__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RenderParameters::equals(
  self : RenderParameters,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_render_parameters__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_render_parameters__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#hashCode()>
pub fn RenderParameters::hash_code(self : RenderParameters) -> Int32 {
  let value = m_render_parameters__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_render_parameters__highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"getHighlightLayer", b"()Landroidx/wear/watchface/RenderParameters$HighlightLayer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#getHighlightLayer()>
pub fn RenderParameters::highlight_layer(
  self : RenderParameters,
) -> RenderParameters_HighlightLayer? {
  let value = m_render_parameters__highlight_layer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RenderParameters_HighlightLayer::from_jobject(obj))
  }
}

///|
let m_render_parameters__is_for_screenshot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"isForScreenshot", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#isForScreenshot()>
pub fn RenderParameters::is_for_screenshot(self : RenderParameters) -> Bool {
  let value = m_render_parameters__is_for_screenshot.invoke_bool_0(self.0)
  value
}

///|
let m_render_parameters__last_complication_tap_down_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"getLastComplicationTapDownEvents",
  b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/TapEvent;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#getLastComplicationTapDownEvents()>
pub fn RenderParameters::last_complication_tap_down_events(
  self : RenderParameters,
) -> @JavaUtil.Map[@JavaLang.Integer, TapEvent] {
  let value = m_render_parameters__last_complication_tap_down_events.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_render_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"<init>", b"(Landroidx/wear/watchface/data/RenderParametersWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#RenderParameters(androidx.wear.watchface.data.RenderParametersWireFormat)>
pub fn[T : @AndroidxWearWatchfaceData.IsRenderParametersWireFormat] RenderParameters::new(
  wire_format : T,
) -> RenderParameters {
  let made = m_render_parameters__new.invoke_new_obj(
    wire_format.as_render_parameters_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => RenderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_parameters__new_draw_mode_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"<init>", b"(Landroidx/wear/watchface/DrawMode;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/DrawMode;Ljava/util/Set<+Landroidx/wear/watchface/style/WatchFaceLayer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#RenderParameters(androidx.wear.watchface.DrawMode,%20java.util.Set)>
pub fn[T0 : IsDrawMode, T1 : @JavaUtil.IsSet] RenderParameters::new_draw_mode_set(
  draw_mode : T0,
  watch_face_layers : T1,
) -> RenderParameters {
  let args = m_render_parameters__new_draw_mode_set.borrow_args(2)
  let held0 = draw_mode.as_draw_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face_layers.as_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_render_parameters__new_draw_mode_set.invoke_new(args)
  m_render_parameters__new_draw_mode_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RenderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_parameters__new_draw_mode_set_highlight_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"<init>", b"(Landroidx/wear/watchface/DrawMode;Ljava/util/Set;Landroidx/wear/watchface/RenderParameters$HighlightLayer;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/DrawMode;Ljava/util/Set<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/RenderParameters$HighlightLayer;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#RenderParameters(androidx.wear.watchface.DrawMode,%20java.util.Set,%20androidx.wear.watchface.RenderParameters.HighlightLayer)>
pub fn[
  T0 : IsDrawMode,
  T1 : @JavaUtil.IsSet,
  T2 : IsRenderParameters_HighlightLayer,
] RenderParameters::new_draw_mode_set_highlight_layer(
  draw_mode : T0,
  watch_face_layers : T1,
  highlight_layer : T2?,
) -> RenderParameters {
  let args = m_render_parameters__new_draw_mode_set_highlight_layer.borrow_args(
    3,
  )
  let held0 = draw_mode.as_draw_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face_layers.as_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = match highlight_layer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_parameters_highlight_layer().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_render_parameters__new_draw_mode_set_highlight_layer.invoke_new(
    args,
  )
  m_render_parameters__new_draw_mode_set_highlight_layer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => RenderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_parameters__new_draw_mode_set_highlight_layer_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"<init>", b"(Landroidx/wear/watchface/DrawMode;Ljava/util/Set;Landroidx/wear/watchface/RenderParameters$HighlightLayer;Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/DrawMode;Ljava/util/Set<+Landroidx/wear/watchface/style/WatchFaceLayer;>;Landroidx/wear/watchface/RenderParameters$HighlightLayer;Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/TapEvent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#RenderParameters(androidx.wear.watchface.DrawMode,%20java.util.Set,%20androidx.wear.watchface.RenderParameters.HighlightLayer,%20java.util.Map)>
pub fn[
  T0 : IsDrawMode,
  T1 : @JavaUtil.IsSet,
  T2 : IsRenderParameters_HighlightLayer,
  T3 : @JavaUtil.IsMap,
] RenderParameters::new_draw_mode_set_highlight_layer_map(
  draw_mode : T0,
  watch_face_layers : T1,
  highlight_layer : T2?,
  last_complication_tap_down_events : T3,
) -> RenderParameters {
  let args = m_render_parameters__new_draw_mode_set_highlight_layer_map.borrow_args(
    4,
  )
  let held0 = draw_mode.as_draw_mode().as_jobject()
  args.set_obj(0, held0)
  let held1 = watch_face_layers.as_set().as_jobject()
  args.set_obj(1, held1)
  let held2 = match highlight_layer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_render_parameters_highlight_layer().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = last_complication_tap_down_events.as_map().as_jobject()
  args.set_obj(3, held3)
  let made = m_render_parameters__new_draw_mode_set_highlight_layer_map.invoke_new(
    args,
  )
  m_render_parameters__new_draw_mode_set_highlight_layer_map.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => RenderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_parameters__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"toWireFormat", b"()Landroidx/wear/watchface/data/RenderParametersWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#toWireFormat()>
pub fn RenderParameters::to_wire_format(
  self : RenderParameters,
) -> @AndroidxWearWatchfaceData.RenderParametersWireFormat {
  let value = m_render_parameters__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceData.RenderParametersWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceData.RenderParametersWireFormat::from_jobject(obj)
  }
}

///|
let m_render_parameters__watch_face_layers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RenderParameters", b"getWatchFaceLayers", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Landroidx/wear/watchface/style/WatchFaceLayer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RenderParameters#getWatchFaceLayers()>
pub fn RenderParameters::watch_face_layers(
  self : RenderParameters,
) -> @JavaUtil.Set[@AndroidxWearWatchfaceStyle.WatchFaceLayer] {
  let value = m_render_parameters__watch_face_layers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderParameters::cast(
  obj : T,
) -> RenderParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
