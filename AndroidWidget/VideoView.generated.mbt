///|
/// Displays a video file.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView>
/// java: android.widget.VideoView
pub struct VideoView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VideoView with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VideoView with fn from_jobject(obj) {
  VideoView(obj)
}

///|
pub impl @JniRuntime.JavaObject for VideoView with fn static_class_name() {
  Some(b"android/widget/VideoView")
}

///|
pub impl Eq for VideoView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VideoView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VideoView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VideoView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VideoView with Eq::{equal, not_equal}

///|
pub extend VideoView with Hash::{hash_combine, hash}

///|
pub extend VideoView with Show::{output, to_string}

///|
pub impl @debug.Debug for VideoView with fn to_repr(self) {
  @debug.Repr::opaque_("VideoView", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VideoView with @debug.Debug::{to_repr}

///|
pub(open) trait IsVideoView {
  fn as_video_view(Self) -> VideoView
}

///|
pub impl IsVideoView for VideoView with fn as_video_view(self) {
  self
}

///|
pub extend VideoView with IsVideoView::{as_video_view}

///|
pub impl @AndroidGraphicsDrawable.IsDrawable_Callback for VideoView with fn as_drawable_callback(
  self,
) {
  @AndroidGraphicsDrawable.Drawable_Callback::from_jobject(self.0)
}

///|
pub extend VideoView with @AndroidGraphicsDrawable.IsDrawable_Callback::{
  as_drawable_callback,
}

///|
pub impl @AndroidView.IsKeyEvent_Callback for VideoView with fn as_key_event_callback(
  self,
) {
  @AndroidView.KeyEvent_Callback::from_jobject(self.0)
}

///|
pub extend VideoView with @AndroidView.IsKeyEvent_Callback::{
  as_key_event_callback,
}

///|
pub impl @AndroidView.IsSurfaceView for VideoView with fn as_surface_view(self) {
  @AndroidView.SurfaceView::from_jobject(self.0)
}

///|
pub extend VideoView with @AndroidView.IsSurfaceView::{as_surface_view}

///|
pub impl @AndroidView.IsView for VideoView with fn as_view(self) {
  @AndroidView.View::from_jobject(self.0)
}

///|
pub extend VideoView with @AndroidView.IsView::{as_view}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityEventSource for VideoView with fn as_accessibility_event_source(
  self,
) {
  @AndroidViewAccessibility.AccessibilityEventSource::from_jobject(self.0)
}

///|
pub extend VideoView with @AndroidViewAccessibility.IsAccessibilityEventSource::{
  as_accessibility_event_source,
}

///|
pub impl IsMediaController_MediaPlayerControl for VideoView with fn as_media_controller_media_player_control(
  self,
) {
  MediaController_MediaPlayerControl::from_jobject(self.0)
}

///|
pub extend VideoView with IsMediaController_MediaPlayerControl::{
  as_media_controller_media_player_control,
}

///|
pub impl @JavaLang.IsObject for VideoView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VideoView with @JavaLang.IsObject::{as_object}

///|
let m_video_view__accessibility_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"getAccessibilityClassName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#getAccessibilityClassName()>
pub fn VideoView::accessibility_class_name(
  self : VideoView,
) -> @JavaLang.CharSequence? {
  let value = m_video_view__accessibility_class_name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_video_view__add_subtitle_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"addSubtitleSource", b"(Ljava/io/InputStream;Landroid/media/MediaFormat;)V",
  false,
)

///|
/// Adds an external subtitle source file (from the provided input stream.) Note that a single external subtitle source may contain multiple or no supported tracks in it.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#addSubtitleSource(java.io.InputStream,%20android.media.MediaFormat)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : @AndroidMedia.IsMediaFormat] VideoView::add_subtitle_source(
  self : VideoView,
  is_ : T0,
  format : T1,
) -> Unit {
  m_video_view__add_subtitle_source.invoke_void_obj_obj(
    self.0,
    is_.as_input_stream().as_jobject(),
    format.as_media_format().as_jobject(),
  )
}

///|
let m_video_view__audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"getAudioSessionId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#getAudioSessionId()>
pub fn VideoView::audio_session_id(self : VideoView) -> Int32 {
  let value = m_video_view__audio_session_id.invoke_i32_0(self.0)
  value
}

///|
let m_video_view__buffer_percentage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"getBufferPercentage", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#getBufferPercentage()>
pub fn VideoView::buffer_percentage(self : VideoView) -> Int32 {
  let value = m_video_view__buffer_percentage.invoke_i32_0(self.0)
  value
}

///|
let m_video_view__can_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"canPause", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#canPause()>
pub fn VideoView::can_pause(self : VideoView) -> Bool {
  let value = m_video_view__can_pause.invoke_bool_0(self.0)
  value
}

///|
let m_video_view__can_seek_backward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"canSeekBackward", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#canSeekBackward()>
pub fn VideoView::can_seek_backward(self : VideoView) -> Bool {
  let value = m_video_view__can_seek_backward.invoke_bool_0(self.0)
  value
}

///|
let m_video_view__can_seek_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"canSeekForward", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#canSeekForward()>
pub fn VideoView::can_seek_forward(self : VideoView) -> Bool {
  let value = m_video_view__can_seek_forward.invoke_bool_0(self.0)
  value
}

///|
let m_video_view__current_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"getCurrentPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#getCurrentPosition()>
pub fn VideoView::current_position(self : VideoView) -> Int32 {
  let value = m_video_view__current_position.invoke_i32_0(self.0)
  value
}

///|
let m_video_view__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"draw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VideoView::draw(
  self : VideoView,
  canvas : T,
) -> Unit {
  m_video_view__draw.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
let m_video_view__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"getDuration", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#getDuration()>
pub fn VideoView::duration(self : VideoView) -> Int32 {
  let value = m_video_view__duration.invoke_i32_0(self.0)
  value
}

///|
let m_video_view__is_playing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"isPlaying", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#isPlaying()>
pub fn VideoView::is_playing(self : VideoView) -> Bool {
  let value = m_video_view__is_playing.invoke_bool_0(self.0)
  value
}

///|
let m_video_view__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#VideoView(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] VideoView::new(context : T) -> VideoView {
  let made = m_video_view__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => VideoView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VideoView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_video_view__new_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#VideoView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] VideoView::new_attribute_set(
  context : T0,
  attrs : T1,
) -> VideoView {
  let args = m_video_view__new_attribute_set.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_video_view__new_attribute_set.invoke_new(args)
  m_video_view__new_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VideoView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VideoView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_video_view__new_attribute_set_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#VideoView(android.content.Context,%20android.util.AttributeSet,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] VideoView::new_attribute_set_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
) -> VideoView {
  let args = m_video_view__new_attribute_set_int.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  let made = m_video_view__new_attribute_set_int.invoke_new(args)
  m_video_view__new_attribute_set_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VideoView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VideoView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_video_view__new_attribute_set_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#VideoView(android.content.Context,%20android.util.AttributeSet,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] VideoView::new_attribute_set_int_int(
  context : T0,
  attrs : T1,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> VideoView {
  let args = m_video_view__new_attribute_set_int_int.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, def_style_attr)
  args.set_i32(3, def_style_res)
  let made = m_video_view__new_attribute_set_int_int.invoke_new(args)
  m_video_view__new_attribute_set_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => VideoView::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VideoView::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_video_view__on_attached_to_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onAttachedToWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onAttachedToWindow()>
pub fn VideoView::on_attached_to_window(self : VideoView) -> Unit {
  m_video_view__on_attached_to_window.invoke_void_0(self.0)
}

///|
let m_video_view__on_detached_from_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onDetachedFromWindow", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onDetachedFromWindow()>
pub fn VideoView::on_detached_from_window(self : VideoView) -> Unit {
  m_video_view__on_detached_from_window.invoke_void_0(self.0)
}

///|
let m_video_view__on_key_down : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onKeyDown", b"(ILandroid/view/KeyEvent;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onKeyDown(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_down(
  self : VideoView,
  key_code : Int32,
  event : T,
) -> Bool {
  let args = m_video_view__on_key_down.borrow_args(2)
  args.set_i32(0, key_code)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_video_view__on_key_down.invoke_bool(self.0, args)
  m_video_view__on_key_down.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_video_view__on_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onLayout", b"(ZIIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onLayout(boolean,%20int,%20int,%20int,%20int)>
pub fn VideoView::on_layout(
  self : VideoView,
  changed : Bool,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_video_view__on_layout.borrow_args(5)
  args.set_bool(0, changed)
  args.set_i32(1, left)
  args.set_i32(2, top)
  args.set_i32(3, right)
  args.set_i32(4, bottom)
  m_video_view__on_layout.invoke_void(self.0, args)
  m_video_view__on_layout.release_args()
}

///|
let m_video_view__on_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onMeasure", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onMeasure(int,%20int)>
pub fn VideoView::on_measure(
  self : VideoView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  m_video_view__on_measure.invoke_void_i32_i32(
    self.0,
    width_measure_spec,
    height_measure_spec,
  )
}

///|
let m_video_view__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_touch_event(
  self : VideoView,
  ev : T,
) -> Bool {
  let value = m_video_view__on_touch_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_video_view__on_trackball_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"onTrackballEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#onTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_trackball_event(
  self : VideoView,
  ev : T,
) -> Bool {
  let value = m_video_view__on_trackball_event.invoke_bool_obj(
    self.0,
    ev.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_video_view__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#pause()>
pub fn VideoView::pause(self : VideoView) -> Unit {
  m_video_view__pause.invoke_void_0(self.0)
}

///|
let m_video_view__resolve_adjusted_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"resolveAdjustedSize", b"(II)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#resolveAdjustedSize(int,%20int)>
pub fn VideoView::resolve_adjusted_size(
  self : VideoView,
  desired_size : Int32,
  measure_spec : Int32,
) -> Int32 {
  let value = m_video_view__resolve_adjusted_size.invoke_i32_i32_i32(
    self.0,
    desired_size,
    measure_spec,
  )
  value
}

///|
let m_video_view__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"resume", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#resume()>
pub fn VideoView::resume_(self : VideoView) -> Unit {
  m_video_view__resume_.invoke_void_0(self.0)
}

///|
let m_video_view__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"seekTo", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#seekTo(int)>
pub fn VideoView::seek_to(self : VideoView, msec : Int32) -> Unit {
  m_video_view__seek_to.invoke_void_i32(self.0, msec)
}

///|
let m_video_view__set_audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setAudioAttributes", b"(Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Sets the `AudioAttributes` to be used during the playback of the video.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setAudioAttributes(android.media.AudioAttributes)>
pub fn[T : @AndroidMedia.IsAudioAttributes] VideoView::set_audio_attributes(
  self : VideoView,
  attributes : T,
) -> Unit {
  m_video_view__set_audio_attributes.invoke_void_obj(
    self.0,
    attributes.as_audio_attributes().as_jobject(),
  )
}

///|
let m_video_view__set_audio_focus_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setAudioFocusRequest", b"(I)V", false,
)

///|
/// Sets which type of audio focus will be requested during the playback, or configures playback to not request audio focus.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setAudioFocusRequest(int)>
pub fn VideoView::set_audio_focus_request(
  self : VideoView,
  focus_gain : Int32,
) -> Unit {
  m_video_view__set_audio_focus_request.invoke_void_i32(self.0, focus_gain)
}

///|
let m_video_view__set_media_controller : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setMediaController", b"(Landroid/widget/MediaController;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setMediaController(android.widget.MediaController)>
pub fn[T : IsMediaController] VideoView::set_media_controller(
  self : VideoView,
  controller : T,
) -> Unit {
  m_video_view__set_media_controller.invoke_void_obj(
    self.0,
    controller.as_media_controller().as_jobject(),
  )
}

///|
let m_video_view__set_on_completion_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setOnCompletionListener", b"(Landroid/media/MediaPlayer$OnCompletionListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the end of a media file has been reached during playback.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setOnCompletionListener(android.media.MediaPlayer.OnCompletionListener)>
pub fn[T : @AndroidMedia.IsMediaPlayer_OnCompletionListener] VideoView::set_on_completion_listener(
  self : VideoView,
  l : T,
) -> Unit {
  m_video_view__set_on_completion_listener.invoke_void_obj(
    self.0,
    l.as_media_player_on_completion_listener().as_jobject(),
  )
}

///|
let m_video_view__set_on_error_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setOnErrorListener", b"(Landroid/media/MediaPlayer$OnErrorListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an error occurs during playback or setup.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setOnErrorListener(android.media.MediaPlayer.OnErrorListener)>
pub fn[T : @AndroidMedia.IsMediaPlayer_OnErrorListener] VideoView::set_on_error_listener(
  self : VideoView,
  l : T,
) -> Unit {
  m_video_view__set_on_error_listener.invoke_void_obj(
    self.0,
    l.as_media_player_on_error_listener().as_jobject(),
  )
}

///|
let m_video_view__set_on_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setOnInfoListener", b"(Landroid/media/MediaPlayer$OnInfoListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an informational event occurs during playback or setup.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setOnInfoListener(android.media.MediaPlayer.OnInfoListener)>
pub fn[T : @AndroidMedia.IsMediaPlayer_OnInfoListener] VideoView::set_on_info_listener(
  self : VideoView,
  l : T,
) -> Unit {
  m_video_view__set_on_info_listener.invoke_void_obj(
    self.0,
    l.as_media_player_on_info_listener().as_jobject(),
  )
}

///|
let m_video_view__set_on_prepared_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setOnPreparedListener", b"(Landroid/media/MediaPlayer$OnPreparedListener;)V",
  false,
)

///|
/// Register a callback to be invoked when the media file is loaded and ready to go.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setOnPreparedListener(android.media.MediaPlayer.OnPreparedListener)>
pub fn[T : @AndroidMedia.IsMediaPlayer_OnPreparedListener] VideoView::set_on_prepared_listener(
  self : VideoView,
  l : T,
) -> Unit {
  m_video_view__set_on_prepared_listener.invoke_void_obj(
    self.0,
    l.as_media_player_on_prepared_listener().as_jobject(),
  )
}

///|
let m_video_view__set_video_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setVideoPath", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets video path.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setVideoPath(java.lang.String)>
pub fn VideoView::set_video_path(self : VideoView, path : String) -> Unit {
  let args = m_video_view__set_video_path.borrow_args(1)
  args.set_string(0, path)
  m_video_view__set_video_path.invoke_void(self.0, args)
  args.drop_locals()
  m_video_view__set_video_path.release_args()
}

///|
let m_video_view__set_video_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setVideoURI", b"(Landroid/net/Uri;)V", false,
)

///|
/// Sets video URI.
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setVideoURI(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] VideoView::set_video_uri(
  self : VideoView,
  uri : T,
) -> Unit {
  m_video_view__set_video_uri.invoke_void_obj(self.0, uri.as_uri().as_jobject())
}

///|
let m_video_view__set_video_uri_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"setVideoURI", b"(Landroid/net/Uri;Ljava/util/Map;)V",
  false,
)

///|
/// Sets video URI using specific headers.
/// signature: (Landroid/net/Uri;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#setVideoURI(android.net.Uri,%20java.util.Map)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @JavaUtil.IsMap] VideoView::set_video_uri_map(
  self : VideoView,
  uri : T0,
  headers : T1,
) -> Unit {
  m_video_view__set_video_uri_map.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    headers.as_map().as_jobject(),
  )
}

///|
let m_video_view__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"start", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#start()>
pub fn VideoView::start(self : VideoView) -> Unit {
  m_video_view__start.invoke_void_0(self.0)
}

///|
let m_video_view__stop_playback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"stopPlayback", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#stopPlayback()>
pub fn VideoView::stop_playback(self : VideoView) -> Unit {
  m_video_view__stop_playback.invoke_void_0(self.0)
}

///|
let m_video_view__suspend : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/VideoView", b"suspend", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/VideoView#suspend()>
pub fn VideoView::suspend(self : VideoView) -> Unit {
  m_video_view__suspend.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] VideoView::cast(obj : T) -> VideoView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the SurfaceHolder providing access and control over this SurfaceView's underlying surface.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#getHolder()>
pub fn VideoView::holder(self : VideoView) -> @AndroidView.SurfaceHolder? {
  self.as_surface_view().holder()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#onWindowVisibilityChanged(int)>
pub fn VideoView::on_window_visibility_changed(
  self : VideoView,
  visibility : Int32,
) -> Unit {
  self.as_surface_view().on_window_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setVisibility(int)>
pub fn VideoView::set_visibility(self : VideoView, visibility : Int32) -> Unit {
  self.as_surface_view().set_visibility(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setAlpha(float)>
pub fn VideoView::set_alpha(self : VideoView, alpha : Float) -> Unit {
  self.as_surface_view().set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#onSetAlpha(int)>
pub fn VideoView::on_set_alpha(self : VideoView, alpha : Int32) -> Bool {
  self.as_surface_view().on_set_alpha(alpha)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#gatherTransparentRegion(android.graphics.Region)>
pub fn[T : @AndroidGraphics.IsRegion] VideoView::gather_transparent_region(
  self : VideoView,
  region : T,
) -> Bool {
  self.as_surface_view().gather_transparent_region(region)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#dispatchDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VideoView::dispatch_draw(
  self : VideoView,
  canvas : T,
) -> Unit {
  self.as_surface_view().dispatch_draw(canvas)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::set_clip_bounds(
  self : VideoView,
  clip_bounds : T,
) -> Unit {
  self.as_surface_view().set_clip_bounds(clip_bounds)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#hasOverlappingRendering()>
pub fn VideoView::has_overlapping_rendering(self : VideoView) -> Bool {
  self.as_surface_view().has_overlapping_rendering()
}

///|
/// Control whether the surface view's surface is placed on top of another regular surface view in the window (but still behind the window itself).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setZOrderMediaOverlay(boolean)>
pub fn VideoView::set_z_order_media_overlay(
  self : VideoView,
  is_media_overlay : Bool,
) -> Unit {
  self.as_surface_view().set_z_order_media_overlay(is_media_overlay)
}

///|
/// Control whether the surface view's surface is placed on top of its window.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setZOrderOnTop(boolean)>
pub fn VideoView::set_z_order_on_top(self : VideoView, on_top : Bool) -> Unit {
  self.as_surface_view().set_z_order_on_top(on_top)
}

///|
/// Control whether the surface view's content should be treated as secure, preventing it from appearing in screenshots or from being viewed on non-secure displays.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setSecure(boolean)>
pub fn VideoView::set_secure(self : VideoView, is_secure : Bool) -> Unit {
  self.as_surface_view().set_secure(is_secure)
}

///|
/// Controls the lifecycle of the Surface owned by this SurfaceView.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setSurfaceLifecycle(int)>
pub fn VideoView::set_surface_lifecycle(
  self : VideoView,
  lifecycle_strategy : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_surface_view().set_surface_lifecycle(lifecycle_strategy)
}

///|
/// Sets the desired amount of HDR headroom to be used when HDR content is presented on this SurfaceView.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setDesiredHdrHeadroom(float)>
pub fn VideoView::set_desired_hdr_headroom(
  self : VideoView,
  desired_headroom : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_surface_view().set_desired_hdr_headroom(desired_headroom)
}

///|
/// Return a SurfaceControl which can be used for parenting Surfaces to this SurfaceView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#getSurfaceControl()>
pub fn VideoView::surface_control(
  self : VideoView,
) -> @AndroidView.SurfaceControl? raise @JniRuntime.JniError {
  self.as_surface_view().surface_control()
}

///|
/// A token used for constructing `SurfaceControlViewHost`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#getHostToken()>
pub fn VideoView::host_token(
  self : VideoView,
) -> @AndroidOs.IBinder? raise @JniRuntime.JniError {
  self.as_surface_view().host_token()
}

///|
/// Display the view-hierarchy embedded within a `SurfaceControlViewHost.SurfacePackage` within this SurfaceView.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#setChildSurfacePackage(android.view.SurfaceControlViewHost.SurfacePackage)>
pub fn[T : @AndroidView.IsSurfaceControlViewHost_SurfacePackage] VideoView::set_child_surface_package(
  self : VideoView,
  p : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_surface_view().set_child_surface_package(p)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#getImportantForAccessibility()>
pub fn VideoView::important_for_accessibility(self : VideoView) -> Int32 {
  self.as_surface_view().important_for_accessibility()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#onFocusChanged(boolean,%20int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::on_focus_changed(
  self : VideoView,
  gain_focus : Bool,
  direction : Int32,
  previously_focused_rect : T?,
) -> Unit {
  self
  .as_surface_view()
  .on_focus_changed(gain_focus, direction, previously_focused_rect)
}

///|
/// Adds a transaction that would be applied synchronously with displaying the SurfaceView's next frame.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceView#applyTransactionToFrame(android.view.SurfaceControl.Transaction)>
pub fn[T : @AndroidView.IsSurfaceControl_Transaction] VideoView::apply_transaction_to_frame(
  self : VideoView,
  transaction : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_surface_view().apply_transaction_to_frame(transaction)
}

///|
/// Returns the ordered list of resource ID that are considered when resolving attribute values for this `View`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeResolutionStack(int)>
pub fn VideoView::get_attribute_resolution_stack(
  self : VideoView,
  attribute : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_view().get_attribute_resolution_stack(attribute)
}

///|
/// Returns the mapping of attribute resource ID to source resource ID where the attribute value was set.
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAttributeSourceResourceMap()>
pub fn VideoView::attribute_source_resource_map(
  self : VideoView,
) -> @JavaUtil.Map[@JavaLang.Integer, @JavaLang.Integer] raise @JniRuntime.JniError {
  self.as_view().attribute_source_resource_map()
}

///|
/// Returns the resource ID for the style specified using `style="..."` in the `AttributeSet`'s backing XML element or `Resources#ID_NULL` otherwise if not specified or otherwise not applicable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getExplicitStyle()>
pub fn VideoView::explicit_style(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().explicit_style()
}

///|
/// Returns `true` when the View is attached and the system developer setting to show the layout bounds is enabled or `false` otherwise.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isShowingLayoutBounds()>
pub fn VideoView::is_showing_layout_bounds(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_showing_layout_bounds()
}

///|
/// Stores debugging information about attributes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#saveAttributeDataForStyleable(android.content.Context,%20int[],%20android.util.AttributeSet,%20android.content.res.TypedArray,%20int,%20int)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @AndroidUtil.IsAttributeSet,
  T3 : @AndroidContentRes.IsTypedArray,
] VideoView::save_attribute_data_for_styleable(
  self : VideoView,
  context : T0,
  styleable : @JniRuntime.JIntArray,
  attrs : T2?,
  t : T3,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .save_attribute_data_for_styleable(
    context, styleable, attrs, t, def_style_attr, def_style_res,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#toString()>
pub fn VideoView::to_string_(self : VideoView) -> String? {
  self.as_view().to_string_()
}

///|
/// Returns the size of the vertical faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalFadingEdgeLength()>
pub fn VideoView::vertical_fading_edge_length(self : VideoView) -> Int32 {
  self.as_view().vertical_fading_edge_length()
}

///|
/// Set the size of the faded edge used to indicate that more content in this view is available.
/// Docs: <https://developer.android.com/reference/android/view/View#setFadingEdgeLength(int)>
pub fn VideoView::set_fading_edge_length(
  self : VideoView,
  length : Int32,
) -> Unit {
  self.as_view().set_fading_edge_length(length)
}

///|
/// Clears the request and callback previously set through `View#setPendingCredentialRequest`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearPendingCredentialRequest()>
pub fn VideoView::clear_pending_credential_request(
  self : VideoView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_pending_credential_request()
}

///|
/// Sets a `CredentialManager` request to retrieve credentials, when the user focuses on this given view.
/// signature: (Landroid/credentials/GetCredentialRequest;Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPendingCredentialRequest(android.credentials.GetCredentialRequest,%20android.os.OutcomeReceiver)>
pub fn[
  T0 : @AndroidCredentials.IsGetCredentialRequest,
  T1 : @AndroidOs.IsOutcomeReceiver,
] VideoView::set_pending_credential_request(
  self : VideoView,
  request : T0,
  callback : T1,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_pending_credential_request(request, callback)
}

///|
/// Returns the size of the horizontal faded edges used to indicate that more content in this view is visible.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalFadingEdgeLength()>
pub fn VideoView::horizontal_fading_edge_length(self : VideoView) -> Int32 {
  self.as_view().horizontal_fading_edge_length()
}

///|
/// Returns the width of the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarWidth()>
pub fn VideoView::vertical_scrollbar_width(self : VideoView) -> Int32 {
  self.as_view().vertical_scrollbar_width()
}

///|
/// Returns the height of the horizontal scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarHeight()>
pub fn VideoView::horizontal_scrollbar_height(self : VideoView) -> Int32 {
  self.as_view().horizontal_scrollbar_height()
}

///|
/// Defines the vertical scrollbar thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_vertical_scrollbar_thumb_drawable(
  self : VideoView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the vertical scrollbar track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_vertical_scrollbar_track_drawable(
  self : VideoView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_vertical_scrollbar_track_drawable(drawable)
}

///|
/// Defines the horizontal thumb drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarThumbDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_horizontal_scrollbar_thumb_drawable(
  self : VideoView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_thumb_drawable(drawable)
}

///|
/// Defines the horizontal track drawable
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollbarTrackDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_horizontal_scrollbar_track_drawable(
  self : VideoView,
  drawable : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_horizontal_scrollbar_track_drawable(drawable)
}

///|
/// Returns the currently configured Drawable for the thumb of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarThumbDrawable()>
pub fn VideoView::vertical_scrollbar_thumb_drawable(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the vertical scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarTrackDrawable()>
pub fn VideoView::vertical_scrollbar_track_drawable(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().vertical_scrollbar_track_drawable()
}

///|
/// Returns the currently configured Drawable for the thumb of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarThumbDrawable()>
pub fn VideoView::horizontal_scrollbar_thumb_drawable(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_thumb_drawable()
}

///|
/// Returns the currently configured Drawable for the track of the horizontal scroll bar if it exists, null otherwise.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHorizontalScrollbarTrackDrawable()>
pub fn VideoView::horizontal_scrollbar_track_drawable(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  self.as_view().horizontal_scrollbar_track_drawable()
}

///|
/// Set the position of the vertical scroll bar.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollbarPosition(int)>
pub fn VideoView::set_vertical_scrollbar_position(
  self : VideoView,
  position : Int32,
) -> Unit {
  self.as_view().set_vertical_scrollbar_position(position)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getVerticalScrollbarPosition()>
pub fn VideoView::vertical_scrollbar_position(self : VideoView) -> Int32 {
  self.as_view().vertical_scrollbar_position()
}

///|
/// Sets the state of all scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int)>
pub fn VideoView::set_scroll_indicators(
  self : VideoView,
  indicators : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators(indicators)
}

///|
/// Sets the state of the scroll indicators specified by the mask.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollIndicators(int,%20int)>
pub fn VideoView::set_scroll_indicators_int(
  self : VideoView,
  indicators : Int32,
  mask : Int32,
) -> Unit {
  self.as_view().set_scroll_indicators_int(indicators, mask)
}

///|
/// Returns a bitmask representing the enabled scroll indicators.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollIndicators()>
pub fn VideoView::scroll_indicators(self : VideoView) -> Int32 {
  self.as_view().scroll_indicators()
}

///|
/// Register a callback to be invoked when the scroll X or Y positions of this view change.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnScrollChangeListener(android.view.View.OnScrollChangeListener)>
pub fn[T : @AndroidView.IsView_OnScrollChangeListener] VideoView::set_on_scroll_change_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_scroll_change_listener(l)
}

///|
/// Register a callback to be invoked when focus of this view changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnFocusChangeListener(android.view.View.OnFocusChangeListener)>
pub fn[T : @AndroidView.IsView_OnFocusChangeListener] VideoView::set_on_focus_change_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_focus_change_listener(l)
}

///|
/// Add a listener that will be called when the bounds of the view change due to layout processing.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] VideoView::add_on_layout_change_listener(
  self : VideoView,
  listener : T,
) -> Unit {
  self.as_view().add_on_layout_change_listener(listener)
}

///|
/// Remove a listener for layout changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnLayoutChangeListener(android.view.View.OnLayoutChangeListener)>
pub fn[T : @AndroidView.IsView_OnLayoutChangeListener] VideoView::remove_on_layout_change_listener(
  self : VideoView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_layout_change_listener(listener)
}

///|
/// Add a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#addOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] VideoView::add_on_attach_state_change_listener(
  self : VideoView,
  listener : T,
) -> Unit {
  self.as_view().add_on_attach_state_change_listener(listener)
}

///|
/// Remove a listener for attach state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnAttachStateChangeListener(android.view.View.OnAttachStateChangeListener)>
pub fn[T : @AndroidView.IsView_OnAttachStateChangeListener] VideoView::remove_on_attach_state_change_listener(
  self : VideoView,
  listener : T,
) -> Unit {
  self.as_view().remove_on_attach_state_change_listener(listener)
}

///|
/// Returns the focus-change callback registered for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOnFocusChangeListener()>
pub fn VideoView::on_focus_change_listener(
  self : VideoView,
) -> @AndroidView.View_OnFocusChangeListener? {
  self.as_view().on_focus_change_listener()
}

///|
/// Register a callback to be invoked when this view is clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnClickListener(android.view.View.OnClickListener)>
pub fn[T : @AndroidView.IsView_OnClickListener] VideoView::set_on_click_listener(
  self : VideoView,
  l : T?,
) -> Unit {
  self.as_view().set_on_click_listener(l)
}

///|
/// Return whether this view has an attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnClickListeners()>
pub fn VideoView::has_on_click_listeners(self : VideoView) -> Bool {
  self.as_view().has_on_click_listeners()
}

///|
/// Register a callback to be invoked when this view is clicked and held.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnLongClickListener(android.view.View.OnLongClickListener)>
pub fn[T : @AndroidView.IsView_OnLongClickListener] VideoView::set_on_long_click_listener(
  self : VideoView,
  l : T?,
) -> Unit {
  self.as_view().set_on_long_click_listener(l)
}

///|
/// Return whether this view has an attached OnLongClickListener.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#hasOnLongClickListeners()>
pub fn VideoView::has_on_long_click_listeners(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().has_on_long_click_listeners()
}

///|
/// Register a callback to be invoked when this view is context clicked.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnContextClickListener(android.view.View.OnContextClickListener)>
pub fn[T : @AndroidView.IsView_OnContextClickListener] VideoView::set_on_context_click_listener(
  self : VideoView,
  l : T?,
) -> Unit {
  self.as_view().set_on_context_click_listener(l)
}

///|
/// Register a callback to be invoked when the context menu for this view is being built.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCreateContextMenuListener(android.view.View.OnCreateContextMenuListener)>
pub fn[T : @AndroidView.IsView_OnCreateContextMenuListener] VideoView::set_on_create_context_menu_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_create_context_menu_listener(l)
}

///|
/// Call this view's OnClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performClick()>
pub fn VideoView::perform_click(self : VideoView) -> Bool {
  self.as_view().perform_click()
}

///|
/// Directly call any attached OnClickListener.
/// Docs: <https://developer.android.com/reference/android/view/View#callOnClick()>
pub fn VideoView::call_on_click(self : VideoView) -> Bool {
  self.as_view().call_on_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick()>
pub fn VideoView::perform_long_click(self : VideoView) -> Bool {
  self.as_view().perform_long_click()
}

///|
/// Calls this view's OnLongClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performLongClick(float,%20float)>
pub fn VideoView::perform_long_click_float_float(
  self : VideoView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_long_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick(float,%20float)>
pub fn VideoView::perform_context_click_float_float(
  self : VideoView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().perform_context_click_float_float(x, y)
}

///|
/// Call this view's OnContextClickListener, if it is defined.
/// Docs: <https://developer.android.com/reference/android/view/View#performContextClick()>
pub fn VideoView::perform_context_click(self : VideoView) -> Bool {
  self.as_view().perform_context_click()
}

///|
/// Shows the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu()>
pub fn VideoView::show_context_menu(self : VideoView) -> Bool {
  self.as_view().show_context_menu()
}

///|
/// Shows the context menu for this view anchored to the specified view-relative coordinate.
/// Docs: <https://developer.android.com/reference/android/view/View#showContextMenu(float,%20float)>
pub fn VideoView::show_context_menu_float_float(
  self : VideoView,
  x : Float,
  y : Float,
) -> Bool {
  self.as_view().show_context_menu_float_float(x, y)
}

///|
/// Start an action mode with the default type `ActionMode#TYPE_PRIMARY`.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] VideoView::start_action_mode(
  self : VideoView,
  callback : T,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode(callback)
}

///|
/// Start an action mode with the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#startActionMode(android.view.ActionMode.Callback,%20int)>
pub fn[T : @AndroidView.IsActionMode_Callback] VideoView::start_action_mode_int(
  self : VideoView,
  callback : T,
  type_ : Int32,
) -> @AndroidView.ActionMode? {
  self.as_view().start_action_mode_int(callback, type_)
}

///|
/// Register a callback to be invoked when a hardware key is pressed in this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnKeyListener(android.view.View.OnKeyListener)>
pub fn[T : @AndroidView.IsView_OnKeyListener] VideoView::set_on_key_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_key_listener(l)
}

///|
/// Register a callback to be invoked when a touch event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnTouchListener(android.view.View.OnTouchListener)>
pub fn[T : @AndroidView.IsView_OnTouchListener] VideoView::set_on_touch_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_touch_listener(l)
}

///|
/// Register a callback to be invoked when a generic motion event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnGenericMotionListener(android.view.View.OnGenericMotionListener)>
pub fn[T : @AndroidView.IsView_OnGenericMotionListener] VideoView::set_on_generic_motion_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_generic_motion_listener(l)
}

///|
/// Register a callback to be invoked when a hover event is sent to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnHoverListener(android.view.View.OnHoverListener)>
pub fn[T : @AndroidView.IsView_OnHoverListener] VideoView::set_on_hover_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_hover_listener(l)
}

///|
/// Register a drag event listener callback object for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnDragListener(android.view.View.OnDragListener)>
pub fn[T : @AndroidView.IsView_OnDragListener] VideoView::set_on_drag_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_drag_listener(l)
}

///|
/// Sets this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setRevealOnFocusHint(boolean)>
pub fn VideoView::set_reveal_on_focus_hint(
  self : VideoView,
  reveal_on_focus : Bool,
) -> Unit {
  self.as_view().set_reveal_on_focus_hint(reveal_on_focus)
}

///|
/// Returns this view's preference for reveal behavior when it gains focus.
/// Docs: <https://developer.android.com/reference/android/view/View#getRevealOnFocusHint()>
pub fn VideoView::reveal_on_focus_hint(self : VideoView) -> Bool {
  self.as_view().reveal_on_focus_hint()
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::request_rectangle_on_screen(
  self : VideoView,
  rectangle : T,
) -> Bool {
  self.as_view().request_rectangle_on_screen(rectangle)
}

///|
/// Request that a rectangle of this view be visible on the screen, scrolling if necessary just enough.
/// Docs: <https://developer.android.com/reference/android/view/View#requestRectangleOnScreen(android.graphics.Rect,%20boolean)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::request_rectangle_on_screen_bool(
  self : VideoView,
  rectangle : T,
  immediate : Bool,
) -> Bool {
  self.as_view().request_rectangle_on_screen_bool(rectangle, immediate)
}

///|
/// Called when this view wants to give up focus.
/// Docs: <https://developer.android.com/reference/android/view/View#clearFocus()>
pub fn VideoView::clear_focus(self : VideoView) -> Unit {
  self.as_view().clear_focus()
}

///|
/// Returns true if this view has focus itself, or is the ancestor of the view that has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocus()>
pub fn VideoView::has_focus(self : VideoView) -> Bool {
  self.as_view().has_focus()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasFocusable()>
pub fn VideoView::has_focusable(self : VideoView) -> Bool {
  self.as_view().has_focusable()
}

///|
/// Returns true if this view is focusable or if it contains a reachable View for which `#hasExplicitFocusable()` returns `true`.
/// Docs: <https://developer.android.com/reference/android/view/View#hasExplicitFocusable()>
pub fn VideoView::has_explicit_focusable(self : VideoView) -> Bool {
  self.as_view().has_explicit_focusable()
}

///|
/// Visually distinct portion of a window with window-like semantics are considered panes for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityPaneTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VideoView::set_accessibility_pane_title(
  self : VideoView,
  accessibility_pane_title : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_pane_title(accessibility_pane_title)
}

///|
/// Get the title of the pane for purposes of accessibility.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityPaneTitle()>
pub fn VideoView::accessibility_pane_title(
  self : VideoView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().accessibility_pane_title()
}

///|
/// Sends an accessibility event of the given type.
/// Docs: <https://developer.android.com/reference/android/view/View#sendAccessibilityEvent(int)>
pub fn VideoView::send_accessibility_event(
  self : VideoView,
  event_type : Int32,
) -> Unit {
  self.as_view().send_accessibility_event(event_type)
}

///|
/// Convenience method for sending a `AccessibilityEvent#TYPE_ANNOUNCEMENT` `AccessibilityEvent` to suggest that an accessibility service announce the specified text to its users.
/// Docs: <https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VideoView::announce_for_accessibility(
  self : VideoView,
  text : T,
) -> Unit {
  self.as_view().announce_for_accessibility(text)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData`.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::on_provide_structure(
  self : VideoView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_structure(structure)
}

///|
/// Populates a `ViewStructure` to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::on_provide_autofill_structure(
  self : VideoView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_structure(structure, flags)
}

///|
/// Populates a `ViewStructure` for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideContentCaptureStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::on_provide_content_capture_structure(
  self : VideoView,
  structure : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_provide_content_capture_structure(structure, flags)
}

///|
/// Called when assist structure is being retrieved from a view as part of `android.app.Activity#onProvideAssistData Activity.onProvideAssistData` to generate additional virtual structure
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideVirtualStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::on_provide_virtual_structure(
  self : VideoView,
  structure : T,
) -> Unit {
  self.as_view().on_provide_virtual_structure(structure)
}

///|
/// Populates a `ViewStructure` containing virtual children to fullfil an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#onProvideAutofillVirtualStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::on_provide_autofill_virtual_structure(
  self : VideoView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().on_provide_autofill_virtual_structure(structure, flags)
}

///|
/// Sets the listener to be `#performReceiveContent used` to handle insertion of content into this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOnReceiveContentListener(java.lang.String[],%20android.view.OnReceiveContentListener)>
pub fn[T : @AndroidView.IsOnReceiveContentListener] VideoView::set_on_receive_content_listener(
  self : VideoView,
  mime_types : @JniRuntime.JObjectArray[@JavaLang.JString]?,
  listener : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_on_receive_content_listener(mime_types, listener)
}

///|
/// Receives the given content.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#performReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] VideoView::perform_receive_content(
  self : VideoView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().perform_receive_content(payload)
}

///|
/// Implements the default behavior for receiving content for this type of view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onReceiveContent(android.view.ContentInfo)>
pub fn[T : @AndroidView.IsContentInfo] VideoView::on_receive_content(
  self : VideoView,
  payload : T,
) -> @AndroidView.ContentInfo? raise @JniRuntime.JniError {
  self.as_view().on_receive_content(payload)
}

///|
/// Returns the MIME types accepted by `#performReceiveContent` for this view, as configured via `#setOnReceiveContentListener`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getReceiveContentMimeTypes()>
pub fn VideoView::receive_content_mime_types(
  self : VideoView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? raise @JniRuntime.JniError {
  self.as_view().receive_content_mime_types()
}

///|
/// Automatically fills the content of this view with the `value`.
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.view.autofill.AutofillValue)>
pub fn[T : @AndroidViewAutofill.IsAutofillValue] VideoView::autofill_autofill_value(
  self : VideoView,
  value : T,
) -> Unit {
  self.as_view().autofill_autofill_value(value)
}

///|
/// Automatically fills the content of the virtual children within this view.
/// signature: (Landroid/util/SparseArray<Landroid/view/autofill/AutofillValue;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#autofill(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] VideoView::autofill(
  self : VideoView,
  values : T,
) -> Unit {
  self.as_view().autofill(values)
}

///|
/// Gets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillId()>
pub fn VideoView::autofill_id(
  self : VideoView,
) -> @AndroidViewAutofill.AutofillId? {
  self.as_view().autofill_id()
}

///|
/// Returns the `GetCredentialRequest` associated with the view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialRequest()>
pub fn VideoView::pending_credential_request(
  self : VideoView,
) -> @AndroidCredentials.GetCredentialRequest? raise @JniRuntime.JniError {
  self.as_view().pending_credential_request()
}

///|
/// Returns the callback that has previously been set up on this view through the `#setPendingCredentialRequest` API.
/// signature: ()Landroid/os/OutcomeReceiver<Landroid/credentials/GetCredentialResponse;Landroid/credentials/GetCredentialException;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPendingCredentialCallback()>
pub fn VideoView::pending_credential_callback(
  self : VideoView,
) -> @AndroidOs.OutcomeReceiver[
  @AndroidCredentials.GetCredentialResponse,
  @AndroidCredentials.GetCredentialException,
]? raise @JniRuntime.JniError {
  self.as_view().pending_credential_callback()
}

///|
/// Sets the unique, logical identifier of this view in the activity, for autofill purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillId(android.view.autofill.AutofillId)>
pub fn[T : @AndroidViewAutofill.IsAutofillId] VideoView::set_autofill_id(
  self : VideoView,
  id : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_autofill_id(id)
}

///|
/// Describes the autofill type of this view, so an `android.service.autofill.AutofillService` can create the proper `AutofillValue` when autofilling the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillType()>
pub fn VideoView::autofill_type(self : VideoView) -> Int32 {
  self.as_view().autofill_type()
}

///|
/// Gets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillHints()>
pub fn VideoView::autofill_hints(
  self : VideoView,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_view().autofill_hints()
}

///|
/// Gets the `View`'s current autofill value.
/// Docs: <https://developer.android.com/reference/android/view/View#getAutofillValue()>
pub fn VideoView::autofill_value(
  self : VideoView,
) -> @AndroidViewAutofill.AutofillValue? {
  self.as_view().autofill_value()
}

///|
/// Gets the mode for determining whether this view is important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForAutofill()>
pub fn VideoView::important_for_autofill(self : VideoView) -> Int32 {
  self.as_view().important_for_autofill()
}

///|
/// Sets the mode for determining whether this view is considered important for autofill.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAutofill(int)>
pub fn VideoView::set_important_for_autofill(
  self : VideoView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_autofill(mode)
}

///|
/// Hints the Android System whether the `android.app.assist.AssistStructure.ViewNode` associated with this view is considered important for autofill purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAutofill()>
pub fn VideoView::is_important_for_autofill(self : VideoView) -> Bool {
  self.as_view().is_important_for_autofill()
}

///|
/// Sets content sensitivity mode to determine whether this view displays sensitive content (e.g.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentSensitivity(int)>
pub fn VideoView::set_content_sensitivity(
  self : VideoView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_sensitivity(mode)
}

///|
/// Gets content sensitivity mode to determine whether this view displays sensitive content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentSensitivity()>
pub fn VideoView::content_sensitivity(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().content_sensitivity()
}

///|
/// Returns whether this view displays sensitive content, based on the value explicitly set by `#setContentSensitivity(int)`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isContentSensitive()>
pub fn VideoView::is_content_sensitive(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_content_sensitive()
}

///|
/// Gets the mode for determining whether this view is important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getImportantForContentCapture()>
pub fn VideoView::important_for_content_capture(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().important_for_content_capture()
}

///|
/// Sets the mode for determining whether this view is considered important for content capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForContentCapture(int)>
pub fn VideoView::set_important_for_content_capture(
  self : VideoView,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_important_for_content_capture(mode)
}

///|
/// Hints the Android System whether this view is considered important for content capture, based on the value explicitly set by `#setImportantForContentCapture(int)` and heuristics when
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForContentCapture()>
pub fn VideoView::is_important_for_content_capture(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_important_for_content_capture()
}

///|
/// Sets the (optional) `ContentCaptureSession` associated with this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setContentCaptureSession(android.view.contentcapture.ContentCaptureSession)>
pub fn[T : @AndroidViewContentcapture.IsContentCaptureSession] VideoView::set_content_capture_session(
  self : VideoView,
  content_capture_session : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_content_capture_session(content_capture_session)
}

///|
/// Gets the session used to notify content capture events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getContentCaptureSession()>
pub fn VideoView::content_capture_session(
  self : VideoView,
) -> @AndroidViewContentcapture.ContentCaptureSession? raise @JniRuntime.JniError {
  self.as_view().content_capture_session()
}

///|
/// Dispatch creation of `ViewStructure` down the hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideStructure(android.view.ViewStructure)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::dispatch_provide_structure(
  self : VideoView,
  structure : T,
) -> Unit {
  self.as_view().dispatch_provide_structure(structure)
}

///|
/// Dispatches creation of a `ViewStructure`s for autofill purposes down the hierarchy, when an Assist structure is being created as part of an autofill request.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchProvideAutofillStructure(android.view.ViewStructure,%20int)>
pub fn[T : @AndroidView.IsViewStructure] VideoView::dispatch_provide_autofill_structure(
  self : VideoView,
  structure : T,
  flags : Int32,
) -> Unit {
  self.as_view().dispatch_provide_autofill_structure(structure, flags)
}

///|
/// Computes whether this virtual autofill view is visible to the user.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isVisibleToUserForAutofill(int)>
pub fn VideoView::is_visible_to_user_for_autofill(
  self : VideoView,
  virtual_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_visible_to_user_for_autofill(virtual_id)
}

///|
/// Returns the delegate for implementing accessibility support via composition.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityDelegate()>
pub fn VideoView::accessibility_delegate(
  self : VideoView,
) -> @AndroidView.View_AccessibilityDelegate? raise @JniRuntime.JniError {
  self.as_view().accessibility_delegate()
}

///|
/// Sets a delegate for implementing accessibility support via composition (as opposed to inheritance).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDelegate(android.view.View.AccessibilityDelegate)>
pub fn[T : @AndroidView.IsView_AccessibilityDelegate] VideoView::set_accessibility_delegate(
  self : VideoView,
  delegate : T?,
) -> Unit {
  self.as_view().set_accessibility_delegate(delegate)
}

///|
/// Returns the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getStateDescription()>
pub fn VideoView::state_description(
  self : VideoView,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  self.as_view().state_description()
}

///|
/// Returns the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#getContentDescription()>
pub fn VideoView::content_description(
  self : VideoView,
) -> @JavaLang.CharSequence? {
  self.as_view().content_description()
}

///|
/// Sets the `View`'s state description.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setStateDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VideoView::set_state_description(
  self : VideoView,
  state_description : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_state_description(state_description)
}

///|
/// Sets the `View`'s content description.
/// Docs: <https://developer.android.com/reference/android/view/View#setContentDescription(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VideoView::set_content_description(
  self : VideoView,
  content_description : T,
) -> Unit {
  self.as_view().set_content_description(content_description)
}

///|
/// Sets the id of a view that screen readers are requested to visit after this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalBefore(int)>
pub fn VideoView::set_accessibility_traversal_before(
  self : VideoView,
  before_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_before(before_id)
}

///|
/// Gets the id of a view before which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalBefore()>
pub fn VideoView::accessibility_traversal_before(self : VideoView) -> Int32 {
  self.as_view().accessibility_traversal_before()
}

///|
/// Sets the id of a view that screen readers are requested to visit before this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityTraversalAfter(int)>
pub fn VideoView::set_accessibility_traversal_after(
  self : VideoView,
  after_id : Int32,
) -> Unit {
  self.as_view().set_accessibility_traversal_after(after_id)
}

///|
/// Gets the id of a view after which this one is visited in accessibility traversal.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityTraversalAfter()>
pub fn VideoView::accessibility_traversal_after(self : VideoView) -> Int32 {
  self.as_view().accessibility_traversal_after()
}

///|
/// Gets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getLabelFor()>
pub fn VideoView::label_for(self : VideoView) -> Int32 {
  self.as_view().label_for()
}

///|
/// Sets the id of a view for which this view serves as a label for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#setLabelFor(int)>
pub fn VideoView::set_label_for(self : VideoView, id : Int32) -> Unit {
  self.as_view().set_label_for(id)
}

///|
/// Returns true if this view has focus
/// Docs: <https://developer.android.com/reference/android/view/View#isFocused()>
pub fn VideoView::is_focused(self : VideoView) -> Bool {
  self.as_view().is_focused()
}

///|
/// Find the view in the hierarchy rooted at this view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/View#findFocus()>
pub fn VideoView::find_focus(self : VideoView) -> @AndroidView.View? {
  self.as_view().find_focus()
}

///|
/// Indicates whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollContainer()>
pub fn VideoView::is_scroll_container(self : VideoView) -> Bool {
  self.as_view().is_scroll_container()
}

///|
/// Change whether this view is one of the set of scrollable containers in its window.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollContainer(boolean)>
pub fn VideoView::set_scroll_container(
  self : VideoView,
  is_scroll_container : Bool,
) -> Unit {
  self.as_view().set_scroll_container(is_scroll_container)
}

///|
/// Returns the quality of the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheQuality()>
pub fn VideoView::drawing_cache_quality(self : VideoView) -> Int32 {
  self.as_view().drawing_cache_quality()
}

///|
/// Set the drawing cache quality of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheQuality(int)>
pub fn VideoView::set_drawing_cache_quality(
  self : VideoView,
  quality : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_quality(quality)
}

///|
/// Returns whether the screen should remain on, corresponding to the current value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeepScreenOn()>
pub fn VideoView::keep_screen_on(self : VideoView) -> Bool {
  self.as_view().keep_screen_on()
}

///|
/// Controls whether the screen should remain on, modifying the value of `#KEEP_SCREEN_ON`.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeepScreenOn(boolean)>
pub fn VideoView::set_keep_screen_on(
  self : VideoView,
  keep_screen_on : Bool,
) -> Unit {
  self.as_view().set_keep_screen_on(keep_screen_on)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusLeftId()>
pub fn VideoView::next_focus_left_id(self : VideoView) -> Int32 {
  self.as_view().next_focus_left_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_LEFT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusLeftId(int)>
pub fn VideoView::set_next_focus_left_id(
  self : VideoView,
  next_focus_left_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_left_id(next_focus_left_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusRightId()>
pub fn VideoView::next_focus_right_id(self : VideoView) -> Int32 {
  self.as_view().next_focus_right_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_RIGHT`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusRightId(int)>
pub fn VideoView::set_next_focus_right_id(
  self : VideoView,
  next_focus_right_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_right_id(next_focus_right_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusUpId()>
pub fn VideoView::next_focus_up_id(self : VideoView) -> Int32 {
  self.as_view().next_focus_up_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_UP`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusUpId(int)>
pub fn VideoView::set_next_focus_up_id(
  self : VideoView,
  next_focus_up_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_up_id(next_focus_up_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusDownId()>
pub fn VideoView::next_focus_down_id(self : VideoView) -> Int32 {
  self.as_view().next_focus_down_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_DOWN`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusDownId(int)>
pub fn VideoView::set_next_focus_down_id(
  self : VideoView,
  next_focus_down_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_down_id(next_focus_down_id)
}

///|
/// Gets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextFocusForwardId()>
pub fn VideoView::next_focus_forward_id(self : VideoView) -> Int32 {
  self.as_view().next_focus_forward_id()
}

///|
/// Sets the id of the view to use when the next focus is `#FOCUS_FORWARD`.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextFocusForwardId(int)>
pub fn VideoView::set_next_focus_forward_id(
  self : VideoView,
  next_focus_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_focus_forward_id(next_focus_forward_id)
}

///|
/// Gets the id of the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#getNextClusterForwardId()>
pub fn VideoView::next_cluster_forward_id(self : VideoView) -> Int32 {
  self.as_view().next_cluster_forward_id()
}

///|
/// Sets the id of the view to use as the root of the next keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setNextClusterForwardId(int)>
pub fn VideoView::set_next_cluster_forward_id(
  self : VideoView,
  next_cluster_forward_id : Int32,
) -> Unit {
  self.as_view().set_next_cluster_forward_id(next_cluster_forward_id)
}

///|
/// Returns the visibility of this view and all of its ancestors
/// Docs: <https://developer.android.com/reference/android/view/View#isShown()>
pub fn VideoView::is_shown(self : VideoView) -> Bool {
  self.as_view().is_shown()
}

///|
/// Called by the view hierarchy when the content insets for a window have changed, to allow it to adjust its content to fit within those windows.
/// Docs: <https://developer.android.com/reference/android/view/View#fitSystemWindows(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::fit_system_windows(
  self : VideoView,
  insets : T,
) -> Bool {
  self.as_view().fit_system_windows(insets)
}

///|
/// Called when the view should apply `WindowInsets` according to its internal policy.
/// Docs: <https://developer.android.com/reference/android/view/View#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] VideoView::on_apply_window_insets(
  self : VideoView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().on_apply_window_insets(insets)
}

///|
/// Set an `OnApplyWindowInsetsListener` to take over the policy for applying window insets to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnApplyWindowInsetsListener(android.view.View.OnApplyWindowInsetsListener)>
pub fn[T : @AndroidView.IsView_OnApplyWindowInsetsListener] VideoView::set_on_apply_window_insets_listener(
  self : VideoView,
  listener : T,
) -> Unit {
  self.as_view().set_on_apply_window_insets_listener(listener)
}

///|
/// Request to apply the given window insets to this view or another view in its subtree.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] VideoView::dispatch_apply_window_insets(
  self : VideoView,
  insets : T,
) -> @AndroidView.WindowInsets? {
  self.as_view().dispatch_apply_window_insets(insets)
}

///|
/// Sets a `WindowInsetsAnimation.Callback` to be notified about animations of windows that cause insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setWindowInsetsAnimationCallback(android.view.WindowInsetsAnimation.Callback)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation_Callback] VideoView::set_window_insets_animation_callback(
  self : VideoView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_window_insets_animation_callback(callback)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onPrepare(WindowInsetsAnimation)` when Window Insets animation is being prepared.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationPrepare(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] VideoView::dispatch_window_insets_animation_prepare(
  self : VideoView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_prepare(animation)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onStart(WindowInsetsAnimation, Bounds)` when Window Insets animation is started.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationStart(android.view.WindowInsetsAnimation,%20android.view.WindowInsetsAnimation.Bounds)>
pub fn[
  T0 : @AndroidView.IsWindowInsetsAnimation,
  T1 : @AndroidView.IsWindowInsetsAnimation_Bounds,
] VideoView::dispatch_window_insets_animation_start(
  self : VideoView,
  animation : T0,
  bounds : T1,
) -> @AndroidView.WindowInsetsAnimation_Bounds raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_start(animation, bounds)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onProgress(WindowInsets, List)` when Window Insets animation makes progress.
/// signature: (Landroid/view/WindowInsets;Ljava/util/List<Landroid/view/WindowInsetsAnimation;>;)Landroid/view/WindowInsets;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationProgress(android.view.WindowInsets,%20java.util.List)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @JavaUtil.IsList] VideoView::dispatch_window_insets_animation_progress(
  self : VideoView,
  insets : T0,
  running_animations : T1,
) -> @AndroidView.WindowInsets raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_window_insets_animation_progress(insets, running_animations)
}

///|
/// Dispatches `WindowInsetsAnimation.Callback#onEnd(WindowInsetsAnimation)` when Window Insets animation ends.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowInsetsAnimationEnd(android.view.WindowInsetsAnimation)>
pub fn[T : @AndroidView.IsWindowInsetsAnimation] VideoView::dispatch_window_insets_animation_end(
  self : VideoView,
  animation : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().dispatch_window_insets_animation_end(animation)
}

///|
/// Sets a list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemGestureExclusionRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] VideoView::set_system_gesture_exclusion_rects(
  self : VideoView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_system_gesture_exclusion_rects(rects)
}

///|
/// Retrieve the list of areas within this view's post-layout coordinate space where the system should not intercept touch or other pointing device gestures.
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemGestureExclusionRects()>
pub fn VideoView::system_gesture_exclusion_rects(
  self : VideoView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().system_gesture_exclusion_rects()
}

///|
/// Set a preference to keep the bounds of this view clear from floating windows above this view's window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClear(boolean)>
pub fn VideoView::set_prefer_keep_clear(
  self : VideoView,
  prefer_keep_clear : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear(prefer_keep_clear)
}

///|
/// Retrieve the preference for this view to be kept clear.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPreferKeepClear()>
pub fn VideoView::is_prefer_keep_clear(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_prefer_keep_clear()
}

///|
/// Set a preference to keep the provided rects clear from floating windows above this view's window.
/// signature: (Ljava/util/List<Landroid/graphics/Rect;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setPreferKeepClearRects(java.util.List)>
pub fn[T : @JavaUtil.IsList] VideoView::set_prefer_keep_clear_rects(
  self : VideoView,
  rects : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_prefer_keep_clear_rects(rects)
}

///|
/// signature: ()Ljava/util/List<Landroid/graphics/Rect;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getPreferKeepClearRects()>
pub fn VideoView::prefer_keep_clear_rects(
  self : VideoView,
) -> @JavaUtil.List[@AndroidGraphics.Rect] raise @JniRuntime.JniError {
  self.as_view().prefer_keep_clear_rects()
}

///|
/// Set the amount of offset applied to this view's stylus handwriting bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingBoundsOffsets(float,%20float,%20float,%20float)>
pub fn VideoView::set_handwriting_bounds_offsets(
  self : VideoView,
  offset_left : Float,
  offset_top : Float,
  offset_right : Float,
  offset_bottom : Float,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .set_handwriting_bounds_offsets(
    offset_left, offset_top, offset_right, offset_bottom,
  )
}

///|
/// Return the amount of offset applied to the left edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetLeft()>
pub fn VideoView::handwriting_bounds_offset_left(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_left()
}

///|
/// Return the amount of offset applied to the top edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetTop()>
pub fn VideoView::handwriting_bounds_offset_top(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_top()
}

///|
/// Return the amount of offset applied to the right edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetRight()>
pub fn VideoView::handwriting_bounds_offset_right(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_right()
}

///|
/// Return the amount of offset applied to the bottom edge of this view's handwriting bounds, in the unit of pixel.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingBoundsOffsetBottom()>
pub fn VideoView::handwriting_bounds_offset_bottom(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().handwriting_bounds_offset_bottom()
}

///|
/// Sets a callback which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegatorCallback(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VideoView::set_handwriting_delegator_callback(
  self : VideoView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegator_callback(callback)
}

///|
/// Returns the callback set by `#setHandwritingDelegatorCallback` which should be called when a stylus `MotionEvent` occurs within this view's bounds.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegatorCallback()>
pub fn VideoView::handwriting_delegator_callback(
  self : VideoView,
) -> @JavaLang.Runnable? raise @JniRuntime.JniError {
  self.as_view().handwriting_delegator_callback()
}

///|
/// Specifies that this view may act as a handwriting initiation delegator for a delegate editor view from the specified package.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatePackage(java.lang.String)>
pub fn VideoView::set_allowed_handwriting_delegate_package(
  self : VideoView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegate_package(allowed_package_name)
}

///|
/// Returns the allowed package for delegate editor views for which this view may act as a handwriting delegator, as set by `#setAllowedHandwritingDelegatePackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatePackageName()>
pub fn VideoView::allowed_handwriting_delegate_package_name(
  self : VideoView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegate_package_name()
}

///|
/// Sets this view to be a handwriting delegate.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsHandwritingDelegate(boolean)>
pub fn VideoView::set_is_handwriting_delegate(
  self : VideoView,
  is_handwriting_delegate : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_handwriting_delegate(is_handwriting_delegate)
}

///|
/// Returns whether this view has been set as a handwriting delegate by #setIsHandwritingDelegate}.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isHandwritingDelegate()>
pub fn VideoView::is_handwriting_delegate(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_handwriting_delegate()
}

///|
/// Specifies that a view from the specified package may act as a handwriting delegator for this delegate editor view.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowedHandwritingDelegatorPackage(java.lang.String)>
pub fn VideoView::set_allowed_handwriting_delegator_package(
  self : VideoView,
  allowed_package_name : String?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allowed_handwriting_delegator_package(allowed_package_name)
}

///|
/// Returns the allowed package for views which may act as a handwriting delegator for this delegate editor view, as set by `#setAllowedHandwritingDelegatorPackage`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAllowedHandwritingDelegatorPackageName()>
pub fn VideoView::allowed_handwriting_delegator_package_name(
  self : VideoView,
) -> String? raise @JniRuntime.JniError {
  self.as_view().allowed_handwriting_delegator_package_name()
}

///|
/// Sets flags configuring the handwriting delegation behavior for this delegate editor view.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setHandwritingDelegateFlags(int)>
pub fn VideoView::set_handwriting_delegate_flags(
  self : VideoView,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_handwriting_delegate_flags(flags)
}

///|
/// Returns flags configuring the handwriting delegation behavior for this delegate editor view, as set by `#setHandwritingDelegateFlags`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getHandwritingDelegateFlags()>
pub fn VideoView::handwriting_delegate_flags(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().handwriting_delegate_flags()
}

///|
/// Gets the coordinates of this view in the coordinate space of the `Surface` that contains the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInSurface(int[])>
pub fn VideoView::get_location_in_surface(
  self : VideoView,
  location : @JniRuntime.JIntArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().get_location_in_surface(location)
}

///|
/// Provide original WindowInsets that are dispatched to the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootWindowInsets()>
pub fn VideoView::root_window_insets(
  self : VideoView,
) -> @AndroidView.WindowInsets? {
  self.as_view().root_window_insets()
}

///|
/// Retrieves the single `WindowInsetsController` of the window this view is attached to.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowInsetsController()>
pub fn VideoView::window_insets_controller(
  self : VideoView,
) -> @AndroidView.WindowInsetsController? raise @JniRuntime.JniError {
  self.as_view().window_insets_controller()
}

///|
/// Walk up the View hierarchy to find the nearest `OnBackInvokedDispatcher`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#findOnBackInvokedDispatcher()>
pub fn VideoView::find_on_back_invoked_dispatcher(
  self : VideoView,
) -> @AndroidWindow.OnBackInvokedDispatcher? raise @JniRuntime.JniError {
  self.as_view().find_on_back_invoked_dispatcher()
}

///|
/// Compute insets that should be consumed by this view and the ones that should propagate to those under it.
/// Docs: <https://developer.android.com/reference/android/view/View#computeSystemWindowInsets(android.view.WindowInsets,%20android.graphics.Rect)>
pub fn[T0 : @AndroidView.IsWindowInsets, T1 : @AndroidGraphics.IsRect] VideoView::compute_system_window_insets(
  self : VideoView,
  in_ : T0,
  out_local_insets : T1,
) -> @AndroidView.WindowInsets? {
  self.as_view().compute_system_window_insets(in_, out_local_insets)
}

///|
/// Sets whether or not this view should account for system screen decorations such as the status bar and inset its content; that is, controlling whether the default implementation of `#fitSystemWindows(Rect)`
/// Docs: <https://developer.android.com/reference/android/view/View#setFitsSystemWindows(boolean)>
pub fn VideoView::set_fits_system_windows(
  self : VideoView,
  fit_system_windows : Bool,
) -> Unit {
  self.as_view().set_fits_system_windows(fit_system_windows)
}

///|
/// Check for state of `#setFitsSystemWindows(boolean)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getFitsSystemWindows()>
pub fn VideoView::fits_system_windows(self : VideoView) -> Bool {
  self.as_view().fits_system_windows()
}

///|
/// Ask that a new dispatch of `#fitSystemWindows(Rect)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFitSystemWindows()>
pub fn VideoView::request_fit_system_windows(self : VideoView) -> Unit {
  self.as_view().request_fit_system_windows()
}

///|
/// Ask that a new dispatch of `#onApplyWindowInsets(WindowInsets)` be performed.
/// Docs: <https://developer.android.com/reference/android/view/View#requestApplyInsets()>
pub fn VideoView::request_apply_insets(self : VideoView) -> Unit {
  self.as_view().request_apply_insets()
}

///|
/// Returns the visibility status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getVisibility()>
pub fn VideoView::visibility(self : VideoView) -> Int32 {
  self.as_view().visibility()
}

///|
/// Returns the enabled status for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isEnabled()>
pub fn VideoView::is_enabled(self : VideoView) -> Bool {
  self.as_view().is_enabled()
}

///|
/// Set the enabled state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setEnabled(boolean)>
pub fn VideoView::set_enabled(self : VideoView, enabled : Bool) -> Unit {
  self.as_view().set_enabled(enabled)
}

///|
/// Set whether this view can receive the focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(boolean)>
pub fn VideoView::set_focusable(self : VideoView, focusable : Bool) -> Unit {
  self.as_view().set_focusable(focusable)
}

///|
/// Sets whether this view can receive focus.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusable(int)>
pub fn VideoView::set_focusable_int(
  self : VideoView,
  focusable : Int32,
) -> Unit {
  self.as_view().set_focusable_int(focusable)
}

///|
/// Set whether this view can receive focus while in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusableInTouchMode(boolean)>
pub fn VideoView::set_focusable_in_touch_mode(
  self : VideoView,
  focusable_in_touch_mode : Bool,
) -> Unit {
  self.as_view().set_focusable_in_touch_mode(focusable_in_touch_mode)
}

///|
/// Sets the hints that help an `android.service.autofill.AutofillService` determine how to autofill the view with the user's data.
/// Docs: <https://developer.android.com/reference/android/view/View#setAutofillHints(java.lang.String[])>
pub fn VideoView::set_autofill_hints(
  self : VideoView,
  autofill_hints : @JniRuntime.JObjectArray[@JavaLang.JString]?,
) -> Unit {
  self.as_view().set_autofill_hints(autofill_hints)
}

///|
/// Set whether this view should have sound effects enabled for events such as clicking and touching.
/// Docs: <https://developer.android.com/reference/android/view/View#setSoundEffectsEnabled(boolean)>
pub fn VideoView::set_sound_effects_enabled(
  self : VideoView,
  sound_effects_enabled : Bool,
) -> Unit {
  self.as_view().set_sound_effects_enabled(sound_effects_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isSoundEffectsEnabled()>
pub fn VideoView::is_sound_effects_enabled(self : VideoView) -> Bool {
  self.as_view().is_sound_effects_enabled()
}

///|
/// Set whether this view should have haptic feedback for events such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/View#setHapticFeedbackEnabled(boolean)>
pub fn VideoView::set_haptic_feedback_enabled(
  self : VideoView,
  haptic_feedback_enabled : Bool,
) -> Unit {
  self.as_view().set_haptic_feedback_enabled(haptic_feedback_enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isHapticFeedbackEnabled()>
pub fn VideoView::is_haptic_feedback_enabled(self : VideoView) -> Bool {
  self.as_view().is_haptic_feedback_enabled()
}

///|
/// Set the layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutDirection(int)>
pub fn VideoView::set_layout_direction(
  self : VideoView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().set_layout_direction(layout_direction)
}

///|
/// Returns the resolved layout direction for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutDirection()>
pub fn VideoView::layout_direction(self : VideoView) -> Int32 {
  self.as_view().layout_direction()
}

///|
/// Indicates whether the view is currently tracking transient state that the app should not need to concern itself with saving and restoring, but that the framework should take special
/// Docs: <https://developer.android.com/reference/android/view/View#hasTransientState()>
pub fn VideoView::has_transient_state(self : VideoView) -> Bool {
  self.as_view().has_transient_state()
}

///|
/// Set whether this view is currently tracking transient state that the framework should attempt to preserve when possible.
/// Docs: <https://developer.android.com/reference/android/view/View#setHasTransientState(boolean)>
pub fn VideoView::set_has_transient_state(
  self : VideoView,
  has_transient_state : Bool,
) -> Unit {
  self.as_view().set_has_transient_state(has_transient_state)
}

///|
/// Returns true if this view is currently attached to a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isAttachedToWindow()>
pub fn VideoView::is_attached_to_window(self : VideoView) -> Bool {
  self.as_view().is_attached_to_window()
}

///|
/// Returns true if this view has been through at least one layout since it was last attached to or detached from a window.
/// Docs: <https://developer.android.com/reference/android/view/View#isLaidOut()>
pub fn VideoView::is_laid_out(self : VideoView) -> Bool {
  self.as_view().is_laid_out()
}

///|
/// If this view doesn't do any drawing on its own, set this flag to allow further optimizations.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotDraw(boolean)>
pub fn VideoView::set_will_not_draw(
  self : VideoView,
  will_not_draw : Bool,
) -> Unit {
  self.as_view().set_will_not_draw(will_not_draw)
}

///|
/// Returns whether or not this View draws on its own.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotDraw()>
pub fn VideoView::will_not_draw(self : VideoView) -> Bool {
  self.as_view().will_not_draw()
}

///|
/// When a View's drawing cache is enabled, drawing is redirected to an offscreen bitmap.
/// Docs: <https://developer.android.com/reference/android/view/View#setWillNotCacheDrawing(boolean)>
pub fn VideoView::set_will_not_cache_drawing(
  self : VideoView,
  will_not_cache_drawing : Bool,
) -> Unit {
  self.as_view().set_will_not_cache_drawing(will_not_cache_drawing)
}

///|
/// Returns whether or not this View can cache its drawing or not.
/// Docs: <https://developer.android.com/reference/android/view/View#willNotCacheDrawing()>
pub fn VideoView::will_not_cache_drawing(self : VideoView) -> Bool {
  self.as_view().will_not_cache_drawing()
}

///|
/// Indicates whether this view reacts to click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isClickable()>
pub fn VideoView::is_clickable(self : VideoView) -> Bool {
  self.as_view().is_clickable()
}

///|
/// Enables or disables click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setClickable(boolean)>
pub fn VideoView::set_clickable(self : VideoView, clickable : Bool) -> Unit {
  self.as_view().set_clickable(clickable)
}

///|
/// Enables or disables click events for this view when disabled.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAllowClickWhenDisabled(boolean)>
pub fn VideoView::set_allow_click_when_disabled(
  self : VideoView,
  clickable_when_disabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_allow_click_when_disabled(clickable_when_disabled)
}

///|
/// Indicates whether this view reacts to long click events or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isLongClickable()>
pub fn VideoView::is_long_clickable(self : VideoView) -> Bool {
  self.as_view().is_long_clickable()
}

///|
/// Enables or disables long click events for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLongClickable(boolean)>
pub fn VideoView::set_long_clickable(
  self : VideoView,
  long_clickable : Bool,
) -> Unit {
  self.as_view().set_long_clickable(long_clickable)
}

///|
/// Indicates whether this view reacts to context clicks or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isContextClickable()>
pub fn VideoView::is_context_clickable(self : VideoView) -> Bool {
  self.as_view().is_context_clickable()
}

///|
/// Enables or disables context clicking for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setContextClickable(boolean)>
pub fn VideoView::set_context_clickable(
  self : VideoView,
  context_clickable : Bool,
) -> Unit {
  self.as_view().set_context_clickable(context_clickable)
}

///|
/// Sets the pressed state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPressed(boolean)>
pub fn VideoView::set_pressed(self : VideoView, pressed : Bool) -> Unit {
  self.as_view().set_pressed(pressed)
}

///|
/// Dispatch setPressed to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetPressed(boolean)>
pub fn VideoView::dispatch_set_pressed(
  self : VideoView,
  pressed : Bool,
) -> Unit {
  self.as_view().dispatch_set_pressed(pressed)
}

///|
/// Indicates whether the view is currently in pressed state.
/// Docs: <https://developer.android.com/reference/android/view/View#isPressed()>
pub fn VideoView::is_pressed(self : VideoView) -> Bool {
  self.as_view().is_pressed()
}

///|
/// Indicates whether this view will save its state (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveEnabled()>
pub fn VideoView::is_save_enabled(self : VideoView) -> Bool {
  self.as_view().is_save_enabled()
}

///|
/// Controls whether the saving of this view's state is enabled (that is, whether its `#onSaveInstanceState` method will be called).
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveEnabled(boolean)>
pub fn VideoView::set_save_enabled(self : VideoView, enabled : Bool) -> Unit {
  self.as_view().set_save_enabled(enabled)
}

///|
/// Gets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#getFilterTouchesWhenObscured()>
pub fn VideoView::filter_touches_when_obscured(self : VideoView) -> Bool {
  self.as_view().filter_touches_when_obscured()
}

///|
/// Sets whether the framework should discard touches when the view's window is obscured by another visible window at the touched location.
/// Docs: <https://developer.android.com/reference/android/view/View#setFilterTouchesWhenObscured(boolean)>
pub fn VideoView::set_filter_touches_when_obscured(
  self : VideoView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_filter_touches_when_obscured(enabled)
}

///|
/// Indicates whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isSaveFromParentEnabled()>
pub fn VideoView::is_save_from_parent_enabled(self : VideoView) -> Bool {
  self.as_view().is_save_from_parent_enabled()
}

///|
/// Controls whether the entire hierarchy under this view will save its state when a state saving traversal occurs from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setSaveFromParentEnabled(boolean)>
pub fn VideoView::set_save_from_parent_enabled(
  self : VideoView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_save_from_parent_enabled(enabled)
}

///|
/// Returns whether this View is currently able to take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusable()>
pub fn VideoView::is_focusable(self : VideoView) -> Bool {
  self.as_view().is_focusable()
}

///|
/// Returns the focusable setting for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusable()>
pub fn VideoView::focusable(self : VideoView) -> Int32 {
  self.as_view().focusable()
}

///|
/// When a view is focusable, it may not want to take focus when in touch mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusableInTouchMode()>
pub fn VideoView::is_focusable_in_touch_mode(self : VideoView) -> Bool {
  self.as_view().is_focusable_in_touch_mode()
}

///|
/// Returns whether the view should be treated as a focusable unit by screen reader accessibility tools.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isScreenReaderFocusable()>
pub fn VideoView::is_screen_reader_focusable(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_screen_reader_focusable()
}

///|
/// Sets whether this View should be a focusable element for screen readers and include non-focusable Views from its subtree when providing feedback.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScreenReaderFocusable(boolean)>
pub fn VideoView::set_screen_reader_focusable(
  self : VideoView,
  screen_reader_focusable : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_screen_reader_focusable(screen_reader_focusable)
}

///|
/// Gets whether this view is a heading for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityHeading()>
pub fn VideoView::is_accessibility_heading(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_heading()
}

///|
/// Set if view is a heading for a section of content for accessibility purposes.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityHeading(boolean)>
pub fn VideoView::set_accessibility_heading(
  self : VideoView,
  is_heading : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_heading(is_heading)
}

///|
/// Find the nearest view in the specified direction that can take focus.
/// Docs: <https://developer.android.com/reference/android/view/View#focusSearch(int)>
pub fn VideoView::focus_search(
  self : VideoView,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().focus_search(direction)
}

///|
/// Returns whether this View is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#isKeyboardNavigationCluster()>
pub fn VideoView::is_keyboard_navigation_cluster(self : VideoView) -> Bool {
  self.as_view().is_keyboard_navigation_cluster()
}

///|
/// Set whether this view is a root of a keyboard navigation cluster.
/// Docs: <https://developer.android.com/reference/android/view/View#setKeyboardNavigationCluster(boolean)>
pub fn VideoView::set_keyboard_navigation_cluster(
  self : VideoView,
  is_cluster : Bool,
) -> Unit {
  self.as_view().set_keyboard_navigation_cluster(is_cluster)
}

///|
/// Returns whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isFocusedByDefault()>
pub fn VideoView::is_focused_by_default(self : VideoView) -> Bool {
  self.as_view().is_focused_by_default()
}

///|
/// Sets whether this View should receive focus when the focus is restored for the view hierarchy containing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setFocusedByDefault(boolean)>
pub fn VideoView::set_focused_by_default(
  self : VideoView,
  is_focused_by_default : Bool,
) -> Unit {
  self.as_view().set_focused_by_default(is_focused_by_default)
}

///|
/// Find the nearest keyboard navigation cluster in the specified direction.
/// Docs: <https://developer.android.com/reference/android/view/View#keyboardNavigationClusterSearch(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] VideoView::keyboard_navigation_cluster_search(
  self : VideoView,
  current_cluster : T,
  direction : Int32,
) -> @AndroidView.View? {
  self.as_view().keyboard_navigation_cluster_search(current_cluster, direction)
}

///|
/// This method is the last chance for the focused view and its ancestors to respond to an arrow key.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchUnhandledMove(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] VideoView::dispatch_unhandled_move(
  self : VideoView,
  focused : T,
  direction : Int32,
) -> Bool {
  self.as_view().dispatch_unhandled_move(focused, direction)
}

///|
/// Sets whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#setDefaultFocusHighlightEnabled(boolean)>
pub fn VideoView::set_default_focus_highlight_enabled(
  self : VideoView,
  default_focus_highlight_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_default_focus_highlight_enabled(default_focus_highlight_enabled)
}

///|
/// Returns whether this View should use a default focus highlight when it gets focused but doesn't have `android.R.attr#state_focused` defined in its background.
/// Docs: <https://developer.android.com/reference/android/view/View#getDefaultFocusHighlightEnabled()>
pub fn VideoView::default_focus_highlight_enabled(self : VideoView) -> Bool {
  self.as_view().default_focus_highlight_enabled()
}

///|
/// Find and return all focusable views that are descendants of this view, possibly including this view if it is focusable itself.
/// signature: (I)Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusables(int)>
pub fn VideoView::get_focusables(
  self : VideoView,
  direction : Int32,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().get_focusables(direction)
}

///|
/// Add any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int)>
pub fn[T : @JavaUtil.IsArrayList] VideoView::add_focusables(
  self : VideoView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_focusables(views, direction)
}

///|
/// Adds any focusable views that are descendants of this view (possibly including this view if it is focusable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;II)V
/// Docs: <https://developer.android.com/reference/android/view/View#addFocusables(java.util.ArrayList,%20int,%20int)>
pub fn[T : @JavaUtil.IsArrayList] VideoView::add_focusables_int(
  self : VideoView,
  views : T,
  direction : Int32,
  focusable_mode : Int32,
) -> Unit {
  self.as_view().add_focusables_int(views, direction, focusable_mode)
}

///|
/// Adds any keyboard navigation cluster roots that are descendants of this view (possibly including this view if it is a cluster root itself) to views.
/// signature: (Ljava/util/Collection<Landroid/view/View;>;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#addKeyboardNavigationClusters(java.util.Collection,%20int)>
pub fn[T : @JavaUtil.IsCollection] VideoView::add_keyboard_navigation_clusters(
  self : VideoView,
  views : T,
  direction : Int32,
) -> Unit {
  self.as_view().add_keyboard_navigation_clusters(views, direction)
}

///|
/// Finds the Views that contain given text.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;Ljava/lang/CharSequence;I)V
/// Docs: <https://developer.android.com/reference/android/view/View#findViewsWithText(java.util.ArrayList,%20java.lang.CharSequence,%20int)>
pub fn[T0 : @JavaUtil.IsArrayList, T1 : @JavaLang.ToCharSequence] VideoView::find_views_with_text(
  self : VideoView,
  out_views : T0,
  searched : T1,
  flags : Int32,
) -> Unit {
  self.as_view().find_views_with_text(out_views, searched, flags)
}

///|
/// Find and return all touchable views that are descendants of this view, possibly including this view if it is touchable itself.
/// signature: ()Ljava/util/ArrayList<Landroid/view/View;>;
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchables()>
pub fn VideoView::touchables(
  self : VideoView,
) -> @JavaUtil.ArrayList[@AndroidView.View]? {
  self.as_view().touchables()
}

///|
/// Add any touchable views that are descendants of this view (possibly including this view if it is touchable itself) to views.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addTouchables(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] VideoView::add_touchables(
  self : VideoView,
  views : T,
) -> Unit {
  self.as_view().add_touchables(views)
}

///|
/// Returns whether this View is accessibility focused.
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityFocused()>
pub fn VideoView::is_accessibility_focused(self : VideoView) -> Bool {
  self.as_view().is_accessibility_focused()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus()>
pub fn VideoView::request_focus(self : VideoView) -> Bool {
  self.as_view().request_focus()
}

///|
/// Gives focus to the default-focus view in the view hierarchy that has this view as a root.
/// Docs: <https://developer.android.com/reference/android/view/View#restoreDefaultFocus()>
pub fn VideoView::restore_default_focus(self : VideoView) -> Bool {
  self.as_view().restore_default_focus()
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it a hint about what direction focus is heading.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int)>
pub fn VideoView::request_focus_int(
  self : VideoView,
  direction : Int32,
) -> Bool {
  self.as_view().request_focus_int(direction)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants and give it hints about the direction and a specific rectangle that the focus is coming from.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocus(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::request_focus_int_rect(
  self : VideoView,
  direction : Int32,
  previously_focused_rect : T,
) -> Bool {
  self.as_view().request_focus_int_rect(direction, previously_focused_rect)
}

///|
/// Call this to try to give focus to a specific view or to one of its descendants.
/// Docs: <https://developer.android.com/reference/android/view/View#requestFocusFromTouch()>
pub fn VideoView::request_focus_from_touch(self : VideoView) -> Bool {
  self.as_view().request_focus_from_touch()
}

///|
/// Sets the live region mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityLiveRegion(int)>
pub fn VideoView::set_accessibility_live_region(
  self : VideoView,
  mode : Int32,
) -> Unit {
  self.as_view().set_accessibility_live_region(mode)
}

///|
/// Gets the live region mode for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getAccessibilityLiveRegion()>
pub fn VideoView::accessibility_live_region(self : VideoView) -> Int32 {
  self.as_view().accessibility_live_region()
}

///|
/// Sets how to determine whether this view is important for accessibility which is if it fires accessibility events and if it is reported to accessibility services that query the screen.
/// Docs: <https://developer.android.com/reference/android/view/View#setImportantForAccessibility(int)>
pub fn VideoView::set_important_for_accessibility(
  self : VideoView,
  mode : Int32,
) -> Unit {
  self.as_view().set_important_for_accessibility(mode)
}

///|
/// Computes whether this view should be exposed for accessibility.
/// Docs: <https://developer.android.com/reference/android/view/View#isImportantForAccessibility()>
pub fn VideoView::is_important_for_accessibility(self : VideoView) -> Bool {
  self.as_view().is_important_for_accessibility()
}

///|
/// Gets the parent for accessibility purposes.
/// Docs: <https://developer.android.com/reference/android/view/View#getParentForAccessibility()>
pub fn VideoView::parent_for_accessibility(
  self : VideoView,
) -> @AndroidView.ViewParent? {
  self.as_view().parent_for_accessibility()
}

///|
/// Adds the children of this View relevant for accessibility to the given list as output.
/// signature: (Ljava/util/ArrayList<Landroid/view/View;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#addChildrenForAccessibility(java.util.ArrayList)>
pub fn[T : @JavaUtil.IsArrayList] VideoView::add_children_for_accessibility(
  self : VideoView,
  out_children : T,
) -> Unit {
  self.as_view().add_children_for_accessibility(out_children)
}

///|
/// Whether this view should restrict accessibility service access only to services that have the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool` property set
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAccessibilityDataSensitive()>
pub fn VideoView::is_accessibility_data_sensitive(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_accessibility_data_sensitive()
}

///|
/// Specifies whether this view should only allow interactions from `android.accessibilityservice.AccessibilityService`s with the `android.accessibilityservice.AccessibilityServiceInfo#isAccessibilityTool`
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAccessibilityDataSensitive(int)>
pub fn VideoView::set_accessibility_data_sensitive(
  self : VideoView,
  accessibility_data_sensitive : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_accessibility_data_sensitive(accessibility_data_sensitive)
}

///|
/// Changes the visibility of this View without triggering any other changes.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionVisibility(int)>
pub fn VideoView::set_transition_visibility(
  self : VideoView,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_visibility(visibility)
}

///|
/// Report an accessibility action to this view's parents for delegated processing.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPrePerformAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VideoView::dispatch_nested_pre_perform_accessibility_action(
  self : VideoView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_pre_perform_accessibility_action(action, arguments)
}

///|
/// Performs the specified accessibility action on the view.
/// Docs: <https://developer.android.com/reference/android/view/View#performAccessibilityAction(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] VideoView::perform_accessibility_action(
  self : VideoView,
  action : Int32,
  arguments : T?,
) -> Bool {
  self.as_view().perform_accessibility_action(action, arguments)
}

///|
/// Tells whether the `View` is in the state between `#onStartTemporaryDetach()` and `#onFinishTemporaryDetach()`.
/// Docs: <https://developer.android.com/reference/android/view/View#isTemporarilyDetached()>
pub fn VideoView::is_temporarily_detached(self : VideoView) -> Bool {
  self.as_view().is_temporarily_detached()
}

///|
/// Dispatch `#onStartTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchStartTemporaryDetach()>
pub fn VideoView::dispatch_start_temporary_detach(self : VideoView) -> Unit {
  self.as_view().dispatch_start_temporary_detach()
}

///|
/// This is called when a container is going to temporarily detach a child, with `ViewGroup#detachViewFromParent(View) ViewGroup.detachViewFromParent`.
/// Docs: <https://developer.android.com/reference/android/view/View#onStartTemporaryDetach()>
pub fn VideoView::on_start_temporary_detach(self : VideoView) -> Unit {
  self.as_view().on_start_temporary_detach()
}

///|
/// Dispatch `#onFinishTemporaryDetach()` to this View and its direct children if this is a container View.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchFinishTemporaryDetach()>
pub fn VideoView::dispatch_finish_temporary_detach(self : VideoView) -> Unit {
  self.as_view().dispatch_finish_temporary_detach()
}

///|
/// Called after `#onStartTemporaryDetach` when the container is done changing the view.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishTemporaryDetach()>
pub fn VideoView::on_finish_temporary_detach(self : VideoView) -> Unit {
  self.as_view().on_finish_temporary_detach()
}

///|
/// Return the global `KeyEvent.DispatcherState KeyEvent.DispatcherState` for this view's window.
/// Docs: <https://developer.android.com/reference/android/view/View#getKeyDispatcherState()>
pub fn VideoView::key_dispatcher_state(
  self : VideoView,
) -> @AndroidView.KeyEvent_DispatcherState? {
  self.as_view().key_dispatcher_state()
}

///|
/// Dispatch a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEventPreIme(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::dispatch_key_event_pre_ime(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event_pre_ime(event)
}

///|
/// Dispatch a key event to the next view on the focus path.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::dispatch_key_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_event(event)
}

///|
/// Dispatches a key shortcut event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchKeyShortcutEvent(android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::dispatch_key_shortcut_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_key_shortcut_event(event)
}

///|
/// Pass the touch screen motion event down to the target view, or this view if it is the target.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTouchEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_touch_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_touch_event(event)
}

///|
/// Filter the touch event to apply security policies.
/// Docs: <https://developer.android.com/reference/android/view/View#onFilterTouchEventForSecurity(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_filter_touch_event_for_security(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().on_filter_touch_event_for_security(event)
}

///|
/// Pass a trackball motion event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchTrackballEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_trackball_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_trackball_event(event)
}

///|
/// Pass a captured pointer event down to the focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_captured_pointer_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_captured_pointer_event(event)
}

