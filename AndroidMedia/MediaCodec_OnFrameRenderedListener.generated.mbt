///|
/// Listener to be called when an output frame has rendered on the output surface
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OnFrameRenderedListener>
/// java: android.media.MediaCodec$OnFrameRenderedListener
pub struct MediaCodec_OnFrameRenderedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFrameRenderedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFrameRenderedListener with fn from_jobject(
  obj,
) {
  MediaCodec_OnFrameRenderedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_OnFrameRenderedListener with fn static_class_name() {
  Some(b"android/media/MediaCodec$OnFrameRenderedListener")
}

///|
pub impl Eq for MediaCodec_OnFrameRenderedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_OnFrameRenderedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_OnFrameRenderedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_OnFrameRenderedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_OnFrameRenderedListener with Eq::{equal, not_equal}

///|
pub extend MediaCodec_OnFrameRenderedListener with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_OnFrameRenderedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_OnFrameRenderedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaCodec_OnFrameRenderedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_OnFrameRenderedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_OnFrameRenderedListener {
  fn as_media_codec_on_frame_rendered_listener(Self) -> MediaCodec_OnFrameRenderedListener
}

///|
pub impl IsMediaCodec_OnFrameRenderedListener for MediaCodec_OnFrameRenderedListener with fn as_media_codec_on_frame_rendered_listener(
  self,
) {
  self
}

///|
pub extend MediaCodec_OnFrameRenderedListener with IsMediaCodec_OnFrameRenderedListener::{
  as_media_codec_on_frame_rendered_listener,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_OnFrameRenderedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_OnFrameRenderedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_codec_on_frame_rendered_listener__on_frame_rendered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$OnFrameRenderedListener", b"onFrameRendered", b"(Landroid/media/MediaCodec;JJ)V",
  false,
)

///|
/// Called when an output frame has rendered on the output surface.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.OnFrameRenderedListener#onFrameRendered(android.media.MediaCodec,%20long,%20long)>
pub fn[T : IsMediaCodec] MediaCodec_OnFrameRenderedListener::on_frame_rendered(
  self : MediaCodec_OnFrameRenderedListener,
  codec : T,
  presentation_time_us : Int64,
  nano_time : Int64,
) -> Unit {
  let args = m_media_codec_on_frame_rendered_listener__on_frame_rendered.borrow_args(
    3,
  )
  let held0 = codec.as_media_codec().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, presentation_time_us)
  args.set_i64(2, nano_time)
  m_media_codec_on_frame_rendered_listener__on_frame_rendered.invoke_void(
    self.0,
    args,
  )
  m_media_codec_on_frame_rendered_listener__on_frame_rendered.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_OnFrameRenderedListener::cast(
  obj : T,
) -> MediaCodec_OnFrameRenderedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaCodec$OnFrameRenderedListener.onFrameRendered`.
pub fn MediaCodec_OnFrameRenderedListener::implement(
  on_frame_rendered : (MediaCodec, Int64, Int64) -> Unit raise?,
) -> MediaCodec_OnFrameRenderedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaCodec$OnFrameRenderedListener"],
    (__sig, __args) => {
      if __sig == "onFrameRendered(Landroid/media/MediaCodec;JJ)V" &&
        __args.length() >= 3 {
        let __a0 : MediaCodec = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaCodec::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaCodec::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_long(__args[1])
        let __a2 = @JniRuntime.unbox_long(__args[2])
        on_frame_rendered(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MediaCodec_OnFrameRenderedListener::from_jobject(__proxy)
}
