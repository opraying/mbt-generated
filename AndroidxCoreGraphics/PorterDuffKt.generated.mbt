///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PorterDuffKt>
/// java: androidx.core.graphics.PorterDuffKt
pub struct PorterDuffKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PorterDuffKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffKt with fn from_jobject(obj) {
  PorterDuffKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for PorterDuffKt with fn static_class_name() {
  Some(b"androidx/core/graphics/PorterDuffKt")
}

///|
pub impl Eq for PorterDuffKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PorterDuffKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PorterDuffKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PorterDuffKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PorterDuffKt with Eq::{equal, not_equal}

///|
pub extend PorterDuffKt with Hash::{hash_combine, hash}

///|
pub extend PorterDuffKt with Show::{output, to_string}

///|
pub impl @debug.Debug for PorterDuffKt with fn to_repr(self) {
  @debug.Repr::opaque_("PorterDuffKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PorterDuffKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPorterDuffKt {
  fn as_porter_duff_kt(Self) -> PorterDuffKt
}

///|
pub impl IsPorterDuffKt for PorterDuffKt with fn as_porter_duff_kt(self) {
  self
}

///|
pub extend PorterDuffKt with IsPorterDuffKt::{as_porter_duff_kt}

///|
pub impl @JavaLang.IsObject for PorterDuffKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PorterDuffKt with @JavaLang.IsObject::{as_object}

///|
let m_porter_duff_kt__to_color_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PorterDuffKt", b"toColorFilter", b"(Landroid/graphics/PorterDuff$Mode;I)Landroid/graphics/PorterDuffColorFilter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PorterDuffKt#toColorFilter(android.graphics.PorterDuff.Mode,%20int)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PorterDuffKt::to_color_filter(
  receiver : T,
  color : Int32,
) -> @AndroidGraphics.PorterDuffColorFilter {
  let args = m_porter_duff_kt__to_color_filter.borrow_args(2)
  let held0 = receiver.as_porter_duff_mode().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, color)
  let value = m_porter_duff_kt__to_color_filter.invoke_static_obj(args)
  m_porter_duff_kt__to_color_filter.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PorterDuffColorFilter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidGraphics.PorterDuffColorFilter::from_jobject(obj)
  }
}

///|
let m_porter_duff_kt__to_xfermode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/graphics/PorterDuffKt", b"toXfermode", b"(Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffXfermode;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/graphics/PorterDuffKt#toXfermode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] PorterDuffKt::to_xfermode(
  receiver : T,
) -> @AndroidGraphics.PorterDuffXfermode {
  let value = m_porter_duff_kt__to_xfermode.invoke_static_obj_obj(
    receiver.as_porter_duff_mode().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PorterDuffXfermode::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidGraphics.PorterDuffXfermode::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PorterDuffKt::cast(obj : T) -> PorterDuffKt? {
  @JniRuntime.cast(obj.as_jobject())
}