///|
/// Dispatch a generic motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_generic_motion_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_motion_event(event)
}

///|
/// Dispatch a hover event.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_hover_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_hover_event(event)
}

///|
/// Dispatch a generic motion event to the view under the first pointer.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_generic_pointer_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_pointer_event(event)
}

///|
/// Dispatch a generic motion event to the currently focused view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchGenericFocusedEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::dispatch_generic_focused_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_generic_focused_event(event)
}

///|
/// Called when the window containing this view gains or loses window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowFocusChanged(boolean)>
pub fn VideoView::dispatch_window_focus_changed(
  self : VideoView,
  has_focus : Bool,
) -> Unit {
  self.as_view().dispatch_window_focus_changed(has_focus)
}

///|
/// Called when the window containing this view gains or loses focus.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowFocusChanged(boolean)>
pub fn VideoView::on_window_focus_changed(
  self : VideoView,
  has_window_focus : Bool,
) -> Unit {
  self.as_view().on_window_focus_changed(has_window_focus)
}

///|
/// Returns true if this view is in a window that currently has window focus.
/// Docs: <https://developer.android.com/reference/android/view/View#hasWindowFocus()>
pub fn VideoView::has_window_focus(self : VideoView) -> Bool {
  self.as_view().has_window_focus()
}

