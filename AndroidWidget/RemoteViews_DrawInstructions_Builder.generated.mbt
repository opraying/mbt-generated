///|
/// Builder class for `DrawInstructions` objects.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.DrawInstructions.Builder>
/// java: android.widget.RemoteViews$DrawInstructions$Builder
pub struct RemoteViews_DrawInstructions_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions_Builder with fn from_jobject(
  obj,
) {
  RemoteViews_DrawInstructions_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions_Builder with fn static_class_name() {
  Some(b"android/widget/RemoteViews$DrawInstructions$Builder")
}

///|
pub impl Eq for RemoteViews_DrawInstructions_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_DrawInstructions_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_DrawInstructions_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_DrawInstructions_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_DrawInstructions_Builder with Eq::{equal, not_equal}

///|
pub extend RemoteViews_DrawInstructions_Builder with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_DrawInstructions_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_DrawInstructions_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RemoteViews_DrawInstructions_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_DrawInstructions_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_DrawInstructions_Builder {
  fn as_remote_views_draw_instructions_builder(Self) -> RemoteViews_DrawInstructions_Builder
}

///|
pub impl IsRemoteViews_DrawInstructions_Builder for RemoteViews_DrawInstructions_Builder with fn as_remote_views_draw_instructions_builder(
  self,
) {
  self
}

///|
pub extend RemoteViews_DrawInstructions_Builder with IsRemoteViews_DrawInstructions_Builder::{
  as_remote_views_draw_instructions_builder,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_DrawInstructions_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_DrawInstructions_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_remote_views_draw_instructions_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$DrawInstructions$Builder", b"build", b"()Landroid/widget/RemoteViews$DrawInstructions;",
  false,
)

///|
/// Creates a `DrawInstructions` instance.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.DrawInstructions.Builder#build()>
pub fn RemoteViews_DrawInstructions_Builder::build(
  self : RemoteViews_DrawInstructions_Builder,
) -> RemoteViews_DrawInstructions raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_remote_views_draw_instructions_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteViews_DrawInstructions::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteViews_DrawInstructions::from_jobject(obj)
  }
}

///|
pub fn RemoteViews_DrawInstructions_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_remote_views_draw_instructions_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$DrawInstructions$Builder", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// Constructor.
/// signature: (Ljava/util/List<[B>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.DrawInstructions.Builder#Builder(java.util.List)>
pub fn[T : @JavaUtil.IsList] RemoteViews_DrawInstructions_Builder::new(
  instructions : T,
) -> RemoteViews_DrawInstructions_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_remote_views_draw_instructions_builder__new.invoke_new_obj(
    instructions.as_list().as_jobject(),
  )
  match made {
    Some(obj) => RemoteViews_DrawInstructions_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_DrawInstructions_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn RemoteViews_DrawInstructions_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_DrawInstructions_Builder::cast(
  obj : T,
) -> RemoteViews_DrawInstructions_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
