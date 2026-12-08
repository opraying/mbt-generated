///|
/// An umbrella container for several serializable graphics representations, including Bitmaps, compressed bitmap images (e.g.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon>
/// java: android.graphics.drawable.Icon
pub struct Icon(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Icon with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Icon with fn from_jobject(obj) {
  Icon(obj)
}

///|
pub impl @JniRuntime.JavaObject for Icon with fn static_class_name() {
  Some(b"android/graphics/drawable/Icon")
}

///|
pub impl Eq for Icon with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Icon with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Icon with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Icon with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Icon with Eq::{equal, not_equal}

///|
pub extend Icon with Hash::{hash_combine, hash}

///|
pub extend Icon with Show::{output, to_string}

///|
pub impl @debug.Debug for Icon with fn to_repr(self) {
  @debug.Repr::opaque_("Icon", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Icon with @debug.Debug::{to_repr}

///|
pub(open) trait IsIcon {
  fn as_icon(Self) -> Icon
}

///|
pub impl IsIcon for Icon with fn as_icon(self) {
  self
}

///|
pub extend Icon with IsIcon::{as_icon}

///|
pub impl @AndroidOs.IsParcelable for Icon with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Icon with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for Icon with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Icon with @JavaLang.IsObject::{as_object}

///|
let f_icon__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/drawable/Icon", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/graphics/drawable/Icon;>;
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#CREATOR>
pub fn Icon::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_icon__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_ADAPTIVE_BITMAP>
pub const Icon_TYPE_ADAPTIVE_BITMAP : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_BITMAP>
pub const Icon_TYPE_BITMAP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_DATA>
pub const Icon_TYPE_DATA : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_RESOURCE>
pub const Icon_TYPE_RESOURCE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_URI>
pub const Icon_TYPE_URI : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#TYPE_URI_ADAPTIVE_BITMAP>
pub const Icon_TYPE_URI_ADAPTIVE_BITMAP : Int32 = 6

///|
let m_icon__create_with_adaptive_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithAdaptiveBitmap", b"(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to a bitmap in memory that follows the icon design guideline defined by `AdaptiveIconDrawable`.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithAdaptiveBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Icon::create_with_adaptive_bitmap(
  bits : T,
) -> Icon {
  let value = m_icon__create_with_adaptive_bitmap.invoke_static_obj_obj(
    bits.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_adaptive_bitmap_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithAdaptiveBitmapContentUri", b"(Landroid/net/Uri;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to an image file specified by URI.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithAdaptiveBitmapContentUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Icon::create_with_adaptive_bitmap_content_uri(
  uri : T,
) -> Icon raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_icon__create_with_adaptive_bitmap_content_uri.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
pub fn Icon::create_with_adaptive_bitmap_content_uri_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_icon__create_with_adaptive_bitmap_content_uri_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithAdaptiveBitmapContentUri", b"(Ljava/lang/String;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to an image file specified by URI.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithAdaptiveBitmapContentUri(java.lang.String)>
pub fn Icon::create_with_adaptive_bitmap_content_uri_string(
  uri : String,
) -> Icon raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_icon__create_with_adaptive_bitmap_content_uri_string.borrow_args(
    1,
  )
  args.set_string(0, uri)
  let value = m_icon__create_with_adaptive_bitmap_content_uri_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_icon__create_with_adaptive_bitmap_content_uri_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
pub fn Icon::create_with_adaptive_bitmap_content_uri_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_icon__create_with_bitmap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithBitmap", b"(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to a bitmap in memory.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithBitmap(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Icon::create_with_bitmap(
  bits : T,
) -> Icon {
  let value = m_icon__create_with_bitmap.invoke_static_obj_obj(
    bits.as_bitmap().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_content_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithContentUri", b"(Landroid/net/Uri;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to an image file specified by URI.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithContentUri(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] Icon::create_with_content_uri(uri : T) -> Icon {
  let value = m_icon__create_with_content_uri.invoke_static_obj_obj(
    uri.as_uri().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_content_uri_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithContentUri", b"(Ljava/lang/String;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to an image file specified by URI.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithContentUri(java.lang.String)>
pub fn Icon::create_with_content_uri_string(uri : String) -> Icon {
  let args = m_icon__create_with_content_uri_string.borrow_args(1)
  args.set_string(0, uri)
  let value = m_icon__create_with_content_uri_string.invoke_static_obj(args)
  args.drop_locals()
  m_icon__create_with_content_uri_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithData", b"([BII)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to a compressed bitmap stored in a byte array.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithData(byte[],%20int,%20int)>
pub fn Icon::create_with_data(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Icon {
  let args = m_icon__create_with_data.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_icon__create_with_data.invoke_static_obj(args)
  m_icon__create_with_data.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_file_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithFilePath", b"(Ljava/lang/String;)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to an image file specified by path.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithFilePath(java.lang.String)>
pub fn Icon::create_with_file_path(path : String) -> Icon {
  let args = m_icon__create_with_file_path.borrow_args(1)
  args.set_string(0, path)
  let value = m_icon__create_with_file_path.invoke_static_obj(args)
  args.drop_locals()
  m_icon__create_with_file_path.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithResource", b"(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to a drawable resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithResource(android.content.Context,%20int)>
pub fn Icon::create_with_resource(
  context : @JniRuntime.JObject,
  res_id : Int32,
) -> Icon {
  let args = m_icon__create_with_resource.borrow_args(2)
  let held0 = context.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  let value = m_icon__create_with_resource.invoke_static_obj(args)
  m_icon__create_with_resource.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__create_with_resource_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"createWithResource", b"(Ljava/lang/String;I)Landroid/graphics/drawable/Icon;",
  true,
)

///|
/// Create an Icon pointing to a drawable resource.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#createWithResource(java.lang.String,%20int)>
pub fn Icon::create_with_resource_string_int(
  res_package : String,
  res_id : Int32,
) -> Icon {
  let args = m_icon__create_with_resource_string_int.borrow_args(2)
  args.set_string(0, res_package)
  args.set_i32(1, res_id)
  let value = m_icon__create_with_resource_string_int.invoke_static_obj(args)
  args.drop_locals()
  m_icon__create_with_resource_string_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"describeContents", b"()I", false,
)

///|
/// Parcelable interface
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#describeContents()>
pub fn Icon::describe_contents(self : Icon) -> Int32 {
  let value = m_icon__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_icon__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"getType", b"()I", false,
)

///|
/// Gets the type of the icon provided.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#getType()>
pub fn Icon::get_type(self : Icon) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_icon__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn Icon::get_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_icon__load_drawable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"loadDrawable", b"(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns a Drawable that can be used to draw the image inside this Icon, constructing it if necessary.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#loadDrawable(android.content.Context)>
pub fn Icon::load_drawable(
  self : Icon,
  context : @JniRuntime.JObject,
) -> Drawable? {
  let value = m_icon__load_drawable.invoke_obj_obj(self.0, context.as_jobject())
  match value {
    None => None
    Some(obj) => Some(Drawable::from_jobject(obj))
  }
}

///|
let m_icon__load_drawable_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"loadDrawableAsync", b"(Landroid/content/Context;Landroid/os/Message;)V",
  false,
)

///|
/// Invokes `#loadDrawable(Context)` on the given `android.os.Handler Handler` and then sends andThen to the same Handler when finished.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#loadDrawableAsync(android.content.Context,%20android.os.Message)>
pub fn[T : @AndroidOs.IsMessage] Icon::load_drawable_async(
  self : Icon,
  context : @JniRuntime.JObject,
  and_then : T,
) -> Unit {
  m_icon__load_drawable_async.invoke_void_obj_obj(
    self.0,
    context.as_jobject(),
    and_then.as_message().as_jobject(),
  )
}

///|
let m_icon__load_drawable_async_on_drawable_loaded_listener_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"loadDrawableAsync", b"(Landroid/content/Context;Landroid/graphics/drawable/Icon$OnDrawableLoadedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Invokes `#loadDrawable(Context)` on a background thread and notifies the `OnDrawableLoadedListener#onDrawableLoaded listener` on the `handler` when finished.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#loadDrawableAsync(android.content.Context,%20android.graphics.drawable.Icon.OnDrawableLoadedListener,%20android.os.Handler)>
pub fn[T1 : IsIcon_OnDrawableLoadedListener, T2 : @AndroidOs.IsHandler] Icon::load_drawable_async_on_drawable_loaded_listener_handler(
  self : Icon,
  context : @JniRuntime.JObject,
  listener : T1,
  handler : T2,
) -> Unit {
  let args = m_icon__load_drawable_async_on_drawable_loaded_listener_handler.borrow_args(
    3,
  )
  let held0 = context.as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_icon_on_drawable_loaded_listener().as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_handler().as_jobject()
  args.set_obj(2, held2)
  m_icon__load_drawable_async_on_drawable_loaded_listener_handler.invoke_void(
    self.0,
    args,
  )
  m_icon__load_drawable_async_on_drawable_loaded_listener_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_icon__res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"getResId", b"()I", false,
)

///|
/// Gets the resource used to create this icon.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#getResId()>
pub fn Icon::res_id(self : Icon) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_icon__res_id.invoke_i32_0(self.0)
  value
}

///|
pub fn Icon::res_id_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_icon__res_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"getResPackage", b"()Ljava/lang/String;", false,
)

///|
/// Gets the package used to create this icon.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#getResPackage()>
pub fn Icon::res_package(self : Icon) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_icon__res_package.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Icon::res_package_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_icon__set_tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"setTint", b"(I)Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Store a color to use whenever this Icon is drawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#setTint(int)>
pub fn Icon::set_tint(self : Icon, tint : Int32) -> Icon {
  let value = m_icon__set_tint.invoke_obj_i32(self.0, tint)
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__set_tint_blend_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"setTintBlendMode", b"(Landroid/graphics/BlendMode;)Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Store a blending mode to use whenever this Icon is drawn.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#setTintBlendMode(android.graphics.BlendMode)>
pub fn[T : @AndroidGraphics.IsBlendMode] Icon::set_tint_blend_mode(
  self : Icon,
  mode : T,
) -> Icon raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_icon__set_tint_blend_mode.invoke_obj_obj(
    self.0,
    mode.as_blend_mode().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
pub fn Icon::set_tint_blend_mode_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_icon__set_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"setTintList", b"(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Store a color to use whenever this Icon is drawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#setTintList(android.content.res.ColorStateList)>
pub fn[T : @AndroidContentRes.IsColorStateList] Icon::set_tint_list(
  self : Icon,
  tint_list : T,
) -> Icon {
  let value = m_icon__set_tint_list.invoke_obj_obj(
    self.0,
    tint_list.as_color_state_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__set_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"setTintMode", b"(Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Icon;",
  false,
)

///|
/// Store a blending mode to use whenever this Icon is drawn.
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#setTintMode(android.graphics.PorterDuff.Mode)>
pub fn[T : @AndroidGraphics.IsPorterDuff_Mode] Icon::set_tint_mode(
  self : Icon,
  mode : T,
) -> Icon {
  let value = m_icon__set_tint_mode.invoke_obj_obj(
    self.0,
    mode.as_porter_duff_mode().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Icon::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Icon::from_jobject(obj)
  }
}

///|
let m_icon__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#toString()>
pub fn Icon::to_string_(self : Icon) -> String? {
  let value = m_icon__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_icon__uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"getUri", b"()Landroid/net/Uri;", false,
)

///|
/// Gets the uri used to create this icon.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#getUri()>
pub fn Icon::uri(self : Icon) -> @AndroidNet.Uri raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_icon__uri.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
pub fn Icon::uri_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_icon__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/drawable/Icon", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/drawable/Icon#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] Icon::write_to_parcel(
  self : Icon,
  dest : T,
  flags : Int32,
) -> Unit {
  m_icon__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Icon::cast(obj : T) -> Icon? {
  @JniRuntime.cast(obj.as_jobject())
}