///|
/// Dispatch a view visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] VideoView::dispatch_visibility_changed(
  self : VideoView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_visibility_changed(changed_view, visibility)
}

///|
/// Called when the visibility of the view or an ancestor of the view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityChanged(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] VideoView::on_visibility_changed(
  self : VideoView,
  changed_view : T,
  visibility : Int32,
) -> Unit {
  self.as_view().on_visibility_changed(changed_view, visibility)
}

///|
/// Dispatch a hint about whether this view is displayed.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDisplayHint(int)>
pub fn VideoView::dispatch_display_hint(self : VideoView, hint : Int32) -> Unit {
  self.as_view().dispatch_display_hint(hint)
}

///|
/// Gives this view a hint about whether is displayed or not.
/// Docs: <https://developer.android.com/reference/android/view/View#onDisplayHint(int)>
pub fn VideoView::on_display_hint(self : VideoView, hint : Int32) -> Unit {
  self.as_view().on_display_hint(hint)
}

///|
/// Dispatch a window visibility change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowVisibilityChanged(int)>
pub fn VideoView::dispatch_window_visibility_changed(
  self : VideoView,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_window_visibility_changed(visibility)
}

///|
/// Called when the user-visibility of this View is potentially affected by a change to this view itself, an ancestor view or the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#onVisibilityAggregated(boolean)>
pub fn VideoView::on_visibility_aggregated(
  self : VideoView,
  is_visible : Bool,
) -> Unit {
  self.as_view().on_visibility_aggregated(is_visible)
}

