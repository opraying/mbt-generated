///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat>
/// java: androidx.activity.BackEventCompat
pub struct BackEventCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackEventCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackEventCompat with fn from_jobject(obj) {
  BackEventCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackEventCompat with fn static_class_name() {
  Some(b"androidx/activity/BackEventCompat")
}

///|
pub impl Eq for BackEventCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackEventCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackEventCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackEventCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackEventCompat with Eq::{equal, not_equal}

///|
pub extend BackEventCompat with Hash::{hash_combine, hash}

///|
pub extend BackEventCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for BackEventCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackEventCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackEventCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackEventCompat {
  fn as_back_event_compat(Self) -> BackEventCompat
}

///|
pub impl IsBackEventCompat for BackEventCompat with fn as_back_event_compat(
  self,
) {
  self
}

///|
pub extend BackEventCompat with IsBackEventCompat::{as_back_event_compat}

///|
pub impl @JavaLang.IsObject for BackEventCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackEventCompat with @JavaLang.IsObject::{as_object}

///|
let f_back_event_compat__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/BackEventCompat", b"Companion", b"Landroidx/activity/BackEventCompat$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#Companion>
pub fn BackEventCompat::get_companion() -> BackEventCompat_Companion {
  match f_back_event_compat__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      BackEventCompat_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BackEventCompat_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#EDGE_LEFT>
pub const BackEventCompat_EDGE_LEFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#EDGE_NONE>
pub const BackEventCompat_EDGE_NONE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#EDGE_RIGHT>
pub const BackEventCompat_EDGE_RIGHT : Int32 = 1

///|
let m_back_event_compat__frame_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"getFrameTimeMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#getFrameTimeMillis()>
pub fn BackEventCompat::frame_time_millis(self : BackEventCompat) -> Int64 {
  let value = m_back_event_compat__frame_time_millis.invoke_i64_0(self.0)
  value
}

///|
let m_back_event_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"<init>", b"(Landroid/window/BackEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#BackEventCompat(android.window.BackEvent)>
pub fn[T : @AndroidWindow.IsBackEvent] BackEventCompat::new(
  back_event : T,
) -> BackEventCompat {
  let made = m_back_event_compat__new.invoke_new_obj(
    back_event.as_back_event().as_jobject(),
  )
  match made {
    Some(obj) => BackEventCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackEventCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_back_event_compat__new_float_float_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"<init>", b"(FFFI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#BackEventCompat(float,%20float,%20float,%20int)>
pub fn BackEventCompat::new_float_float_float_int(
  touch_x : Float,
  touch_y : Float,
  progress : Float,
  swipe_edge : Int32,
) -> BackEventCompat {
  let args = m_back_event_compat__new_float_float_float_int.borrow_args(4)
  args.set_f32(0, touch_x)
  args.set_f32(1, touch_y)
  args.set_f32(2, progress)
  args.set_i32(3, swipe_edge)
  let made = m_back_event_compat__new_float_float_float_int.invoke_new(args)
  m_back_event_compat__new_float_float_float_int.release_args()
  match made {
    Some(obj) => BackEventCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackEventCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_back_event_compat__new_float_float_float_int_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"<init>", b"(FFFIJ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#BackEventCompat(float,%20float,%20float,%20int,%20long)>
pub fn BackEventCompat::new_float_float_float_int_long(
  touch_x : Float,
  touch_y : Float,
  progress : Float,
  swipe_edge : Int32,
  frame_time_millis : Int64,
) -> BackEventCompat {
  let args = m_back_event_compat__new_float_float_float_int_long.borrow_args(5)
  args.set_f32(0, touch_x)
  args.set_f32(1, touch_y)
  args.set_f32(2, progress)
  args.set_i32(3, swipe_edge)
  args.set_i64(4, frame_time_millis)
  let made = m_back_event_compat__new_float_float_float_int_long.invoke_new(
    args,
  )
  m_back_event_compat__new_float_float_float_int_long.release_args()
  match made {
    Some(obj) => BackEventCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackEventCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_back_event_compat__new_navigation_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"<init>", b"(Landroidx/navigationevent/NavigationEvent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#BackEventCompat(androidx.navigationevent.NavigationEvent)>
pub fn[T : @AndroidxNavigationevent.IsNavigationEvent] BackEventCompat::new_navigation_event(
  navigation_event : T,
) -> BackEventCompat {
  let made = m_back_event_compat__new_navigation_event.invoke_new_obj(
    navigation_event.as_navigation_event().as_jobject(),
  )
  match made {
    Some(obj) => BackEventCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackEventCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_back_event_compat__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"getProgress", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#getProgress()>
pub fn BackEventCompat::progress(self : BackEventCompat) -> Float {
  let value = m_back_event_compat__progress.invoke_f32_0(self.0)
  value
}

///|
let m_back_event_compat__swipe_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"getSwipeEdge", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#getSwipeEdge()>
pub fn BackEventCompat::swipe_edge(self : BackEventCompat) -> Int32 {
  let value = m_back_event_compat__swipe_edge.invoke_i32_0(self.0)
  value
}

///|
let m_back_event_compat__to_back_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"toBackEvent", b"()Landroid/window/BackEvent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#toBackEvent()>
pub fn BackEventCompat::to_back_event(
  self : BackEventCompat,
) -> @AndroidWindow.BackEvent {
  let value = m_back_event_compat__to_back_event.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWindow.BackEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWindow.BackEvent::from_jobject(obj)
  }
}

///|
let m_back_event_compat__to_navigation_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"toNavigationEvent", b"()Landroidx/navigationevent/NavigationEvent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#toNavigationEvent()>
pub fn BackEventCompat::to_navigation_event(
  self : BackEventCompat,
) -> @AndroidxNavigationevent.NavigationEvent {
  let value = m_back_event_compat__to_navigation_event.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxNavigationevent.NavigationEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxNavigationevent.NavigationEvent::from_jobject(obj)
  }
}

///|
let m_back_event_compat__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#toString()>
pub fn BackEventCompat::to_string_(self : BackEventCompat) -> String {
  let value = m_back_event_compat__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_back_event_compat__touch_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"getTouchX", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#getTouchX()>
pub fn BackEventCompat::touch_x(self : BackEventCompat) -> Float {
  let value = m_back_event_compat__touch_x.invoke_f32_0(self.0)
  value
}

///|
let m_back_event_compat__touch_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/BackEventCompat", b"getTouchY", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/BackEventCompat#getTouchY()>
pub fn BackEventCompat::touch_y(self : BackEventCompat) -> Float {
  let value = m_back_event_compat__touch_y.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BackEventCompat::cast(
  obj : T,
) -> BackEventCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
