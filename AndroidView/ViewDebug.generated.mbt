///|
/// Various debugging/tracing tools related to `View` and the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug>
/// java: android.view.ViewDebug
pub struct ViewDebug(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewDebug with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug with fn from_jobject(obj) {
  ViewDebug(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewDebug with fn static_class_name() {
  Some(b"android/view/ViewDebug")
}

///|
pub impl Eq for ViewDebug with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewDebug with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewDebug with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewDebug with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewDebug with Eq::{equal, not_equal}

///|
pub extend ViewDebug with Hash::{hash_combine, hash}

///|
pub extend ViewDebug with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewDebug with fn to_repr(self) {
  @debug.Repr::opaque_("ViewDebug", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ViewDebug with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewDebug {
  fn as_view_debug(Self) -> ViewDebug
}

///|
pub impl IsViewDebug for ViewDebug with fn as_view_debug(self) {
  self
}

///|
pub extend ViewDebug with IsViewDebug::{as_view_debug}

///|
pub impl @JavaLang.IsObject for ViewDebug with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewDebug with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#TRACE_HIERARCHY>
pub const ViewDebug_TRACE_HIERARCHY : Bool = false

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#TRACE_RECYCLER>
pub const ViewDebug_TRACE_RECYCLER : Bool = false

///|
let m_view_debug__dump_captured_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"dumpCapturedView", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  true,
)

///|
/// Dump view info for id based instrument test generation (and possibly further data analysis).
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#dumpCapturedView(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ViewDebug::dump_captured_view(
  tag : String,
  view : T,
) -> Unit {
  let args = m_view_debug__dump_captured_view.borrow_args(2)
  args.set_string(0, tag)
  let held1 = view.as_object().as_jobject()
  args.set_obj(1, held1)
  m_view_debug__dump_captured_view.invoke_static_void(args)
  args.drop_locals()
  m_view_debug__dump_captured_view.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_view_debug__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#ViewDebug()>
pub fn ViewDebug::new() -> ViewDebug {
  let made = m_view_debug__new.invoke_new_0()
  match made {
    Some(obj) => ViewDebug::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewDebug::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_debug__start_hierarchy_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"startHierarchyTracing", b"(Ljava/lang/String;Landroid/view/View;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#startHierarchyTracing(java.lang.String,%20android.view.View)>
pub fn[T : IsView] ViewDebug::start_hierarchy_tracing(
  prefix : String,
  view : T,
) -> Unit {
  let args = m_view_debug__start_hierarchy_tracing.borrow_args(2)
  args.set_string(0, prefix)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_debug__start_hierarchy_tracing.invoke_static_void(args)
  args.drop_locals()
  m_view_debug__start_hierarchy_tracing.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_view_debug__start_recycler_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"startRecyclerTracing", b"(Ljava/lang/String;Landroid/view/View;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#startRecyclerTracing(java.lang.String,%20android.view.View)>
pub fn[T : IsView] ViewDebug::start_recycler_tracing(
  prefix : String,
  view : T,
) -> Unit {
  let args = m_view_debug__start_recycler_tracing.borrow_args(2)
  args.set_string(0, prefix)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  m_view_debug__start_recycler_tracing.invoke_static_void(args)
  args.drop_locals()
  m_view_debug__start_recycler_tracing.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_view_debug__stop_hierarchy_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"stopHierarchyTracing", b"()V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#stopHierarchyTracing()>
pub fn ViewDebug::stop_hierarchy_tracing() -> Unit {
  m_view_debug__stop_hierarchy_tracing.invoke_static_void_0()
}

///|
let m_view_debug__stop_recycler_tracing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"stopRecyclerTracing", b"()V", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#stopRecyclerTracing()>
pub fn ViewDebug::stop_recycler_tracing() -> Unit {
  m_view_debug__stop_recycler_tracing.invoke_static_void_0()
}

///|
let m_view_debug__trace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"trace", b"(Landroid/view/View;Landroid/view/ViewDebug$HierarchyTraceType;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#trace(android.view.View,%20android.view.ViewDebug.HierarchyTraceType)>
pub fn[T0 : IsView, T1 : IsViewDebug_HierarchyTraceType] ViewDebug::trace(
  view : T0,
  type_ : T1,
) -> Unit {
  let args = m_view_debug__trace.borrow_args(2)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_view_debug_hierarchy_trace_type().as_jobject()
  args.set_obj(1, held1)
  m_view_debug__trace.invoke_static_void(args)
  m_view_debug__trace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_view_debug__trace_recycler_trace_type_array_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewDebug", b"trace", b"(Landroid/view/View;Landroid/view/ViewDebug$RecyclerTraceType;[I)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewDebug#trace(android.view.View,%20android.view.ViewDebug.RecyclerTraceType,%20int[])>
pub fn[T0 : IsView, T1 : IsViewDebug_RecyclerTraceType] ViewDebug::trace_recycler_trace_type_array_int(
  view : T0,
  type_ : T1,
  parameters : @JniRuntime.JIntArray,
) -> Unit {
  let args = m_view_debug__trace_recycler_trace_type_array_int.borrow_args(3)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = type_.as_view_debug_recycler_trace_type().as_jobject()
  args.set_obj(1, held1)
  let held2 = parameters.as_jobject()
  args.set_obj(2, held2)
  m_view_debug__trace_recycler_trace_type_array_int.invoke_static_void(args)
  m_view_debug__trace_recycler_trace_type_array_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewDebug::cast(obj : T) -> ViewDebug? {
  @JniRuntime.cast(obj.as_jobject())
}