///|
/// Returns the current visibility of the window this view is attached to (either `#GONE`, `#INVISIBLE`, or `#VISIBLE`).
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibility()>
pub fn VideoView::window_visibility(self : VideoView) -> Int32 {
  self.as_view().window_visibility()
}

///|
/// Retrieve the overall visible display size in which the window this view is attached to has been positioned in.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowVisibleDisplayFrame(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_window_visible_display_frame(
  self : VideoView,
  out_rect : T,
) -> Unit {
  self.as_view().get_window_visible_display_frame(out_rect)
}

///|
/// Dispatch a notification about a resource configuration change down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] VideoView::dispatch_configuration_changed(
  self : VideoView,
  new_config : T,
) -> Unit {
  self.as_view().dispatch_configuration_changed(new_config)
}

///|
/// Called when the current configuration of the resources being used by the application have changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] VideoView::on_configuration_changed(
  self : VideoView,
  new_config : T,
) -> Unit {
  self.as_view().on_configuration_changed(new_config)
}

///|
/// Returns the touch mode state associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isInTouchMode()>
pub fn VideoView::is_in_touch_mode(self : VideoView) -> Bool {
  self.as_view().is_in_touch_mode()
}

///|
/// Returns the context the view is running in, through which it can access the current theme, resources, etc.
/// Docs: <https://developer.android.com/reference/android/view/View#getContext()>
pub fn VideoView::context(self : VideoView) -> @AndroidContent.Context {
  self.as_view().context()
}

