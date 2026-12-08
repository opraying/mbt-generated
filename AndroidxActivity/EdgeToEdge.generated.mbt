///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge>
/// java: androidx.activity.EdgeToEdge
pub struct EdgeToEdge(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EdgeToEdge with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EdgeToEdge with fn from_jobject(obj) {
  EdgeToEdge(obj)
}

///|
pub impl @JniRuntime.JavaObject for EdgeToEdge with fn static_class_name() {
  Some(b"androidx/activity/EdgeToEdge")
}

///|
pub impl Eq for EdgeToEdge with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EdgeToEdge with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EdgeToEdge with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EdgeToEdge with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EdgeToEdge with Eq::{equal, not_equal}

///|
pub extend EdgeToEdge with Hash::{hash_combine, hash}

///|
pub extend EdgeToEdge with Show::{output, to_string}

///|
pub impl @debug.Debug for EdgeToEdge with fn to_repr(self) {
  @debug.Repr::opaque_("EdgeToEdge", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EdgeToEdge with @debug.Debug::{to_repr}

///|
pub(open) trait IsEdgeToEdge {
  fn as_edge_to_edge(Self) -> EdgeToEdge
}

///|
pub impl IsEdgeToEdge for EdgeToEdge with fn as_edge_to_edge(self) {
  self
}

///|
pub extend EdgeToEdge with IsEdgeToEdge::{as_edge_to_edge}

///|
pub impl @JavaLang.IsObject for EdgeToEdge with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EdgeToEdge with @JavaLang.IsObject::{as_object}

///|
let m_edge_to_edge__default_dark_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/EdgeToEdge", b"getDefaultDarkScrim", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge#getDefaultDarkScrim()>
pub fn EdgeToEdge::default_dark_scrim() -> Int32 {
  let value = m_edge_to_edge__default_dark_scrim.invoke_static_i32_0()
  value
}

///|
let m_edge_to_edge__default_light_scrim : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/EdgeToEdge", b"getDefaultLightScrim", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge#getDefaultLightScrim()>
pub fn EdgeToEdge::default_light_scrim() -> Int32 {
  let value = m_edge_to_edge__default_light_scrim.invoke_static_i32_0()
  value
}

///|
let m_edge_to_edge__enable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/EdgeToEdge", b"enable", b"(Landroidx/activity/ComponentActivity;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge#enable(androidx.activity.ComponentActivity)>
pub fn[T : IsComponentActivity] EdgeToEdge::enable(receiver : T) -> Unit {
  m_edge_to_edge__enable.invoke_static_void_obj(
    receiver.as_component_activity().as_jobject(),
  )
}

///|
let m_edge_to_edge__enable_system_bar_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/EdgeToEdge", b"enable", b"(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge#enable(androidx.activity.ComponentActivity,%20androidx.activity.SystemBarStyle)>
pub fn[T0 : IsComponentActivity, T1 : IsSystemBarStyle] EdgeToEdge::enable_system_bar_style(
  receiver : T0,
  status_bar_style : T1,
) -> Unit {
  let args = m_edge_to_edge__enable_system_bar_style.borrow_args(2)
  let held0 = receiver.as_component_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = status_bar_style.as_system_bar_style().as_jobject()
  args.set_obj(1, held1)
  m_edge_to_edge__enable_system_bar_style.invoke_static_void(args)
  m_edge_to_edge__enable_system_bar_style.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_edge_to_edge__enable_system_bar_style_system_bar_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/EdgeToEdge", b"enable", b"(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/EdgeToEdge#enable(androidx.activity.ComponentActivity,%20androidx.activity.SystemBarStyle,%20androidx.activity.SystemBarStyle)>
pub fn[T0 : IsComponentActivity, T1 : IsSystemBarStyle, T2 : IsSystemBarStyle] EdgeToEdge::enable_system_bar_style_system_bar_style(
  receiver : T0,
  status_bar_style : T1,
  navigation_bar_style : T2,
) -> Unit {
  let args = m_edge_to_edge__enable_system_bar_style_system_bar_style.borrow_args(
    3,
  )
  let held0 = receiver.as_component_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = status_bar_style.as_system_bar_style().as_jobject()
  args.set_obj(1, held1)
  let held2 = navigation_bar_style.as_system_bar_style().as_jobject()
  args.set_obj(2, held2)
  m_edge_to_edge__enable_system_bar_style_system_bar_style.invoke_static_void(
    args,
  )
  m_edge_to_edge__enable_system_bar_style_system_bar_style.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] EdgeToEdge::cast(obj : T) -> EdgeToEdge? {
  @JniRuntime.cast(obj.as_jobject())
}
