///|
/// Factory for creating a CanvasComplication.
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplicationFactory>
/// java: androidx.wear.watchface.CanvasComplicationFactory
pub struct CanvasComplicationFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CanvasComplicationFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplicationFactory with fn from_jobject(
  obj,
) {
  CanvasComplicationFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplicationFactory with fn static_class_name() {
  Some(b"androidx/wear/watchface/CanvasComplicationFactory")
}

///|
pub impl Eq for CanvasComplicationFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CanvasComplicationFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CanvasComplicationFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CanvasComplicationFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CanvasComplicationFactory with Eq::{equal, not_equal}

///|
pub extend CanvasComplicationFactory with Hash::{hash_combine, hash}

///|
pub extend CanvasComplicationFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for CanvasComplicationFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CanvasComplicationFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CanvasComplicationFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvasComplicationFactory {
  fn as_canvas_complication_factory(Self) -> CanvasComplicationFactory
}

///|
pub impl IsCanvasComplicationFactory for CanvasComplicationFactory with fn as_canvas_complication_factory(
  self,
) {
  self
}

///|
pub extend CanvasComplicationFactory with IsCanvasComplicationFactory::{
  as_canvas_complication_factory,
}

///|
pub impl @JavaLang.IsObject for CanvasComplicationFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CanvasComplicationFactory with @JavaLang.IsObject::{as_object}

///|
let m_canvas_complication_factory__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplicationFactory", b"create", b"(Landroidx/wear/watchface/WatchState;Landroidx/wear/watchface/CanvasComplication$InvalidateCallback;)Landroidx/wear/watchface/CanvasComplication;",
  false,
)

///|
/// Creates a CanvasComplication.
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplicationFactory#create(androidx.wear.watchface.WatchState,%20androidx.wear.watchface.CanvasComplication.InvalidateCallback)>
pub fn[T0 : IsWatchState, T1 : IsCanvasComplication_InvalidateCallback] CanvasComplicationFactory::create(
  self : CanvasComplicationFactory,
  watch_state : T0,
  invalidate_callback : T1,
) -> CanvasComplication {
  let value = m_canvas_complication_factory__create.invoke_obj_obj_obj(
    self.0,
    watch_state.as_watch_state().as_jobject(),
    invalidate_callback
    .as_canvas_complication_invalidate_callback()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CanvasComplication::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CanvasComplication::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CanvasComplicationFactory::cast(
  obj : T,
) -> CanvasComplicationFactory? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.CanvasComplicationFactory.create`.
pub fn CanvasComplicationFactory::implement(
  create : (WatchState, CanvasComplication_InvalidateCallback) -> CanvasComplication raise?,
) -> CanvasComplicationFactory raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/CanvasComplicationFactory"],
    (__sig, __args) => {
      if __sig ==
        "create(Landroidx/wear/watchface/WatchState;Landroidx/wear/watchface/CanvasComplication$InvalidateCallback;)Landroidx/wear/watchface/CanvasComplication;" &&
        __args.length() >= 2 {
        let __a0 : WatchState = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            WatchState::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => WatchState::from_jobject(obj)
        }
        let __a1 : CanvasComplication_InvalidateCallback = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            CanvasComplication_InvalidateCallback::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => CanvasComplication_InvalidateCallback::from_jobject(obj)
        }
        Some(create(__a0, __a1).as_jobject())
      } else {
        None
      }
    },
  )
  CanvasComplicationFactory::from_jobject(__proxy)
}
