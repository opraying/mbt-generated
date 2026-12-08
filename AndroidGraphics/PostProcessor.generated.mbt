///|
/// Helper interface for adding custom processing to an image.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PostProcessor>
/// java: android.graphics.PostProcessor
pub struct PostProcessor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PostProcessor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PostProcessor with fn from_jobject(obj) {
  PostProcessor(obj)
}

///|
pub impl @JniRuntime.JavaObject for PostProcessor with fn static_class_name() {
  Some(b"android/graphics/PostProcessor")
}

///|
pub impl Eq for PostProcessor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PostProcessor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PostProcessor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PostProcessor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PostProcessor with Eq::{equal, not_equal}

///|
pub extend PostProcessor with Hash::{hash_combine, hash}

///|
pub extend PostProcessor with Show::{output, to_string}

///|
pub impl @debug.Debug for PostProcessor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PostProcessor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PostProcessor with @debug.Debug::{to_repr}

///|
pub(open) trait IsPostProcessor {
  fn as_post_processor(Self) -> PostProcessor
}

///|
pub impl IsPostProcessor for PostProcessor with fn as_post_processor(self) {
  self
}

///|
pub extend PostProcessor with IsPostProcessor::{as_post_processor}

///|
pub impl @JavaLang.IsObject for PostProcessor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PostProcessor with @JavaLang.IsObject::{as_object}

///|
let m_post_processor__on_post_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/PostProcessor", b"onPostProcess", b"(Landroid/graphics/Canvas;)I",
  false,
)

///|
/// Do any processing after (for example) decoding.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/PostProcessor#onPostProcess(android.graphics.Canvas)>
pub fn[T : IsCanvas] PostProcessor::on_post_process(
  self : PostProcessor,
  canvas : T,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_post_processor__on_post_process.invoke_i32_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
  value
}

///|
pub fn PostProcessor::on_post_process_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] PostProcessor::cast(
  obj : T,
) -> PostProcessor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.PostProcessor.onPostProcess`.
pub fn PostProcessor::implement(
  on_post_process : (Canvas) -> Int32 raise?,
) -> PostProcessor raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/graphics/PostProcessor"], (
    __sig,
    __args,
  ) => {
    if __sig == "onPostProcess(Landroid/graphics/Canvas;)I" &&
      __args.length() >= 1 {
      let __a0 : Canvas = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          Canvas::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => Canvas::from_jobject(obj)
      }
      Some(@JniRuntime.box_int(on_post_process(__a0)))
    } else {
      None
    }
  })
  PostProcessor::from_jobject(__proxy)
}
