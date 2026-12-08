///|
/// Implement this interface to receive a callback when `#loadDrawableAsync(Context, OnDrawableLoadedListener, Handler) loadDrawableAsync` is finished and your Drawable is ready.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon.OnDrawableLoadedListener>
/// java: android.graphics.drawable.Icon$OnDrawableLoadedListener
pub struct Icon_OnDrawableLoadedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Icon_OnDrawableLoadedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Icon_OnDrawableLoadedListener with fn from_jobject(
  obj,
) {
  Icon_OnDrawableLoadedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Icon_OnDrawableLoadedListener with fn static_class_name() {
  Some(b"android/graphics/drawable/Icon$OnDrawableLoadedListener")
}

///|
pub impl Eq for Icon_OnDrawableLoadedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Icon_OnDrawableLoadedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Icon_OnDrawableLoadedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Icon_OnDrawableLoadedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Icon_OnDrawableLoadedListener with Eq::{equal, not_equal}

///|
pub extend Icon_OnDrawableLoadedListener with Hash::{hash_combine, hash}

///|
pub extend Icon_OnDrawableLoadedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Icon_OnDrawableLoadedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Icon_OnDrawableLoadedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Icon_OnDrawableLoadedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsIcon_OnDrawableLoadedListener {
  fn as_icon_on_drawable_loaded_listener(Self) -> Icon_OnDrawableLoadedListener
}

///|
pub impl IsIcon_OnDrawableLoadedListener for Icon_OnDrawableLoadedListener with fn as_icon_on_drawable_loaded_listener(
  self,
) {
  self
}

///|
pub extend Icon_OnDrawableLoadedListener with IsIcon_OnDrawableLoadedListener::{
  as_icon_on_drawable_loaded_listener,
}

///|
pub impl @JavaLang.IsObject for Icon_OnDrawableLoadedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Icon_OnDrawableLoadedListener with @JavaLang.IsObject::{as_object}

///|
let m_icon_on_drawable_loaded_listener__on_drawable_loaded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon$OnDrawableLoadedListener", b"onDrawableLoaded",
  b"(Landroid/graphics/drawable/Drawable;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon.OnDrawableLoadedListener#onDrawableLoaded(android.graphics.drawable.Drawable)>
pub fn[T : IsDrawable] Icon_OnDrawableLoadedListener::on_drawable_loaded(
  self : Icon_OnDrawableLoadedListener,
  d : T,
) -> Unit {
  m_icon_on_drawable_loaded_listener__on_drawable_loaded.invoke_void_obj(
    self.0,
    d.as_drawable().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Icon_OnDrawableLoadedListener::cast(
  obj : T,
) -> Icon_OnDrawableLoadedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.graphics.drawable.Icon$OnDrawableLoadedListener.onDrawableLoaded`.
pub fn Icon_OnDrawableLoadedListener::implement(
  on_drawable_loaded : (Drawable?) -> Unit raise?,
) -> Icon_OnDrawableLoadedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/graphics/drawable/Icon$OnDrawableLoadedListener"],
    (__sig, __args) => {
      if __sig == "onDrawableLoaded(Landroid/graphics/drawable/Drawable;)V" &&
        __args.length() >= 1 {
        let __a0 : Drawable? = match __args[0] {
          None => None
          Some(obj) => Some(Drawable::from_jobject(obj))
        }
        on_drawable_loaded(__a0)
        None
      } else {
        None
      }
    },
  )
  Icon_OnDrawableLoadedListener::from_jobject(__proxy)
}