///|
/// Handle a key event before it is processed by any input method associated with the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyPreIme(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_pre_ime(
  self : VideoView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_pre_ime(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyLongPress(int, KeyEvent)` KeyEvent.Callback.onKeyLongPress()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyLongPress(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_long_press(
  self : VideoView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_long_press(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyUp(int, KeyEvent)` KeyEvent.Callback.onKeyUp()}: perform clicking of the view when `KeyEvent#KEYCODE_DPAD_CENTER`, `KeyEvent#KEYCODE_ENTER` or
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyUp(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_up(
  self : VideoView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_up(key_code, event)
}

///|
/// Default implementation of `KeyEvent.Callback#onKeyMultiple(int, int, KeyEvent)` KeyEvent.Callback.onKeyMultiple()}: always returns false (doesn't handle the event).
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyMultiple(int,%20int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_multiple(
  self : VideoView,
  key_code : Int32,
  repeat_count : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_multiple(key_code, repeat_count, event)
}

///|
/// Called on the focused view when a key shortcut event is not handled.
/// Docs: <https://developer.android.com/reference/android/view/View#onKeyShortcut(int,%20android.view.KeyEvent)>
pub fn[T : @AndroidView.IsKeyEvent] VideoView::on_key_shortcut(
  self : VideoView,
  key_code : Int32,
  event : T,
) -> Bool {
  self.as_view().on_key_shortcut(key_code, event)
}

///|
/// Check whether the called view is a text editor, in which case it would make sense to automatically display a soft input window for it.
/// Docs: <https://developer.android.com/reference/android/view/View#onCheckIsTextEditor()>
pub fn VideoView::on_check_is_text_editor(self : VideoView) -> Bool {
  self.as_view().on_check_is_text_editor()
}

///|
/// Called by the `android.view.inputmethod.InputMethodManager` when a view who is not the current input connection target is trying to make a call on the manager.
/// Docs: <https://developer.android.com/reference/android/view/View#checkInputConnectionProxy(android.view.View)>
pub fn[T : @AndroidView.IsView] VideoView::check_input_connection_proxy(
  self : VideoView,
  view : T,
) -> Bool {
  self.as_view().check_input_connection_proxy(view)
}

///|
/// Show the context menu for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#createContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] VideoView::create_context_menu(
  self : VideoView,
  menu : T,
) -> Unit {
  self.as_view().create_context_menu(menu)
}

///|
/// Views should implement this if they have extra information to associate with the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#getContextMenuInfo()>
pub fn VideoView::context_menu_info(
  self : VideoView,
) -> @AndroidView.ContextMenu_ContextMenuInfo? {
  self.as_view().context_menu_info()
}

///|
/// Views should implement this if the view itself is going to add items to the context menu.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateContextMenu(android.view.ContextMenu)>
pub fn[T : @AndroidView.IsContextMenu] VideoView::on_create_context_menu(
  self : VideoView,
  menu : T,
) -> Unit {
  self.as_view().on_create_context_menu(menu)
}

///|
/// Implement this method to handle generic motion events.
/// Docs: <https://developer.android.com/reference/android/view/View#onGenericMotionEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_generic_motion_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().on_generic_motion_event(event)
}

///|
/// Implement this method to handle hover events.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_hover_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().on_hover_event(event)
}

///|
/// Returns true if the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#isHovered()>
pub fn VideoView::is_hovered(self : VideoView) -> Bool {
  self.as_view().is_hovered()
}

///|
/// Sets whether the view is currently hovered.
/// Docs: <https://developer.android.com/reference/android/view/View#setHovered(boolean)>
pub fn VideoView::set_hovered(self : VideoView, hovered : Bool) -> Unit {
  self.as_view().set_hovered(hovered)
}

///|
/// Implement this method to handle hover state changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onHoverChanged(boolean)>
pub fn VideoView::on_hover_changed(self : VideoView, hovered : Bool) -> Unit {
  self.as_view().on_hover_changed(hovered)
}

///|
/// Cancels a pending long press.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelLongPress()>
pub fn VideoView::cancel_long_press(self : VideoView) -> Unit {
  self.as_view().cancel_long_press()
}

///|
/// Sets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#setTouchDelegate(android.view.TouchDelegate)>
pub fn[T : @AndroidView.IsTouchDelegate] VideoView::set_touch_delegate(
  self : VideoView,
  delegate : T,
) -> Unit {
  self.as_view().set_touch_delegate(delegate)
}

///|
/// Gets the TouchDelegate for this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getTouchDelegate()>
pub fn VideoView::touch_delegate(
  self : VideoView,
) -> @AndroidView.TouchDelegate? {
  self.as_view().touch_delegate()
}

///|
/// Request unbuffered dispatch of the given stream of MotionEvents to this View.
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::request_unbuffered_dispatch(
  self : VideoView,
  event : T,
) -> Unit {
  self.as_view().request_unbuffered_dispatch(event)
}

///|
/// Request unbuffered dispatch of the given event source class to this view.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requestUnbufferedDispatch(int)>
pub fn VideoView::request_unbuffered_dispatch_int(
  self : VideoView,
  source : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().request_unbuffered_dispatch_int(source)
}

///|
/// Change the view's z order in the tree, so it's on top of other sibling views.
/// Docs: <https://developer.android.com/reference/android/view/View#bringToFront()>
pub fn VideoView::bring_to_front(self : VideoView) -> Unit {
  self.as_view().bring_to_front()
}

///|
/// This is called in response to an internal scroll in this view (i.e., the view scrolled its own contents).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollChanged(int,%20int,%20int,%20int)>
pub fn VideoView::on_scroll_changed(
  self : VideoView,
  l : Int32,
  t : Int32,
  oldl : Int32,
  oldt : Int32,
) -> Unit {
  self.as_view().on_scroll_changed(l, t, oldl, oldt)
}

///|
/// This is called during layout when the size of this view has changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onSizeChanged(int,%20int,%20int,%20int)>
pub fn VideoView::on_size_changed(
  self : VideoView,
  w : Int32,
  h : Int32,
  oldw : Int32,
  oldh : Int32,
) -> Unit {
  self.as_view().on_size_changed(w, h, oldw, oldh)
}

///|
/// Gets the parent of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getParent()>
pub fn VideoView::parent(self : VideoView) -> @AndroidView.ViewParent? {
  self.as_view().parent()
}

///|
/// Set the horizontal scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollX(int)>
pub fn VideoView::set_scroll_x(self : VideoView, value : Int32) -> Unit {
  self.as_view().set_scroll_x(value)
}

///|
/// Set the vertical scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollY(int)>
pub fn VideoView::set_scroll_y(self : VideoView, value : Int32) -> Unit {
  self.as_view().set_scroll_y(value)
}

///|
/// Return the scrolled left position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollX()>
pub fn VideoView::scroll_x(self : VideoView) -> Int32 {
  self.as_view().scroll_x()
}

///|
/// Return the scrolled top position of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollY()>
pub fn VideoView::scroll_y(self : VideoView) -> Int32 {
  self.as_view().scroll_y()
}

///|
/// Return the width of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getWidth()>
pub fn VideoView::width(self : VideoView) -> Int32 {
  self.as_view().width()
}

///|
/// Return the height of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getHeight()>
pub fn VideoView::height(self : VideoView) -> Int32 {
  self.as_view().height()
}

///|
/// Return the visible drawing bounds of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_drawing_rect(
  self : VideoView,
  out_rect : T,
) -> Unit {
  self.as_view().get_drawing_rect(out_rect)
}

///|
/// Like `#getMeasuredWidthAndState()`, but only returns the raw width component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidth()>
pub fn VideoView::measured_width(self : VideoView) -> Int32 {
  self.as_view().measured_width()
}

///|
/// Return the full width measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredWidthAndState()>
pub fn VideoView::measured_width_and_state(self : VideoView) -> Int32 {
  self.as_view().measured_width_and_state()
}

///|
/// Like `#getMeasuredHeightAndState()`, but only returns the raw height component (that is the result is masked by `#MEASURED_SIZE_MASK`).
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeight()>
pub fn VideoView::measured_height(self : VideoView) -> Int32 {
  self.as_view().measured_height()
}

///|
/// Return the full height measurement information for this view as computed by the most recent call to `#measure(int, int)`.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredHeightAndState()>
pub fn VideoView::measured_height_and_state(self : VideoView) -> Int32 {
  self.as_view().measured_height_and_state()
}

///|
/// Return only the state bits of `#getMeasuredWidthAndState()` and `#getMeasuredHeightAndState()`, combined into one integer.
/// Docs: <https://developer.android.com/reference/android/view/View#getMeasuredState()>
pub fn VideoView::measured_state(self : VideoView) -> Int32 {
  self.as_view().measured_state()
}

///|
/// The transform matrix of this view, which is calculated based on the current rotation, scale, and pivot properties.
/// Docs: <https://developer.android.com/reference/android/view/View#getMatrix()>
pub fn VideoView::matrix(self : VideoView) -> @AndroidGraphics.Matrix? {
  self.as_view().matrix()
}

///|
/// Gets the distance along the Z axis from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getCameraDistance()>
pub fn VideoView::camera_distance(self : VideoView) -> Float {
  self.as_view().camera_distance()
}

///|
/// Sets the distance along the Z axis (orthogonal to the X/Y plane on which views are drawn) from the camera to this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setCameraDistance(float)>
pub fn VideoView::set_camera_distance(
  self : VideoView,
  distance : Float,
) -> Unit {
  self.as_view().set_camera_distance(distance)
}

///|
/// The degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotation()>
pub fn VideoView::rotation(self : VideoView) -> Float {
  self.as_view().rotation()
}

///|
/// Sets the degrees that the view is rotated around the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotation(float)>
pub fn VideoView::set_rotation(self : VideoView, rotation : Float) -> Unit {
  self.as_view().set_rotation(rotation)
}

///|
/// The degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationY()>
pub fn VideoView::rotation_y(self : VideoView) -> Float {
  self.as_view().rotation_y()
}

///|
/// Sets the degrees that the view is rotated around the vertical axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationY(float)>
pub fn VideoView::set_rotation_y(self : VideoView, rotation_y : Float) -> Unit {
  self.as_view().set_rotation_y(rotation_y)
}

///|
/// The degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#getRotationX()>
pub fn VideoView::rotation_x(self : VideoView) -> Float {
  self.as_view().rotation_x()
}

///|
/// Sets the degrees that the view is rotated around the horizontal axis through the pivot point.
/// Docs: <https://developer.android.com/reference/android/view/View#setRotationX(float)>
pub fn VideoView::set_rotation_x(self : VideoView, rotation_x : Float) -> Unit {
  self.as_view().set_rotation_x(rotation_x)
}

///|
/// The amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleX()>
pub fn VideoView::scale_x(self : VideoView) -> Float {
  self.as_view().scale_x()
}

///|
/// Sets the amount that the view is scaled in x around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleX(float)>
pub fn VideoView::set_scale_x(self : VideoView, scale_x : Float) -> Unit {
  self.as_view().set_scale_x(scale_x)
}

///|
/// The amount that the view is scaled in y around the pivot point, as a proportion of the view's unscaled height.
/// Docs: <https://developer.android.com/reference/android/view/View#getScaleY()>
pub fn VideoView::scale_y(self : VideoView) -> Float {
  self.as_view().scale_y()
}

///|
/// Sets the amount that the view is scaled in Y around the pivot point, as a proportion of the view's unscaled width.
/// Docs: <https://developer.android.com/reference/android/view/View#setScaleY(float)>
pub fn VideoView::set_scale_y(self : VideoView, scale_y : Float) -> Unit {
  self.as_view().set_scale_y(scale_y)
}

///|
/// The x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotX()>
pub fn VideoView::pivot_x(self : VideoView) -> Float {
  self.as_view().pivot_x()
}

///|
/// Sets the x location of the point around which the view is `#setRotation(float) rotated` and `#setScaleX(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotX(float)>
pub fn VideoView::set_pivot_x(self : VideoView, pivot_x : Float) -> Unit {
  self.as_view().set_pivot_x(pivot_x)
}

///|
/// The y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#getPivotY()>
pub fn VideoView::pivot_y(self : VideoView) -> Float {
  self.as_view().pivot_y()
}

///|
/// Sets the y location of the point around which the view is `#setRotation(float) rotated` and `#setScaleY(float) scaled`.
/// Docs: <https://developer.android.com/reference/android/view/View#setPivotY(float)>
pub fn VideoView::set_pivot_y(self : VideoView, pivot_y : Float) -> Unit {
  self.as_view().set_pivot_y(pivot_y)
}

///|
/// Returns whether or not a pivot has been set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isPivotSet()>
pub fn VideoView::is_pivot_set(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_pivot_set()
}

///|
/// Clears any pivot previously set by a call to `#setPivotX(float)` or `#setPivotY(float)`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#resetPivot()>
pub fn VideoView::reset_pivot(
  self : VideoView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().reset_pivot()
}

///|
/// The opacity of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getAlpha()>
pub fn VideoView::alpha(self : VideoView) -> Float {
  self.as_view().alpha()
}

///|
/// Sets the behavior for overlapping rendering for this view (see #hasOverlappingRendering()} for more details on this behavior).
/// Docs: <https://developer.android.com/reference/android/view/View#forceHasOverlappingRendering(boolean)>
pub fn VideoView::force_has_overlapping_rendering(
  self : VideoView,
  has_overlapping_rendering : Bool,
) -> Unit {
  self.as_view().force_has_overlapping_rendering(has_overlapping_rendering)
}

///|
/// Returns the value for overlapping rendering that is used internally.
/// Docs: <https://developer.android.com/reference/android/view/View#getHasOverlappingRendering()>
pub fn VideoView::get_has_overlapping_rendering(self : VideoView) -> Bool {
  self.as_view().get_has_overlapping_rendering()
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionAlpha(float)>
pub fn VideoView::set_transition_alpha(
  self : VideoView,
  alpha : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_transition_alpha(alpha)
}

///|
/// This property is intended only for use by the Fade transition, which animates it to produce a visual translucency that does not side-effect (or get affected by) the real alpha property.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionAlpha()>
pub fn VideoView::transition_alpha(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().transition_alpha()
}

///|
/// Sets whether or not to allow force dark to apply to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForceDarkAllowed(boolean)>
pub fn VideoView::set_force_dark_allowed(
  self : VideoView,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_force_dark_allowed(allow)
}

///|
/// See `#setForceDarkAllowed(boolean)`
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isForceDarkAllowed()>
pub fn VideoView::is_force_dark_allowed(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_force_dark_allowed()
}

///|
/// Top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getTop()>
pub fn VideoView::top(self : VideoView) -> Int32 {
  self.as_view().top()
}

///|
/// Sets the top position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setTop(int)>
pub fn VideoView::set_top(self : VideoView, top : Int32) -> Unit {
  self.as_view().set_top(top)
}

///|
/// Bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottom()>
pub fn VideoView::bottom(self : VideoView) -> Int32 {
  self.as_view().bottom()
}

///|
/// True if this view has changed since the last time being drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#isDirty()>
pub fn VideoView::is_dirty(self : VideoView) -> Bool {
  self.as_view().is_dirty()
}

///|
/// Sets the bottom position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setBottom(int)>
pub fn VideoView::set_bottom(self : VideoView, bottom : Int32) -> Unit {
  self.as_view().set_bottom(bottom)
}

///|
/// Left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeft()>
pub fn VideoView::left(self : VideoView) -> Int32 {
  self.as_view().left()
}

///|
/// Sets the left position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setLeft(int)>
pub fn VideoView::set_left(self : VideoView, left : Int32) -> Unit {
  self.as_view().set_left(left)
}

///|
/// Right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#getRight()>
pub fn VideoView::right(self : VideoView) -> Int32 {
  self.as_view().right()
}

///|
/// Sets the right position of this view relative to its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#setRight(int)>
pub fn VideoView::set_right(self : VideoView, right : Int32) -> Unit {
  self.as_view().set_right(right)
}

///|
/// The visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getX()>
pub fn VideoView::x(self : VideoView) -> Float {
  self.as_view().x()
}

///|
/// Sets the visual x position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setX(float)>
pub fn VideoView::set_x(self : VideoView, x : Float) -> Unit {
  self.as_view().set_x(x)
}

///|
/// The visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getY()>
pub fn VideoView::y(self : VideoView) -> Float {
  self.as_view().y()
}

///|
/// Sets the visual y position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setY(float)>
pub fn VideoView::set_y(self : VideoView, y : Float) -> Unit {
  self.as_view().set_y(y)
}

///|
/// The visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getZ()>
pub fn VideoView::z(self : VideoView) -> Float {
  self.as_view().z()
}

///|
/// Sets the visual z position of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setZ(float)>
pub fn VideoView::set_z(self : VideoView, z : Float) -> Unit {
  self.as_view().set_z(z)
}

///|
/// The base elevation of this view relative to its parent, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#getElevation()>
pub fn VideoView::elevation(self : VideoView) -> Float {
  self.as_view().elevation()
}

///|
/// Sets the base elevation of this view, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#setElevation(float)>
pub fn VideoView::set_elevation(self : VideoView, elevation : Float) -> Unit {
  self.as_view().set_elevation(elevation)
}

///|
/// The horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationX()>
pub fn VideoView::translation_x(self : VideoView) -> Float {
  self.as_view().translation_x()
}

///|
/// Sets the horizontal location of this view relative to its `#getLeft() left` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationX(float)>
pub fn VideoView::set_translation_x(
  self : VideoView,
  translation_x : Float,
) -> Unit {
  self.as_view().set_translation_x(translation_x)
}

///|
/// The vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationY()>
pub fn VideoView::translation_y(self : VideoView) -> Float {
  self.as_view().translation_y()
}

///|
/// Sets the vertical location of this view relative to its `#getTop() top` position.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationY(float)>
pub fn VideoView::set_translation_y(
  self : VideoView,
  translation_y : Float,
) -> Unit {
  self.as_view().set_translation_y(translation_y)
}

///|
/// The depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#getTranslationZ()>
pub fn VideoView::translation_z(self : VideoView) -> Float {
  self.as_view().translation_z()
}

///|
/// Sets the depth location of this view relative to its `#getElevation() elevation`.
/// Docs: <https://developer.android.com/reference/android/view/View#setTranslationZ(float)>
pub fn VideoView::set_translation_z(
  self : VideoView,
  translation_z : Float,
) -> Unit {
  self.as_view().set_translation_z(translation_z)
}

///|
/// Changes the transformation matrix on the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAnimationMatrix(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] VideoView::set_animation_matrix(
  self : VideoView,
  matrix : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_animation_matrix(matrix)
}

///|
/// Return the current transformation matrix of the view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getAnimationMatrix()>
pub fn VideoView::animation_matrix(
  self : VideoView,
) -> @AndroidGraphics.Matrix? raise @JniRuntime.JniError {
  self.as_view().animation_matrix()
}

///|
/// Returns whether the Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipToOutline()>
pub fn VideoView::clip_to_outline(self : VideoView) -> Bool {
  self.as_view().clip_to_outline()
}

///|
/// Sets whether the View's Outline should be used to clip the contents of the View.
/// Docs: <https://developer.android.com/reference/android/view/View#setClipToOutline(boolean)>
pub fn VideoView::set_clip_to_outline(
  self : VideoView,
  clip_to_outline : Bool,
) -> Unit {
  self.as_view().set_clip_to_outline(clip_to_outline)
}

///|
/// Sets the `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineProvider(android.view.ViewOutlineProvider)>
pub fn[T : @AndroidView.IsViewOutlineProvider] VideoView::set_outline_provider(
  self : VideoView,
  provider : T,
) -> Unit {
  self.as_view().set_outline_provider(provider)
}

///|
/// Returns the current `ViewOutlineProvider` of the view, which generates the Outline that defines the shape of the shadow it casts, and enables outline clipping.
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineProvider()>
pub fn VideoView::outline_provider(
  self : VideoView,
) -> @AndroidView.ViewOutlineProvider? {
  self.as_view().outline_provider()
}

///|
/// Called to rebuild this View's Outline from its `ViewOutlineProvider outline provider`
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateOutline()>
pub fn VideoView::invalidate_outline(self : VideoView) -> Unit {
  self.as_view().invalidate_outline()
}

///|
/// Sets the color of the spot shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineSpotShadowColor(int)>
pub fn VideoView::set_outline_spot_shadow_color(
  self : VideoView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_spot_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineSpotShadowColor()>
pub fn VideoView::outline_spot_shadow_color(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_spot_shadow_color()
}

///|
/// Sets the color of the ambient shadow that is drawn when the view has a positive Z or elevation value.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setOutlineAmbientShadowColor(int)>
pub fn VideoView::set_outline_ambient_shadow_color(
  self : VideoView,
  color : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_outline_ambient_shadow_color(color)
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getOutlineAmbientShadowColor()>
pub fn VideoView::outline_ambient_shadow_color(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().outline_ambient_shadow_color()
}

///|
/// Hit rectangle in parent's coordinates
/// Docs: <https://developer.android.com/reference/android/view/View#getHitRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_hit_rect(
  self : VideoView,
  out_rect : T,
) -> Unit {
  self.as_view().get_hit_rect(out_rect)
}

///|
/// When a view has focus and the user navigates away from it, the next view is searched for starting from the rectangle filled in by this method.
/// Docs: <https://developer.android.com/reference/android/view/View#getFocusedRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_focused_rect(
  self : VideoView,
  r : T,
) -> Unit {
  self.as_view().get_focused_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsRect, T1 : @AndroidGraphics.IsPoint] VideoView::get_global_visible_rect_point(
  self : VideoView,
  r : T0,
  global_offset : T1,
) -> Bool {
  self.as_view().get_global_visible_rect_point(r, global_offset)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view in the coordinate space of the view's root view.
/// Docs: <https://developer.android.com/reference/android/view/View#getGlobalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_global_visible_rect(
  self : VideoView,
  r : T,
) -> Bool {
  self.as_view().get_global_visible_rect(r)
}

///|
/// Sets `r` to the coordinates of the non-clipped area of this view relative to the top left corner of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocalVisibleRect(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_local_visible_rect(
  self : VideoView,
  r : T,
) -> Bool {
  self.as_view().get_local_visible_rect(r)
}

///|
/// Offset this view's vertical location by the specified number of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetTopAndBottom(int)>
pub fn VideoView::offset_top_and_bottom(
  self : VideoView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_top_and_bottom(offset)
}

///|
/// Offset this view's horizontal location by the specified amount of pixels.
/// Docs: <https://developer.android.com/reference/android/view/View#offsetLeftAndRight(int)>
pub fn VideoView::offset_left_and_right(
  self : VideoView,
  offset : Int32,
) -> Unit {
  self.as_view().offset_left_and_right(offset)
}

///|
/// Get the LayoutParams associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayoutParams()>
pub fn VideoView::layout_params(
  self : VideoView,
) -> @AndroidView.ViewGroup_LayoutParams? {
  self.as_view().layout_params()
}

///|
/// Set the layout parameters associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] VideoView::set_layout_params(
  self : VideoView,
  params : T,
) -> Unit {
  self.as_view().set_layout_params(params)
}

///|
/// Set the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollTo(int,%20int)>
pub fn VideoView::scroll_to(self : VideoView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_to(x, y)
}

///|
/// Move the scrolled position of your view.
/// Docs: <https://developer.android.com/reference/android/view/View#scrollBy(int,%20int)>
pub fn VideoView::scroll_by(self : VideoView, x : Int32, y : Int32) -> Unit {
  self.as_view().scroll_by(x, y)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars()>
pub fn VideoView::awaken_scroll_bars(self : VideoView) -> Bool {
  self.as_view().awaken_scroll_bars()
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int)>
pub fn VideoView::awaken_scroll_bars_int(
  self : VideoView,
  start_delay : Int32,
) -> Bool {
  self.as_view().awaken_scroll_bars_int(start_delay)
}

///|
/// Trigger the scrollbars to draw.
/// Docs: <https://developer.android.com/reference/android/view/View#awakenScrollBars(int,%20boolean)>
pub fn VideoView::awaken_scroll_bars_int_bool(
  self : VideoView,
  start_delay : Int32,
  invalidate : Bool,
) -> Bool {
  self.as_view().awaken_scroll_bars_int_bool(start_delay, invalidate)
}

///|
/// Mark the area defined by dirty as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::invalidate_rect(
  self : VideoView,
  dirty : T,
) -> Unit {
  self.as_view().invalidate_rect(dirty)
}

///|
/// Mark the area defined by the rect (l,t,r,b) as needing to be drawn.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate(int,%20int,%20int,%20int)>
pub fn VideoView::invalidate_int_int_int_int(
  self : VideoView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().invalidate_int_int_int_int(l, t, r, b)
}

///|
/// Invalidate the whole view.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidate()>
pub fn VideoView::invalidate(self : VideoView) -> Unit {
  self.as_view().invalidate()
}

///|
/// Indicates whether this View is opaque.
/// Docs: <https://developer.android.com/reference/android/view/View#isOpaque()>
pub fn VideoView::is_opaque(self : VideoView) -> Bool {
  self.as_view().is_opaque()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getHandler()>
pub fn VideoView::handler(self : VideoView) -> @AndroidOs.Handler? {
  self.as_view().handler()
}

///|
/// Causes the Runnable to be added to the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#post(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VideoView::post(
  self : VideoView,
  action : T,
) -> Bool {
  self.as_view().post(action)
}

///|
/// Causes the Runnable to be added to the message queue, to be run after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] VideoView::post_delayed(
  self : VideoView,
  action : T,
  delay_millis : Int64,
) -> Bool {
  self.as_view().post_delayed(action, delay_millis)
}

///|
/// Causes the Runnable to execute on the next animation time step.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimation(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VideoView::post_on_animation(
  self : VideoView,
  action : T,
) -> Unit {
  self.as_view().post_on_animation(action)
}

///|
/// Causes the Runnable to execute on the next animation time step, after the specified amount of time elapses.
/// Docs: <https://developer.android.com/reference/android/view/View#postOnAnimationDelayed(java.lang.Runnable,%20long)>
pub fn[T : @JavaLang.IsRunnable] VideoView::post_on_animation_delayed(
  self : VideoView,
  action : T,
  delay_millis : Int64,
) -> Unit {
  self.as_view().post_on_animation_delayed(action, delay_millis)
}

///|
/// Removes the specified Runnable from the message queue.
/// Docs: <https://developer.android.com/reference/android/view/View#removeCallbacks(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] VideoView::remove_callbacks(
  self : VideoView,
  action : T,
) -> Bool {
  self.as_view().remove_callbacks(action)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate()>
pub fn VideoView::post_invalidate(self : VideoView) -> Unit {
  self.as_view().post_invalidate()
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidate(int,%20int,%20int,%20int)>
pub fn VideoView::post_invalidate_int_int_int_int(
  self : VideoView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().post_invalidate_int_int_int_int(left, top, right, bottom)
}

///|
/// Cause an invalidate to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long)>
pub fn VideoView::post_invalidate_delayed(
  self : VideoView,
  delay_milliseconds : Int64,
) -> Unit {
  self.as_view().post_invalidate_delayed(delay_milliseconds)
}

///|
/// Cause an invalidate of the specified area to happen on a subsequent cycle through the event loop.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateDelayed(long,%20int,%20int,%20int,%20int)>
pub fn VideoView::post_invalidate_delayed_int_int_int_int(
  self : VideoView,
  delay_milliseconds : Int64,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_delayed_int_int_int_int(
    delay_milliseconds, left, top, right, bottom,
  )
}

///|
/// Cause an invalidate to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation()>
pub fn VideoView::post_invalidate_on_animation(self : VideoView) -> Unit {
  self.as_view().post_invalidate_on_animation()
}

///|
/// Cause an invalidate of the specified area to happen on the next animation time step, typically the next display frame.
/// Docs: <https://developer.android.com/reference/android/view/View#postInvalidateOnAnimation(int,%20int,%20int,%20int)>
pub fn VideoView::post_invalidate_on_animation_int_int_int_int(
  self : VideoView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view()
  .post_invalidate_on_animation_int_int_int_int(left, top, right, bottom)
}

///|
/// Called by a parent to request that a child update its values for mScrollX and mScrollY if necessary.
/// Docs: <https://developer.android.com/reference/android/view/View#computeScroll()>
pub fn VideoView::compute_scroll(self : VideoView) -> Unit {
  self.as_view().compute_scroll()
}

///|
/// Indicate whether the horizontal edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalFadingEdgeEnabled()>
pub fn VideoView::is_horizontal_fading_edge_enabled(self : VideoView) -> Bool {
  self.as_view().is_horizontal_fading_edge_enabled()
}

///|
/// Define whether the horizontal edges should be faded when this view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalFadingEdgeEnabled(boolean)>
pub fn VideoView::set_horizontal_fading_edge_enabled(
  self : VideoView,
  horizontal_fading_edge_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_fading_edge_enabled(horizontal_fading_edge_enabled)
}

///|
/// Indicate whether the vertical edges are faded when the view is scrolled horizontally.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalFadingEdgeEnabled()>
pub fn VideoView::is_vertical_fading_edge_enabled(self : VideoView) -> Bool {
  self.as_view().is_vertical_fading_edge_enabled()
}

///|
/// Define whether the vertical edges should be faded when this view is scrolled vertically.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalFadingEdgeEnabled(boolean)>
pub fn VideoView::set_vertical_fading_edge_enabled(
  self : VideoView,
  vertical_fading_edge_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_fading_edge_enabled(vertical_fading_edge_enabled)
}

///|
/// Returns the strength, or intensity, of the top faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopFadingEdgeStrength()>
pub fn VideoView::top_fading_edge_strength(self : VideoView) -> Float {
  self.as_view().top_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the bottom faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomFadingEdgeStrength()>
pub fn VideoView::bottom_fading_edge_strength(self : VideoView) -> Float {
  self.as_view().bottom_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the left faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftFadingEdgeStrength()>
pub fn VideoView::left_fading_edge_strength(self : VideoView) -> Float {
  self.as_view().left_fading_edge_strength()
}

///|
/// Returns the strength, or intensity, of the right faded edge.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightFadingEdgeStrength()>
pub fn VideoView::right_fading_edge_strength(self : VideoView) -> Float {
  self.as_view().right_fading_edge_strength()
}

///|
/// Indicate whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHorizontalScrollBarEnabled()>
pub fn VideoView::is_horizontal_scroll_bar_enabled(self : VideoView) -> Bool {
  self.as_view().is_horizontal_scroll_bar_enabled()
}

///|
/// Define whether the horizontal scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setHorizontalScrollBarEnabled(boolean)>
pub fn VideoView::set_horizontal_scroll_bar_enabled(
  self : VideoView,
  horizontal_scroll_bar_enabled : Bool,
) -> Unit {
  self
  .as_view()
  .set_horizontal_scroll_bar_enabled(horizontal_scroll_bar_enabled)
}

///|
/// Indicate whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isVerticalScrollBarEnabled()>
pub fn VideoView::is_vertical_scroll_bar_enabled(self : VideoView) -> Bool {
  self.as_view().is_vertical_scroll_bar_enabled()
}

///|
/// Define whether the vertical scrollbar should be drawn or not.
/// Docs: <https://developer.android.com/reference/android/view/View#setVerticalScrollBarEnabled(boolean)>
pub fn VideoView::set_vertical_scroll_bar_enabled(
  self : VideoView,
  vertical_scroll_bar_enabled : Bool,
) -> Unit {
  self.as_view().set_vertical_scroll_bar_enabled(vertical_scroll_bar_enabled)
}

///|
/// Define whether scrollbars will fade when the view is not scrolling.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollbarFadingEnabled(boolean)>
pub fn VideoView::set_scrollbar_fading_enabled(
  self : VideoView,
  fade_scrollbars : Bool,
) -> Unit {
  self.as_view().set_scrollbar_fading_enabled(fade_scrollbars)
}

///|
/// Returns true if scrollbars will fade when this view is not scrolling
/// Docs: <https://developer.android.com/reference/android/view/View#isScrollbarFadingEnabled()>
pub fn VideoView::is_scrollbar_fading_enabled(self : VideoView) -> Bool {
  self.as_view().is_scrollbar_fading_enabled()
}

///|
/// Returns the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarDefaultDelayBeforeFade()>
pub fn VideoView::scroll_bar_default_delay_before_fade(
  self : VideoView,
) -> Int32 {
  self.as_view().scroll_bar_default_delay_before_fade()
}

///|
/// Define the delay before scrollbars fade.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarDefaultDelayBeforeFade(int)>
pub fn VideoView::set_scroll_bar_default_delay_before_fade(
  self : VideoView,
  scroll_bar_default_delay_before_fade : Int32,
) -> Unit {
  self
  .as_view()
  .set_scroll_bar_default_delay_before_fade(
    scroll_bar_default_delay_before_fade,
  )
}

///|
/// Returns the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarFadeDuration()>
pub fn VideoView::scroll_bar_fade_duration(self : VideoView) -> Int32 {
  self.as_view().scroll_bar_fade_duration()
}

///|
/// Define the scrollbar fade duration.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarFadeDuration(int)>
pub fn VideoView::set_scroll_bar_fade_duration(
  self : VideoView,
  scroll_bar_fade_duration : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_fade_duration(scroll_bar_fade_duration)
}

///|
/// Returns the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarSize()>
pub fn VideoView::scroll_bar_size(self : VideoView) -> Int32 {
  self.as_view().scroll_bar_size()
}

///|
/// Define the scrollbar size.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarSize(int)>
pub fn VideoView::set_scroll_bar_size(
  self : VideoView,
  scroll_bar_size : Int32,
) -> Unit {
  self.as_view().set_scroll_bar_size(scroll_bar_size)
}

///|
/// Specify the style of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollBarStyle(int)>
pub fn VideoView::set_scroll_bar_style(self : VideoView, style : Int32) -> Unit {
  self.as_view().set_scroll_bar_style(style)
}

///|
/// Returns the current scrollbar style.
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollBarStyle()>
pub fn VideoView::scroll_bar_style(self : VideoView) -> Int32 {
  self.as_view().scroll_bar_style()
}

///|
/// Compute the horizontal range that the horizontal scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollRange()>
pub fn VideoView::compute_horizontal_scroll_range(self : VideoView) -> Int32 {
  self.as_view().compute_horizontal_scroll_range()
}

///|
/// Compute the horizontal offset of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollOffset()>
pub fn VideoView::compute_horizontal_scroll_offset(self : VideoView) -> Int32 {
  self.as_view().compute_horizontal_scroll_offset()
}

///|
/// Compute the horizontal extent of the horizontal scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeHorizontalScrollExtent()>
pub fn VideoView::compute_horizontal_scroll_extent(self : VideoView) -> Int32 {
  self.as_view().compute_horizontal_scroll_extent()
}

///|
/// Compute the vertical range that the vertical scrollbar represents.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollRange()>
pub fn VideoView::compute_vertical_scroll_range(self : VideoView) -> Int32 {
  self.as_view().compute_vertical_scroll_range()
}

///|
/// Compute the vertical offset of the vertical scrollbar's thumb within the horizontal range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollOffset()>
pub fn VideoView::compute_vertical_scroll_offset(self : VideoView) -> Int32 {
  self.as_view().compute_vertical_scroll_offset()
}

///|
/// Compute the vertical extent of the vertical scrollbar's thumb within the vertical range.
/// Docs: <https://developer.android.com/reference/android/view/View#computeVerticalScrollExtent()>
pub fn VideoView::compute_vertical_scroll_extent(self : VideoView) -> Int32 {
  self.as_view().compute_vertical_scroll_extent()
}

///|
/// Check if this view can be scrolled horizontally in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollHorizontally(int)>
pub fn VideoView::can_scroll_horizontally(
  self : VideoView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_horizontally(direction)
}

///|
/// Check if this view can be scrolled vertically in a certain direction.
/// Docs: <https://developer.android.com/reference/android/view/View#canScrollVertically(int)>
pub fn VideoView::can_scroll_vertically(
  self : VideoView,
  direction : Int32,
) -> Bool {
  self.as_view().can_scroll_vertically(direction)
}

///|
/// Request the drawing of the horizontal and the vertical scrollbar.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawScrollBars(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VideoView::on_draw_scroll_bars(
  self : VideoView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_scroll_bars(canvas)
}

///|
/// Implement this to do your drawing.
/// Docs: <https://developer.android.com/reference/android/view/View#onDraw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VideoView::on_draw(
  self : VideoView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw(canvas)
}

///|
/// This method is called whenever the state of the screen this view is attached to changes.
/// Docs: <https://developer.android.com/reference/android/view/View#onScreenStateChanged(int)>
pub fn VideoView::on_screen_state_changed(
  self : VideoView,
  screen_state : Int32,
) -> Unit {
  self.as_view().on_screen_state_changed(screen_state)
}

///|
/// Called when any RTL property (layout direction or text direction or text alignment) has been changed.
/// Docs: <https://developer.android.com/reference/android/view/View#onRtlPropertiesChanged(int)>
pub fn VideoView::on_rtl_properties_changed(
  self : VideoView,
  layout_direction : Int32,
) -> Unit {
  self.as_view().on_rtl_properties_changed(layout_direction)
}

///|
/// Check if layout direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveLayoutDirection()>
pub fn VideoView::can_resolve_layout_direction(self : VideoView) -> Bool {
  self.as_view().can_resolve_layout_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutDirectionResolved()>
pub fn VideoView::is_layout_direction_resolved(self : VideoView) -> Bool {
  self.as_view().is_layout_direction_resolved()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowAttachCount()>
pub fn VideoView::window_attach_count(self : VideoView) -> Int32 {
  self.as_view().window_attach_count()
}

///|
/// Retrieve a unique token identifying the window this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowToken()>
pub fn VideoView::window_token(self : VideoView) -> @AndroidOs.IBinder? {
  self.as_view().window_token()
}

///|
/// Retrieve the `WindowId` for the window this view is currently attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowId()>
pub fn VideoView::window_id(self : VideoView) -> @AndroidView.WindowId? {
  self.as_view().window_id()
}

///|
/// Retrieve a unique token identifying the top-level "real" window of the window that this view is attached to.
/// Docs: <https://developer.android.com/reference/android/view/View#getApplicationWindowToken()>
pub fn VideoView::application_window_token(
  self : VideoView,
) -> @AndroidOs.IBinder? {
  self.as_view().application_window_token()
}

///|
/// Gets the logical display to which the view's window has been attached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDisplay()>
pub fn VideoView::display(self : VideoView) -> @AndroidView.Display? {
  self.as_view().display()
}

///|
/// Cancel any deferred high-level input events that were previously posted to the event queue.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelPendingInputEvents()>
pub fn VideoView::cancel_pending_input_events(self : VideoView) -> Unit {
  self.as_view().cancel_pending_input_events()
}

///|
/// Called as the result of a call to `#cancelPendingInputEvents()` on this view or a parent view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCancelPendingInputEvents()>
pub fn VideoView::on_cancel_pending_input_events(self : VideoView) -> Unit {
  self.as_view().on_cancel_pending_input_events()
}

///|
/// Store this view hierarchy's frozen state into the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#saveHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] VideoView::save_hierarchy_state(
  self : VideoView,
  container : T,
) -> Unit {
  self.as_view().save_hierarchy_state(container)
}

///|
/// Called by `#saveHierarchyState(android.util.SparseArray)` to store the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSaveInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] VideoView::dispatch_save_instance_state(
  self : VideoView,
  container : T,
) -> Unit {
  self.as_view().dispatch_save_instance_state(container)
}

///|
/// Hook allowing a view to generate a representation of its internal state that can later be used to create a new instance with that same state.
/// Docs: <https://developer.android.com/reference/android/view/View#onSaveInstanceState()>
pub fn VideoView::on_save_instance_state(
  self : VideoView,
) -> @AndroidOs.Parcelable? {
  self.as_view().on_save_instance_state()
}

///|
/// Restore this view hierarchy's frozen state from the given container.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#restoreHierarchyState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] VideoView::restore_hierarchy_state(
  self : VideoView,
  container : T,
) -> Unit {
  self.as_view().restore_hierarchy_state(container)
}

///|
/// Called by `#restoreHierarchyState(android.util.SparseArray)` to retrieve the state for this view and its children.
/// signature: (Landroid/util/SparseArray<Landroid/os/Parcelable;>;)V
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchRestoreInstanceState(android.util.SparseArray)>
pub fn[T : @AndroidUtil.IsSparseArray] VideoView::dispatch_restore_instance_state(
  self : VideoView,
  container : T,
) -> Unit {
  self.as_view().dispatch_restore_instance_state(container)
}

///|
/// Hook allowing a view to re-apply a representation of its internal state that had previously been generated by `#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/android/view/View#onRestoreInstanceState(android.os.Parcelable)>
pub fn[T : @AndroidOs.IsParcelable] VideoView::on_restore_instance_state(
  self : VideoView,
  state : T,
) -> Unit {
  self.as_view().on_restore_instance_state(state)
}

///|
/// Return the time at which the drawing of the view hierarchy started.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingTime()>
pub fn VideoView::drawing_time(self : VideoView) -> Int64 {
  self.as_view().drawing_time()
}

///|
/// Enables or disables the duplication of the parent's state into this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setDuplicateParentStateEnabled(boolean)>
pub fn VideoView::set_duplicate_parent_state_enabled(
  self : VideoView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_duplicate_parent_state_enabled(enabled)
}

///|
/// Indicates whether this duplicates its drawable state from its parent.
/// Docs: <https://developer.android.com/reference/android/view/View#isDuplicateParentStateEnabled()>
pub fn VideoView::is_duplicate_parent_state_enabled(self : VideoView) -> Bool {
  self.as_view().is_duplicate_parent_state_enabled()
}

///|
/// Specifies the type of layer backing this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerType(int,%20android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] VideoView::set_layer_type(
  self : VideoView,
  layer_type : Int32,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_type(layer_type, paint)
}

///|
/// Configure the `android.graphics.RenderEffect` to apply to this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRenderEffect(android.graphics.RenderEffect)>
pub fn[T : @AndroidGraphics.IsRenderEffect] VideoView::set_render_effect(
  self : VideoView,
  render_effect : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_render_effect(render_effect)
}

///|
/// Updates the `Paint` object used with the current layer (used only if the current layer type is not set to `#LAYER_TYPE_NONE`).
/// Docs: <https://developer.android.com/reference/android/view/View#setLayerPaint(android.graphics.Paint)>
pub fn[T : @AndroidGraphics.IsPaint] VideoView::set_layer_paint(
  self : VideoView,
  paint : T?,
) -> Unit {
  self.as_view().set_layer_paint(paint)
}

///|
/// Indicates what type of layer is currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getLayerType()>
pub fn VideoView::layer_type(self : VideoView) -> Int32 {
  self.as_view().layer_type()
}

///|
/// Forces this view's layer to be created and this view to be rendered into its layer.
/// Docs: <https://developer.android.com/reference/android/view/View#buildLayer()>
pub fn VideoView::build_layer(self : VideoView) -> Unit {
  self.as_view().build_layer()
}

///|
/// Enables or disables the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheEnabled(boolean)>
pub fn VideoView::set_drawing_cache_enabled(
  self : VideoView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_drawing_cache_enabled(enabled)
}

///|
/// Indicates whether the drawing cache is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isDrawingCacheEnabled()>
pub fn VideoView::is_drawing_cache_enabled(self : VideoView) -> Bool {
  self.as_view().is_drawing_cache_enabled()
}

///|
/// Calling this method is equivalent to calling getDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache()>
pub fn VideoView::drawing_cache(self : VideoView) -> @AndroidGraphics.Bitmap? {
  self.as_view().drawing_cache()
}

///|
/// Returns the bitmap in which this view drawing is cached.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCache(boolean)>
pub fn VideoView::get_drawing_cache(
  self : VideoView,
  auto_scale : Bool,
) -> @AndroidGraphics.Bitmap? {
  self.as_view().get_drawing_cache(auto_scale)
}

///|
/// Frees the resources used by the drawing cache.
/// Docs: <https://developer.android.com/reference/android/view/View#destroyDrawingCache()>
pub fn VideoView::destroy_drawing_cache(self : VideoView) -> Unit {
  self.as_view().destroy_drawing_cache()
}

///|
/// Setting a solid background color for the drawing cache's bitmaps will improve performance and memory usage.
/// Docs: <https://developer.android.com/reference/android/view/View#setDrawingCacheBackgroundColor(int)>
pub fn VideoView::set_drawing_cache_background_color(
  self : VideoView,
  color : Int32,
) -> Unit {
  self.as_view().set_drawing_cache_background_color(color)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawingCacheBackgroundColor()>
pub fn VideoView::drawing_cache_background_color(self : VideoView) -> Int32 {
  self.as_view().drawing_cache_background_color()
}

///|
/// Calling this method is equivalent to calling buildDrawingCache(false).
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache()>
pub fn VideoView::build_drawing_cache(self : VideoView) -> Unit {
  self.as_view().build_drawing_cache()
}

///|
/// Forces the drawing cache to be built if the drawing cache is invalid.
/// Docs: <https://developer.android.com/reference/android/view/View#buildDrawingCache(boolean)>
pub fn VideoView::build_drawing_cache_bool(
  self : VideoView,
  auto_scale : Bool,
) -> Unit {
  self.as_view().build_drawing_cache_bool(auto_scale)
}

///|
/// Indicates whether this View is currently in edit mode.
/// Docs: <https://developer.android.com/reference/android/view/View#isInEditMode()>
pub fn VideoView::is_in_edit_mode(self : VideoView) -> Bool {
  self.as_view().is_in_edit_mode()
}

///|
/// If the View draws content inside its padding and enables fading edges, it needs to support padding offsets.
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingOffsetRequired()>
pub fn VideoView::is_padding_offset_required(self : VideoView) -> Bool {
  self.as_view().is_padding_offset_required()
}

///|
/// Amount by which to extend the left fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getLeftPaddingOffset()>
pub fn VideoView::left_padding_offset(self : VideoView) -> Int32 {
  self.as_view().left_padding_offset()
}

///|
/// Amount by which to extend the right fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getRightPaddingOffset()>
pub fn VideoView::right_padding_offset(self : VideoView) -> Int32 {
  self.as_view().right_padding_offset()
}

///|
/// Amount by which to extend the top fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getTopPaddingOffset()>
pub fn VideoView::top_padding_offset(self : VideoView) -> Int32 {
  self.as_view().top_padding_offset()
}

///|
/// Amount by which to extend the bottom fading region.
/// Docs: <https://developer.android.com/reference/android/view/View#getBottomPaddingOffset()>
pub fn VideoView::bottom_padding_offset(self : VideoView) -> Int32 {
  self.as_view().bottom_padding_offset()
}

///|
/// Indicates whether this view is attached to a hardware accelerated window or not.
/// Docs: <https://developer.android.com/reference/android/view/View#isHardwareAccelerated()>
pub fn VideoView::is_hardware_accelerated(self : VideoView) -> Bool {
  self.as_view().is_hardware_accelerated()
}

///|
/// Returns a copy of the current `#setClipBounds(Rect) clipBounds`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds()>
pub fn VideoView::clip_bounds(self : VideoView) -> @AndroidGraphics.Rect? {
  self.as_view().clip_bounds()
}

///|
/// Populates an output rectangle with the clip bounds of the view, returning `true` if successful or `false` if the view's clip bounds are `null`.
/// Docs: <https://developer.android.com/reference/android/view/View#getClipBounds(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] VideoView::get_clip_bounds(
  self : VideoView,
  out_rect : T,
) -> Bool {
  self.as_view().get_clip_bounds(out_rect)
}

///|
/// Returns the overlay for this view, creating it if it does not yet exist.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverlay()>
pub fn VideoView::overlay(self : VideoView) -> @AndroidView.ViewOverlay? {
  self.as_view().overlay()
}

///|
/// Override this if your view is known to always be drawn on top of a solid color background, and needs to draw fading edges.
/// Docs: <https://developer.android.com/reference/android/view/View#getSolidColor()>
pub fn VideoView::solid_color(self : VideoView) -> Int32 {
  self.as_view().solid_color()
}

///|
/// Indicates whether or not this view's layout will be requested during the next hierarchy layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isLayoutRequested()>
pub fn VideoView::is_layout_requested(self : VideoView) -> Bool {
  self.as_view().is_layout_requested()
}

///|
/// Assign a size and position to a view and all of its descendants
/// Docs: <https://developer.android.com/reference/android/view/View#layout(int,%20int,%20int,%20int)>
pub fn VideoView::layout(
  self : VideoView,
  l : Int32,
  t : Int32,
  r : Int32,
  b : Int32,
) -> Unit {
  self.as_view().layout(l, t, r, b)
}

///|
/// Assign a size and position to this view.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setLeftTopRightBottom(int,%20int,%20int,%20int)>
pub fn VideoView::set_left_top_right_bottom(
  self : VideoView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_left_top_right_bottom(left, top, right, bottom)
}

///|
/// Finalize inflating a view from XML.
/// Docs: <https://developer.android.com/reference/android/view/View#onFinishInflate()>
pub fn VideoView::on_finish_inflate(self : VideoView) -> Unit {
  self.as_view().on_finish_inflate()
}

///|
/// Returns the resources associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getResources()>
pub fn VideoView::resources(self : VideoView) -> @AndroidContentRes.Resources {
  self.as_view().resources()
}

///|
/// Invalidates the specified Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#invalidateDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::invalidate_drawable(
  self : VideoView,
  drawable : T,
) -> Unit {
  self.as_view().invalidate_drawable(drawable)
}

///|
/// Schedules an action on a drawable to occur at a specified time.
/// Docs: <https://developer.android.com/reference/android/view/View#scheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable,%20long)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] VideoView::schedule_drawable(
  self : VideoView,
  who : T0,
  what : T1,
  when : Int64,
) -> Unit {
  self.as_view().schedule_drawable(who, what, when)
}

///|
/// Cancels a scheduled action on a drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable,%20java.lang.Runnable)>
pub fn[T0 : @AndroidGraphicsDrawable.IsDrawable, T1 : @JavaLang.IsRunnable] VideoView::unschedule_drawable_runnable(
  self : VideoView,
  who : T0,
  what : T1,
) -> Unit {
  self.as_view().unschedule_drawable_runnable(who, what)
}

///|
/// Unschedule any events associated with the given Drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#unscheduleDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::unschedule_drawable(
  self : VideoView,
  who : T,
) -> Unit {
  self.as_view().unschedule_drawable(who)
}

///|
/// If your view subclass is displaying its own Drawable objects, it should override this function and return true for any Drawable it is displaying.
/// Docs: <https://developer.android.com/reference/android/view/View#verifyDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::verify_drawable(
  self : VideoView,
  who : T,
) -> Bool {
  self.as_view().verify_drawable(who)
}

///|
/// This function is called whenever the state of the view changes in such a way that it impacts the state of drawables being shown.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableStateChanged()>
pub fn VideoView::drawable_state_changed(self : VideoView) -> Unit {
  self.as_view().drawable_state_changed()
}

///|
/// This function is called whenever the view hotspot changes and needs to be propagated to drawables or child views managed by the view.
/// Docs: <https://developer.android.com/reference/android/view/View#drawableHotspotChanged(float,%20float)>
pub fn VideoView::drawable_hotspot_changed(
  self : VideoView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().drawable_hotspot_changed(x, y)
}

///|
/// Dispatches drawableHotspotChanged to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDrawableHotspotChanged(float,%20float)>
pub fn VideoView::dispatch_drawable_hotspot_changed(
  self : VideoView,
  x : Float,
  y : Float,
) -> Unit {
  self.as_view().dispatch_drawable_hotspot_changed(x, y)
}

///|
/// Call this to force a view to update its drawable state.
/// Docs: <https://developer.android.com/reference/android/view/View#refreshDrawableState()>
pub fn VideoView::refresh_drawable_state(self : VideoView) -> Unit {
  self.as_view().refresh_drawable_state()
}

///|
/// Return an array of resource IDs of the drawable states representing the current state of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getDrawableState()>
pub fn VideoView::drawable_state(self : VideoView) -> @JniRuntime.JIntArray? {
  self.as_view().drawable_state()
}

///|
/// Generate the new `android.graphics.drawable.Drawable` state for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateDrawableState(int)>
pub fn VideoView::on_create_drawable_state(
  self : VideoView,
  extra_space : Int32,
) -> @JniRuntime.JIntArray? {
  self.as_view().on_create_drawable_state(extra_space)
}

///|
/// Call `Drawable#jumpToCurrentState() Drawable.jumpToCurrentState()` on all Drawable objects associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#jumpDrawablesToCurrentState()>
pub fn VideoView::jump_drawables_to_current_state(self : VideoView) -> Unit {
  self.as_view().jump_drawables_to_current_state()
}

///|
/// Sets the background color for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundColor(int)>
pub fn VideoView::set_background_color(self : VideoView, color : Int32) -> Unit {
  self.as_view().set_background_color(color)
}

///|
/// Set the background to a given resource.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundResource(int)>
pub fn VideoView::set_background_resource(
  self : VideoView,
  resid : Int32,
) -> Unit {
  self.as_view().set_background_resource(resid)
}

///|
/// Set the background to a given Drawable, or remove the background.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_background(
  self : VideoView,
  background : T,
) -> Unit {
  self.as_view().set_background(background)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundDrawable(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_background_drawable(
  self : VideoView,
  background : T,
) -> Unit {
  self.as_view().set_background_drawable(background)
}

///|
/// Gets the background drawable
/// Docs: <https://developer.android.com/reference/android/view/View#getBackground()>
pub fn VideoView::background(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().background()
}

///|
/// Applies a tint to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] VideoView::set_background_tint_list(
  self : VideoView,
  tint : T?,
) -> Unit {
  self.as_view().set_background_tint_list(tint)
}

///|
/// Return the tint applied to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintList()>
pub fn VideoView::background_tint_list(
  self : VideoView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().background_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] VideoView::set_background_tint_mode(
  self : VideoView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_background_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setBackgroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setBackgroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] VideoView::set_background_tint_blend_mode(
  self : VideoView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_background_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintMode()>
pub fn VideoView::background_tint_mode(
  self : VideoView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().background_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the background drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getBackgroundTintBlendMode()>
pub fn VideoView::background_tint_blend_mode(
  self : VideoView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().background_tint_blend_mode()
}

///|
/// Returns the drawable used as the foreground of this View.
/// Docs: <https://developer.android.com/reference/android/view/View#getForeground()>
pub fn VideoView::foreground(
  self : VideoView,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_view().foreground()
}

///|
/// Supply a Drawable that is to be rendered on top of all of the content in the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setForeground(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] VideoView::set_foreground(
  self : VideoView,
  foreground : T,
) -> Unit {
  self.as_view().set_foreground(foreground)
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundGravity()>
pub fn VideoView::foreground_gravity(self : VideoView) -> Int32 {
  self.as_view().foreground_gravity()
}

///|
/// Describes how the foreground is positioned.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundGravity(int)>
pub fn VideoView::set_foreground_gravity(
  self : VideoView,
  gravity : Int32,
) -> Unit {
  self.as_view().set_foreground_gravity(gravity)
}

///|
/// Applies a tint to the foreground drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] VideoView::set_foreground_tint_list(
  self : VideoView,
  tint : T?,
) -> Unit {
  self.as_view().set_foreground_tint_list(tint)
}

///|
/// Return the tint applied to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintList()>
pub fn VideoView::foreground_tint_list(
  self : VideoView,
) -> @AndroidContentRes.ColorStateList? {
  self.as_view().foreground_tint_list()
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] VideoView::set_foreground_tint_mode(
  self : VideoView,
  tint_mode : T?,
) -> Unit {
  self.as_view().set_foreground_tint_mode(tint_mode)
}

///|
/// Specifies the blending mode used to apply the tint specified by `#setForegroundTintList(ColorStateList)`} to the background drawable.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setForegroundTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] VideoView::set_foreground_tint_blend_mode(
  self : VideoView,
  blend_mode : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_foreground_tint_blend_mode(blend_mode)
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintMode()>
pub fn VideoView::foreground_tint_mode(
  self : VideoView,
) -> @AndroidGraphics.PorterDuff_Mode? {
  self.as_view().foreground_tint_mode()
}

///|
/// Return the blending mode used to apply the tint to the foreground drawable, if specified.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getForegroundTintBlendMode()>
pub fn VideoView::foreground_tint_blend_mode(
  self : VideoView,
) -> @AndroidGraphics.BlendMode? raise @JniRuntime.JniError {
  self.as_view().foreground_tint_blend_mode()
}

///|
/// Draw any foreground content for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onDrawForeground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] VideoView::on_draw_foreground(
  self : VideoView,
  canvas : T,
) -> Unit {
  self.as_view().on_draw_foreground(canvas)
}

///|
/// Sets the padding. The view may add on the space required to display the scrollbars, depending on the style and visibility of the scrollbars.
/// Docs: <https://developer.android.com/reference/android/view/View#setPadding(int,%20int,%20int,%20int)>
pub fn VideoView::set_padding(
  self : VideoView,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding(left, top, right, bottom)
}

///|
/// Sets the relative padding.
/// Docs: <https://developer.android.com/reference/android/view/View#setPaddingRelative(int,%20int,%20int,%20int)>
pub fn VideoView::set_padding_relative(
  self : VideoView,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  self.as_view().set_padding_relative(start, top, end, bottom)
}

///|
/// A `View` can be inflated from an XML layout.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getSourceLayoutResId()>
pub fn VideoView::source_layout_res_id(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().source_layout_res_id()
}

///|
/// Returns the top padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingTop()>
pub fn VideoView::padding_top(self : VideoView) -> Int32 {
  self.as_view().padding_top()
}

///|
/// Returns the bottom padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingBottom()>
pub fn VideoView::padding_bottom(self : VideoView) -> Int32 {
  self.as_view().padding_bottom()
}

///|
/// Returns the left padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingLeft()>
pub fn VideoView::padding_left(self : VideoView) -> Int32 {
  self.as_view().padding_left()
}

///|
/// Returns the start padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingStart()>
pub fn VideoView::padding_start(self : VideoView) -> Int32 {
  self.as_view().padding_start()
}

///|
/// Returns the right padding of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingRight()>
pub fn VideoView::padding_right(self : VideoView) -> Int32 {
  self.as_view().padding_right()
}

///|
/// Returns the end padding of this view depending on its resolved layout direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getPaddingEnd()>
pub fn VideoView::padding_end(self : VideoView) -> Int32 {
  self.as_view().padding_end()
}

///|
/// Return if the padding has been set through relative values `#setPaddingRelative(int, int, int, int)` or through
/// Docs: <https://developer.android.com/reference/android/view/View#isPaddingRelative()>
pub fn VideoView::is_padding_relative(self : VideoView) -> Bool {
  self.as_view().is_padding_relative()
}

///|
/// Changes the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setSelected(boolean)>
pub fn VideoView::set_selected(self : VideoView, selected : Bool) -> Unit {
  self.as_view().set_selected(selected)
}

///|
/// Dispatch setSelected to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetSelected(boolean)>
pub fn VideoView::dispatch_set_selected(
  self : VideoView,
  selected : Bool,
) -> Unit {
  self.as_view().dispatch_set_selected(selected)
}

///|
/// Indicates the selection state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isSelected()>
pub fn VideoView::is_selected(self : VideoView) -> Bool {
  self.as_view().is_selected()
}

///|
/// Changes the activated state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setActivated(boolean)>
pub fn VideoView::set_activated(self : VideoView, activated : Bool) -> Unit {
  self.as_view().set_activated(activated)
}

///|
/// Dispatch setActivated to all of this View's children.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSetActivated(boolean)>
pub fn VideoView::dispatch_set_activated(
  self : VideoView,
  activated : Bool,
) -> Unit {
  self.as_view().dispatch_set_activated(activated)
}

///|
/// Indicates the activation state of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isActivated()>
pub fn VideoView::is_activated(self : VideoView) -> Bool {
  self.as_view().is_activated()
}

///|
/// Returns the ViewTreeObserver for this view's hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTreeObserver()>
pub fn VideoView::view_tree_observer(
  self : VideoView,
) -> @AndroidView.ViewTreeObserver? {
  self.as_view().view_tree_observer()
}

///|
/// Finds the topmost view in the current view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#getRootView()>
pub fn VideoView::root_view(self : VideoView) -> @AndroidView.View? {
  self.as_view().root_view()
}

///|
/// Modifies the input matrix such that it maps view-local coordinates to on-screen coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToGlobal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] VideoView::transform_matrix_to_global(
  self : VideoView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_global(matrix)
}

///|
/// Modifies the input matrix such that it maps on-screen coordinates to view-local coordinates.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#transformMatrixToLocal(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] VideoView::transform_matrix_to_local(
  self : VideoView,
  matrix : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().transform_matrix_to_local(matrix)
}

///|
/// Gets the coordinates of this view in the coordinate space of the device screen, irrespective of system decorations and whether the system is in multi-window mode.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationOnScreen(int[])>
pub fn VideoView::get_location_on_screen(
  self : VideoView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_on_screen(out_location)
}

///|
/// Gets the coordinates of this view in the coordinate space of the window that contains the view, irrespective of system decorations.
/// Docs: <https://developer.android.com/reference/android/view/View#getLocationInWindow(int[])>
pub fn VideoView::get_location_in_window(
  self : VideoView,
  out_location : @JniRuntime.JIntArray,
) -> Unit {
  self.as_view().get_location_in_window(out_location)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or `null` if the ID is invalid (< 0) or there is no matching view in the hierarchy.
/// signature: <T:Landroid/view/View;>(I)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewById(int)>
pub fn VideoView::find_view_by_id(
  self : VideoView,
  id : Int32,
) -> @AndroidView.View? {
  self.as_view().find_view_by_id(id)
}

///|
/// Finds the first descendant view with the given ID, the view itself if the ID matches `#getId()`, or throws an IllegalArgumentException if the ID is invalid or there is no matching view
/// signature: <T:Landroid/view/View;>(I)TT;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#requireViewById(int)>
pub fn VideoView::require_view_by_id(
  self : VideoView,
  id : Int32,
) -> @AndroidView.View raise @JniRuntime.JniError {
  self.as_view().require_view_by_id(id)
}

///|
/// Look for a child view with the given tag.
/// signature: <T:Landroid/view/View;>(Ljava/lang/Object;)TT;
/// Docs: <https://developer.android.com/reference/android/view/View#findViewWithTag(java.lang.Object)>
pub fn[W : @JavaLang.IsObject] VideoView::find_view_with_tag(
  self : VideoView,
  tag : W,
) -> @AndroidView.View? {
  self.as_view().find_view_with_tag(tag)
}

///|
/// Sets the identifier for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setId(int)>
pub fn VideoView::set_id(self : VideoView, id : Int32) -> Unit {
  self.as_view().set_id(id)
}

///|
/// Returns this view's identifier.
/// Docs: <https://developer.android.com/reference/android/view/View#getId()>
pub fn VideoView::id(self : VideoView) -> Int32 {
  self.as_view().id()
}

///|
/// Get the identifier used for this view by the drawing system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getUniqueDrawingId()>
pub fn VideoView::unique_drawing_id(
  self : VideoView,
) -> Int64 raise @JniRuntime.JniError {
  self.as_view().unique_drawing_id()
}

///|
/// Returns this view's tag.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag()>
pub fn VideoView::tag(self : VideoView) -> @JavaLang.Object? {
  self.as_view().tag()
}

///|
/// Sets the tag associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VideoView::set_tag(
  self : VideoView,
  tag : T,
) -> Unit {
  self.as_view().set_tag(tag)
}

///|
/// Returns the tag associated with this view and the specified key.
/// Docs: <https://developer.android.com/reference/android/view/View#getTag(int)>
pub fn VideoView::get_tag(self : VideoView, key : Int32) -> @JavaLang.Object? {
  self.as_view().get_tag(key)
}

///|
/// Sets a tag associated with this view and a key.
/// Docs: <https://developer.android.com/reference/android/view/View#setTag(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VideoView::set_tag_int_object(
  self : VideoView,
  key : Int32,
  tag : T,
) -> Unit {
  self.as_view().set_tag_int_object(key, tag)
}

///|
/// Return the offset of the widget's text baseline from the widget's top boundary.
/// Docs: <https://developer.android.com/reference/android/view/View#getBaseline()>
pub fn VideoView::baseline(self : VideoView) -> Int32 {
  self.as_view().baseline()
}

///|
/// Returns whether the view hierarchy is currently undergoing a layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#isInLayout()>
pub fn VideoView::is_in_layout(self : VideoView) -> Bool {
  self.as_view().is_in_layout()
}

///|
/// Call this when something has changed which has invalidated the layout of this view.
/// Docs: <https://developer.android.com/reference/android/view/View#requestLayout()>
pub fn VideoView::request_layout(self : VideoView) -> Unit {
  self.as_view().request_layout()
}

///|
/// Forces this view to be laid out during the next layout pass.
/// Docs: <https://developer.android.com/reference/android/view/View#forceLayout()>
pub fn VideoView::force_layout(self : VideoView) -> Unit {
  self.as_view().force_layout()
}

///|
/// This is called to find out how big a view should be.
/// Docs: <https://developer.android.com/reference/android/view/View#measure(int,%20int)>
pub fn VideoView::measure(
  self : VideoView,
  width_measure_spec : Int32,
  height_measure_spec : Int32,
) -> Unit {
  self.as_view().measure(width_measure_spec, height_measure_spec)
}

///|
/// This method must be called by `#onMeasure(int, int)` to store the measured width and measured height.
/// Docs: <https://developer.android.com/reference/android/view/View#setMeasuredDimension(int,%20int)>
pub fn VideoView::set_measured_dimension(
  self : VideoView,
  measured_width : Int32,
  measured_height : Int32,
) -> Unit {
  self.as_view().set_measured_dimension(measured_width, measured_height)
}

///|
/// Returns the suggested minimum height that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumHeight()>
pub fn VideoView::suggested_minimum_height(self : VideoView) -> Int32 {
  self.as_view().suggested_minimum_height()
}

///|
/// Returns the suggested minimum width that the view should use.
/// Docs: <https://developer.android.com/reference/android/view/View#getSuggestedMinimumWidth()>
pub fn VideoView::suggested_minimum_width(self : VideoView) -> Int32 {
  self.as_view().suggested_minimum_width()
}

///|
/// Returns the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumHeight()>
pub fn VideoView::minimum_height(self : VideoView) -> Int32 {
  self.as_view().minimum_height()
}

///|
/// Sets the minimum height of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumHeight(int)>
pub fn VideoView::set_minimum_height(
  self : VideoView,
  min_height : Int32,
) -> Unit {
  self.as_view().set_minimum_height(min_height)
}

///|
/// Returns the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#getMinimumWidth()>
pub fn VideoView::minimum_width(self : VideoView) -> Int32 {
  self.as_view().minimum_width()
}

///|
/// Sets the minimum width of the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setMinimumWidth(int)>
pub fn VideoView::set_minimum_width(
  self : VideoView,
  min_width : Int32,
) -> Unit {
  self.as_view().set_minimum_width(min_width)
}

///|
/// Cancels any animations for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#clearAnimation()>
pub fn VideoView::clear_animation(self : VideoView) -> Unit {
  self.as_view().clear_animation()
}

///|
/// Invoked by a parent ViewGroup to notify the start of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationStart()>
pub fn VideoView::on_animation_start(self : VideoView) -> Unit {
  self.as_view().on_animation_start()
}

///|
/// Invoked by a parent ViewGroup to notify the end of the animation currently associated with this view.
/// Docs: <https://developer.android.com/reference/android/view/View#onAnimationEnd()>
pub fn VideoView::on_animation_end(self : VideoView) -> Unit {
  self.as_view().on_animation_end()
}

///|
/// Play a sound effect for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#playSoundEffect(int)>
pub fn VideoView::play_sound_effect(
  self : VideoView,
  sound_constant : Int32,
) -> Unit {
  self.as_view().play_sound_effect(sound_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int)>
pub fn VideoView::perform_haptic_feedback(
  self : VideoView,
  feedback_constant : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback(feedback_constant)
}

///|
/// BZZZTT!!1!
/// Docs: <https://developer.android.com/reference/android/view/View#performHapticFeedback(int,%20int)>
pub fn VideoView::perform_haptic_feedback_int(
  self : VideoView,
  feedback_constant : Int32,
  flags : Int32,
) -> Bool {
  self.as_view().perform_haptic_feedback_int(feedback_constant, flags)
}

///|
/// Request that the visibility of the status bar or other screen/window decorations be changed.
/// Docs: <https://developer.android.com/reference/android/view/View#setSystemUiVisibility(int)>
pub fn VideoView::set_system_ui_visibility(
  self : VideoView,
  visibility : Int32,
) -> Unit {
  self.as_view().set_system_ui_visibility(visibility)
}

///|
/// Returns the last `#setSystemUiVisibility(int)` that this view has requested.
/// Docs: <https://developer.android.com/reference/android/view/View#getSystemUiVisibility()>
pub fn VideoView::system_ui_visibility(self : VideoView) -> Int32 {
  self.as_view().system_ui_visibility()
}

///|
/// Returns the current system UI visibility that is currently set for the entire window.
/// Docs: <https://developer.android.com/reference/android/view/View#getWindowSystemUiVisibility()>
pub fn VideoView::window_system_ui_visibility(self : VideoView) -> Int32 {
  self.as_view().window_system_ui_visibility()
}

///|
/// Override to find out when the window's requested system UI visibility has changed, that is the value returned by `#getWindowSystemUiVisibility()`.
/// Docs: <https://developer.android.com/reference/android/view/View#onWindowSystemUiVisibilityChanged(int)>
pub fn VideoView::on_window_system_ui_visibility_changed(
  self : VideoView,
  visible : Int32,
) -> Unit {
  self.as_view().on_window_system_ui_visibility_changed(visible)
}

///|
/// Dispatch callbacks to `#onWindowSystemUiVisibilityChanged(int)` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchWindowSystemUiVisiblityChanged(int)>
pub fn VideoView::dispatch_window_system_ui_visiblity_changed(
  self : VideoView,
  visible : Int32,
) -> Unit {
  self.as_view().dispatch_window_system_ui_visiblity_changed(visible)
}

///|
/// Set a listener to receive callbacks when the visibility of the system bar changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnSystemUiVisibilityChangeListener(android.view.View.OnSystemUiVisibilityChangeListener)>
pub fn[T : @AndroidView.IsView_OnSystemUiVisibilityChangeListener] VideoView::set_on_system_ui_visibility_change_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_system_ui_visibility_change_listener(l)
}

///|
/// Dispatch callbacks to `#setOnSystemUiVisibilityChangeListener` down the view hierarchy.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchSystemUiVisibilityChanged(int)>
pub fn VideoView::dispatch_system_ui_visibility_changed(
  self : VideoView,
  visibility : Int32,
) -> Unit {
  self.as_view().dispatch_system_ui_visibility_changed(visibility)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#startDrag(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] VideoView::start_drag(
  self : VideoView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self.as_view().start_drag(data, shadow_builder, my_local_state, flags)
}

///|
/// Starts a drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#startDragAndDrop(android.content.ClipData,%20android.view.View.DragShadowBuilder,%20java.lang.Object,%20int)>
pub fn[
  T0 : @AndroidContent.IsClipData,
  T1 : @AndroidView.IsView_DragShadowBuilder,
  T2 : @JavaLang.IsObject,
] VideoView::start_drag_and_drop(
  self : VideoView,
  data : T0,
  shadow_builder : T1,
  my_local_state : T2,
  flags : Int32,
) -> Bool {
  self
  .as_view()
  .start_drag_and_drop(data, shadow_builder, my_local_state, flags)
}

///|
/// Cancels an ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#cancelDragAndDrop()>
pub fn VideoView::cancel_drag_and_drop(self : VideoView) -> Unit {
  self.as_view().cancel_drag_and_drop()
}

///|
/// Updates the drag shadow for the ongoing drag and drop operation.
/// Docs: <https://developer.android.com/reference/android/view/View#updateDragShadow(android.view.View.DragShadowBuilder)>
pub fn[T : @AndroidView.IsView_DragShadowBuilder] VideoView::update_drag_shadow(
  self : VideoView,
  shadow_builder : T,
) -> Unit {
  self.as_view().update_drag_shadow(shadow_builder)
}

///|
/// Handles drag events sent by the system following a call to `android.view.View#startDragAndDrop(ClipData,DragShadowBuilder,Object,int)` startDragAndDrop()}.
/// Docs: <https://developer.android.com/reference/android/view/View#onDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] VideoView::on_drag_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().on_drag_event(event)
}

///|
/// Detects if this View is enabled and has a drag event listener.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchDragEvent(android.view.DragEvent)>
pub fn[T : @AndroidView.IsDragEvent] VideoView::dispatch_drag_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().dispatch_drag_event(event)
}

///|
/// Scroll the view with standard behavior for scrolling beyond the normal content boundaries.
/// Docs: <https://developer.android.com/reference/android/view/View#overScrollBy(int,%20int,%20int,%20int,%20int,%20int,%20int,%20int,%20boolean)>
pub fn VideoView::over_scroll_by(
  self : VideoView,
  delta_x : Int32,
  delta_y : Int32,
  scroll_x : Int32,
  scroll_y : Int32,
  scroll_range_x : Int32,
  scroll_range_y : Int32,
  max_over_scroll_x : Int32,
  max_over_scroll_y : Int32,
  is_touch_event : Bool,
) -> Bool {
  self
  .as_view()
  .over_scroll_by(
    delta_x, delta_y, scroll_x, scroll_y, scroll_range_x, scroll_range_y, max_over_scroll_x,
    max_over_scroll_y, is_touch_event,
  )
}

///|
/// Called by `#overScrollBy(int, int, int, int, int, int, int, int, boolean)` to respond to the results of an over-scroll operation.
/// Docs: <https://developer.android.com/reference/android/view/View#onOverScrolled(int,%20int,%20boolean,%20boolean)>
pub fn VideoView::on_over_scrolled(
  self : VideoView,
  scroll_x : Int32,
  scroll_y : Int32,
  clamped_x : Bool,
  clamped_y : Bool,
) -> Unit {
  self.as_view().on_over_scrolled(scroll_x, scroll_y, clamped_x, clamped_y)
}

///|
/// Returns the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#getOverScrollMode()>
pub fn VideoView::over_scroll_mode(self : VideoView) -> Int32 {
  self.as_view().over_scroll_mode()
}

///|
/// Set the over-scroll mode for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setOverScrollMode(int)>
pub fn VideoView::set_over_scroll_mode(
  self : VideoView,
  over_scroll_mode : Int32,
) -> Unit {
  self.as_view().set_over_scroll_mode(over_scroll_mode)
}

///|
/// Enable or disable nested scrolling for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#setNestedScrollingEnabled(boolean)>
pub fn VideoView::set_nested_scrolling_enabled(
  self : VideoView,
  enabled : Bool,
) -> Unit {
  self.as_view().set_nested_scrolling_enabled(enabled)
}

///|
/// Returns true if nested scrolling is enabled for this view.
/// Docs: <https://developer.android.com/reference/android/view/View#isNestedScrollingEnabled()>
pub fn VideoView::is_nested_scrolling_enabled(self : VideoView) -> Bool {
  self.as_view().is_nested_scrolling_enabled()
}

///|
/// Begin a nestable scroll operation along the given axes.
/// Docs: <https://developer.android.com/reference/android/view/View#startNestedScroll(int)>
pub fn VideoView::start_nested_scroll(self : VideoView, axes : Int32) -> Bool {
  self.as_view().start_nested_scroll(axes)
}

///|
/// Stop a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#stopNestedScroll()>
pub fn VideoView::stop_nested_scroll(self : VideoView) -> Unit {
  self.as_view().stop_nested_scroll()
}

///|
/// Returns true if this view has a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#hasNestedScrollingParent()>
pub fn VideoView::has_nested_scrolling_parent(self : VideoView) -> Bool {
  self.as_view().has_nested_scrolling_parent()
}

///|
/// Dispatch one step of a nested scroll in progress.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedScroll(int,%20int,%20int,%20int,%20int[])>
pub fn VideoView::dispatch_nested_scroll(
  self : VideoView,
  dx_consumed : Int32,
  dy_consumed : Int32,
  dx_unconsumed : Int32,
  dy_unconsumed : Int32,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self
  .as_view()
  .dispatch_nested_scroll(
    dx_consumed, dy_consumed, dx_unconsumed, dy_unconsumed, offset_in_window,
  )
}

///|
/// Dispatch one step of a nested scroll in progress before this view consumes any portion of it.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreScroll(int,%20int,%20int[],%20int[])>
pub fn VideoView::dispatch_nested_pre_scroll(
  self : VideoView,
  dx : Int32,
  dy : Int32,
  consumed : @JniRuntime.JIntArray?,
  offset_in_window : @JniRuntime.JIntArray?,
) -> Bool {
  self.as_view().dispatch_nested_pre_scroll(dx, dy, consumed, offset_in_window)
}

///|
/// Dispatch a fling to a nested scrolling parent.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedFling(float,%20float,%20boolean)>
pub fn VideoView::dispatch_nested_fling(
  self : VideoView,
  velocity_x : Float,
  velocity_y : Float,
  consumed : Bool,
) -> Bool {
  self.as_view().dispatch_nested_fling(velocity_x, velocity_y, consumed)
}

///|
/// Dispatch a fling to a nested scrolling parent before it is processed by this view.
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchNestedPreFling(float,%20float)>
pub fn VideoView::dispatch_nested_pre_fling(
  self : VideoView,
  velocity_x : Float,
  velocity_y : Float,
) -> Bool {
  self.as_view().dispatch_nested_pre_fling(velocity_x, velocity_y)
}

///|
/// Set the text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextDirection(int)>
pub fn VideoView::set_text_direction(
  self : VideoView,
  text_direction : Int32,
) -> Unit {
  self.as_view().set_text_direction(text_direction)
}

///|
/// Return the resolved text direction.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextDirection()>
pub fn VideoView::text_direction(self : VideoView) -> Int32 {
  self.as_view().text_direction()
}

///|
/// Check if text direction resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextDirection()>
pub fn VideoView::can_resolve_text_direction(self : VideoView) -> Bool {
  self.as_view().can_resolve_text_direction()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextDirectionResolved()>
pub fn VideoView::is_text_direction_resolved(self : VideoView) -> Bool {
  self.as_view().is_text_direction_resolved()
}

///|
/// Set the text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#setTextAlignment(int)>
pub fn VideoView::set_text_alignment(
  self : VideoView,
  text_alignment : Int32,
) -> Unit {
  self.as_view().set_text_alignment(text_alignment)
}

///|
/// Return the resolved text alignment.
/// Docs: <https://developer.android.com/reference/android/view/View#getTextAlignment()>
pub fn VideoView::text_alignment(self : VideoView) -> Int32 {
  self.as_view().text_alignment()
}

///|
/// Check if text alignment resolution can be done.
/// Docs: <https://developer.android.com/reference/android/view/View#canResolveTextAlignment()>
pub fn VideoView::can_resolve_text_alignment(self : VideoView) -> Bool {
  self.as_view().can_resolve_text_alignment()
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#isTextAlignmentResolved()>
pub fn VideoView::is_text_alignment_resolved(self : VideoView) -> Bool {
  self.as_view().is_text_alignment_resolved()
}

///|
/// Resolve the pointer icon that should be used for specified pointer in the motion event.
/// Docs: <https://developer.android.com/reference/android/view/View#onResolvePointerIcon(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_resolve_pointer_icon(
  self : VideoView,
  event : T,
  pointer_index : Int32,
) -> @AndroidView.PointerIcon? {
  self.as_view().on_resolve_pointer_icon(event, pointer_index)
}

///|
/// Set the pointer icon to be used for a mouse pointer in the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#setPointerIcon(android.view.PointerIcon)>
pub fn[T : @AndroidView.IsPointerIcon] VideoView::set_pointer_icon(
  self : VideoView,
  pointer_icon : T,
) -> Unit {
  self.as_view().set_pointer_icon(pointer_icon)
}

///|
/// Gets the mouse pointer icon for the current view.
/// Docs: <https://developer.android.com/reference/android/view/View#getPointerIcon()>
pub fn VideoView::pointer_icon(self : VideoView) -> @AndroidView.PointerIcon? {
  self.as_view().pointer_icon()
}

///|
/// Checks pointer capture status.
/// Docs: <https://developer.android.com/reference/android/view/View#hasPointerCapture()>
pub fn VideoView::has_pointer_capture(self : VideoView) -> Bool {
  self.as_view().has_pointer_capture()
}

///|
/// Requests pointer capture mode.
/// Docs: <https://developer.android.com/reference/android/view/View#requestPointerCapture()>
pub fn VideoView::request_pointer_capture(self : VideoView) -> Unit {
  self.as_view().request_pointer_capture()
}

///|
/// Releases the pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#releasePointerCapture()>
pub fn VideoView::release_pointer_capture(self : VideoView) -> Unit {
  self.as_view().release_pointer_capture()
}

///|
/// Called when the window has just acquired or lost pointer capture.
/// Docs: <https://developer.android.com/reference/android/view/View#onPointerCaptureChange(boolean)>
pub fn VideoView::on_pointer_capture_change(
  self : VideoView,
  has_capture : Bool,
) -> Unit {
  self.as_view().on_pointer_capture_change(has_capture)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchPointerCaptureChanged(boolean)>
pub fn VideoView::dispatch_pointer_capture_changed(
  self : VideoView,
  has_capture : Bool,
) -> Unit {
  self.as_view().dispatch_pointer_capture_changed(has_capture)
}

///|
/// Implement this method to handle captured pointer events
/// Docs: <https://developer.android.com/reference/android/view/View#onCapturedPointerEvent(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] VideoView::on_captured_pointer_event(
  self : VideoView,
  event : T,
) -> Bool {
  self.as_view().on_captured_pointer_event(event)
}

///|
/// Set a listener to receive callbacks when the pointer capture state of a view changes.
/// Docs: <https://developer.android.com/reference/android/view/View#setOnCapturedPointerListener(android.view.View.OnCapturedPointerListener)>
pub fn[T : @AndroidView.IsView_OnCapturedPointerListener] VideoView::set_on_captured_pointer_listener(
  self : VideoView,
  l : T,
) -> Unit {
  self.as_view().set_on_captured_pointer_listener(l)
}

///|
/// This method returns a ViewPropertyAnimator object, which can be used to animate specific properties on this View.
/// Docs: <https://developer.android.com/reference/android/view/View#animate()>
pub fn VideoView::animate(
  self : VideoView,
) -> @AndroidView.ViewPropertyAnimator? {
  self.as_view().animate()
}

///|
/// Sets the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#setTransitionName(java.lang.String)>
pub fn VideoView::set_transition_name(
  self : VideoView,
  transition_name : String,
) -> Unit {
  self.as_view().set_transition_name(transition_name)
}

///|
/// Returns the name of the View to be used to identify Views in Transitions.
/// Docs: <https://developer.android.com/reference/android/view/View#getTransitionName()>
pub fn VideoView::transition_name(self : VideoView) -> String? {
  self.as_view().transition_name()
}

///|
/// Returns the current scroll capture hint for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getScrollCaptureHint()>
pub fn VideoView::scroll_capture_hint(
  self : VideoView,
) -> Int32 raise @JniRuntime.JniError {
  self.as_view().scroll_capture_hint()
}

///|
/// Sets the scroll capture hint for this View.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureHint(int)>
pub fn VideoView::set_scroll_capture_hint(
  self : VideoView,
  hint : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_hint(hint)
}

///|
/// Sets the callback to receive scroll capture requests.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setScrollCaptureCallback(android.view.ScrollCaptureCallback)>
pub fn[T : @AndroidView.IsScrollCaptureCallback] VideoView::set_scroll_capture_callback(
  self : VideoView,
  callback : T?,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_scroll_capture_callback(callback)
}

///|
/// Dispatch a scroll capture search request down the view hierarchy.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] VideoView::dispatch_scroll_capture_search(
  self : VideoView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Called when scroll capture is requested, to search for appropriate content to scroll.
/// signature: (Landroid/graphics/Rect;Landroid/graphics/Point;Ljava/util/function/Consumer<Landroid/view/ScrollCaptureTarget;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onScrollCaptureSearch(android.graphics.Rect,%20android.graphics.Point,%20java.util.function.Consumer)>
pub fn[
  T0 : @AndroidGraphics.IsRect,
  T1 : @AndroidGraphics.IsPoint,
  T2 : @JavaUtilFunction.IsConsumer,
] VideoView::on_scroll_capture_search(
  self : VideoView,
  local_visible_rect : T0,
  window_offset : T1,
  targets : T2,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_scroll_capture_search(local_visible_rect, window_offset, targets)
}

///|
/// Sets the tooltip text which will be displayed in a small popup next to the view.
/// Docs: <https://developer.android.com/reference/android/view/View#setTooltipText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] VideoView::set_tooltip_text(
  self : VideoView,
  tooltip_text : T,
) -> Unit {
  self.as_view().set_tooltip_text(tooltip_text)
}

///|
/// Returns the view's tooltip text.
/// Docs: <https://developer.android.com/reference/android/view/View#getTooltipText()>
pub fn VideoView::tooltip_text(self : VideoView) -> @JavaLang.CharSequence? {
  self.as_view().tooltip_text()
}

///|
/// Adds a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#addOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] VideoView::add_on_unhandled_key_event_listener(
  self : VideoView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().add_on_unhandled_key_event_listener(listener)
}

///|
/// Removes a listener which will receive unhandled `KeyEvent`s.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#removeOnUnhandledKeyEventListener(android.view.View.OnUnhandledKeyEventListener)>
pub fn[T : @AndroidView.IsView_OnUnhandledKeyEventListener] VideoView::remove_on_unhandled_key_event_listener(
  self : VideoView,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().remove_on_unhandled_key_event_listener(listener)
}

///|
/// Sets whether this view is a credential for Credential Manager purposes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setIsCredential(boolean)>
pub fn VideoView::set_is_credential(
  self : VideoView,
  is_credential : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_is_credential(is_credential)
}

///|
/// Gets the mode for determining whether this view is a credential.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isCredential()>
pub fn VideoView::is_credential(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_credential()
}

///|
/// Set whether this view enables automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setAutoHandwritingEnabled(boolean)>
pub fn VideoView::set_auto_handwriting_enabled(
  self : VideoView,
  enabled : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_auto_handwriting_enabled(enabled)
}

///|
/// Return whether the View allows automatic handwriting initiation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#isAutoHandwritingEnabled()>
pub fn VideoView::is_auto_handwriting_enabled(
  self : VideoView,
) -> Bool raise @JniRuntime.JniError {
  self.as_view().is_auto_handwriting_enabled()
}

///|
/// Collects a `ViewTranslationRequest` which represents the content to be translated in the view.
/// signature: ([ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateViewTranslationRequest(int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] VideoView::on_create_view_translation_request(
  self : VideoView,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_view_translation_request(supported_formats, requests_collector)
}

///|
/// Collects `ViewTranslationRequest`s which represents the content to be translated for the virtual views in the host view.
/// signature: ([J[ILjava/util/function/Consumer<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onCreateVirtualViewTranslationRequests(long[],%20int[],%20java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] VideoView::on_create_virtual_view_translation_requests(
  self : VideoView,
  virtual_ids : @JniRuntime.JLongArray,
  supported_formats : @JniRuntime.JIntArray,
  requests_collector : T,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .on_create_virtual_view_translation_requests(
    virtual_ids, supported_formats, requests_collector,
  )
}

///|
/// Sets a `ViewTranslationCallback` that is used to display/hide the translated information.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setViewTranslationCallback(android.view.translation.ViewTranslationCallback)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationCallback] VideoView::set_view_translation_callback(
  self : VideoView,
  callback : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_view_translation_callback(callback)
}

///|
/// Clear the `ViewTranslationCallback` from this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#clearViewTranslationCallback()>
pub fn VideoView::clear_view_translation_callback(
  self : VideoView,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().clear_view_translation_callback()
}

///|
/// Returns the `ViewTranslationResponse` associated with this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getViewTranslationResponse()>
pub fn VideoView::view_translation_response(
  self : VideoView,
) -> @AndroidViewTranslation.ViewTranslationResponse? raise @JniRuntime.JniError {
  self.as_view().view_translation_response()
}

///|
/// Called when the content from `View#onCreateViewTranslationRequest` had been translated by the TranslationService.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onViewTranslationResponse(android.view.translation.ViewTranslationResponse)>
pub fn[T : @AndroidViewTranslation.IsViewTranslationResponse] VideoView::on_view_translation_response(
  self : VideoView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_view_translation_response(response)
}

///|
/// Called when the content from `View#onCreateVirtualViewTranslationRequests` had been translated by the TranslationService.
/// signature: (Landroid/util/LongSparseArray<Landroid/view/translation/ViewTranslationResponse;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#onVirtualViewTranslationResponses(android.util.LongSparseArray)>
pub fn[T : @AndroidUtil.IsLongSparseArray] VideoView::on_virtual_view_translation_responses(
  self : VideoView,
  response : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().on_virtual_view_translation_responses(response)
}

///|
/// Dispatch to collect the `ViewTranslationRequest`s for translation purpose by traversing the hierarchy when the app requests ui translation.
/// signature: (Ljava/util/Map<Landroid/view/autofill/AutofillId;[J>;[ILandroid/view/translation/TranslationCapability;Ljava/util/List<Landroid/view/translation/ViewTranslationRequest;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#dispatchCreateViewTranslationRequest(java.util.Map,%20int[],%20android.view.translation.TranslationCapability,%20java.util.List)>
pub fn[
  T0 : @JavaUtil.IsMap,
  T2 : @AndroidViewTranslation.IsTranslationCapability,
  T3 : @JavaUtil.IsList,
] VideoView::dispatch_create_view_translation_request(
  self : VideoView,
  view_ids : T0,
  supported_formats : @JniRuntime.JIntArray,
  capability : T2,
  requests : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .dispatch_create_view_translation_request(
    view_ids, supported_formats, capability, requests,
  )
}

///|
/// Called to generate a `DisplayHash` for this view.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#generateDisplayHash(java.lang.String,%20android.graphics.Rect,%20java.util.concurrent.Executor,%20android.view.displayhash.DisplayHashResultCallback)>
pub fn[
  T1 : @AndroidGraphics.IsRect,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidViewDisplayhash.IsDisplayHashResultCallback,
] VideoView::generate_display_hash(
  self : VideoView,
  hash_algorithm : String,
  bounds : T1?,
  executor : T2,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_view()
  .generate_display_hash(hash_algorithm, bounds, executor, callback)
}

///|
/// The AttachedSurfaceControl itself is not a View, it is just the interface to the windowing-system object that contains the entire view hierarchy.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRootSurfaceControl()>
pub fn VideoView::root_surface_control(
  self : VideoView,
) -> @AndroidView.AttachedSurfaceControl? raise @JniRuntime.JniError {
  self.as_view().root_surface_control()
}

///|
/// Set the current velocity of the View, we only track positive value.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setFrameContentVelocity(float)>
pub fn VideoView::set_frame_content_velocity(
  self : VideoView,
  pixels_per_second : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_frame_content_velocity(pixels_per_second)
}

///|
/// Get the current velocity of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getFrameContentVelocity()>
pub fn VideoView::frame_content_velocity(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().frame_content_velocity()
}

///|
/// You can set the preferred frame rate for a View using a positive number or by specifying the preferred frame rate category using constants, including REQUESTED_FRAME_RATE_CATEGORY_NO_PREFERENCE,
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#setRequestedFrameRate(float)>
pub fn VideoView::set_requested_frame_rate(
  self : VideoView,
  frame_rate : Float,
) -> Unit raise @JniRuntime.JniError {
  self.as_view().set_requested_frame_rate(frame_rate)
}

///|
/// Get the current preferred frame rate of the View.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View#getRequestedFrameRate()>
pub fn VideoView::requested_frame_rate(
  self : VideoView,
) -> Float raise @JniRuntime.JniError {
  self.as_view().requested_frame_rate()
}
