///|
/// Creates Bitmap objects from various sources, including files, streams, and byte-arrays.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory>
/// java: android.graphics.BitmapFactory
pub struct BitmapFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BitmapFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BitmapFactory with fn from_jobject(obj) {
  BitmapFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for BitmapFactory with fn static_class_name() {
  Some(b"android/graphics/BitmapFactory")
}

///|
pub impl Eq for BitmapFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BitmapFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BitmapFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BitmapFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BitmapFactory with Eq::{equal, not_equal}

///|
pub extend BitmapFactory with Hash::{hash_combine, hash}

///|
pub extend BitmapFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for BitmapFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BitmapFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BitmapFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsBitmapFactory {
  fn as_bitmap_factory(Self) -> BitmapFactory
}

///|
pub impl IsBitmapFactory for BitmapFactory with fn as_bitmap_factory(self) {
  self
}

///|
pub extend BitmapFactory with IsBitmapFactory::{as_bitmap_factory}

///|
pub impl @JavaLang.IsObject for BitmapFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BitmapFactory with @JavaLang.IsObject::{as_object}

///|
let m_bitmap_factory__decode_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeByteArray", b"([BII)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode an immutable bitmap from the specified byte array.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeByteArray(byte[],%20int,%20int)>
pub fn BitmapFactory::decode_byte_array(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_byte_array.borrow_args(3)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_bitmap_factory__decode_byte_array.invoke_static_obj(args)
  m_bitmap_factory__decode_byte_array.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_byte_array_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeByteArray", b"([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode an immutable bitmap from the specified byte array.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeByteArray(byte[],%20int,%20int,%20android.graphics.BitmapFactory.Options)>
pub fn[T : IsBitmapFactory_Options] BitmapFactory::decode_byte_array_options(
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
  opts : T,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_byte_array_options.borrow_args(4)
  let held0 = data.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let held3 = opts.as_bitmap_factory_options().as_jobject()
  args.set_obj(3, held3)
  let value = m_bitmap_factory__decode_byte_array_options.invoke_static_obj(
    args,
  )
  m_bitmap_factory__decode_byte_array_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeFile", b"(Ljava/lang/String;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode a file path into a bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeFile(java.lang.String)>
pub fn BitmapFactory::decode_file(path_name : String) -> Bitmap? {
  let args = m_bitmap_factory__decode_file.borrow_args(1)
  args.set_string(0, path_name)
  let value = m_bitmap_factory__decode_file.invoke_static_obj(args)
  args.drop_locals()
  m_bitmap_factory__decode_file.release_args()
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeFileDescriptor", b"(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode a bitmap from the file descriptor.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeFileDescriptor(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] BitmapFactory::decode_file_descriptor(
  fd : T,
) -> Bitmap? {
  let value = m_bitmap_factory__decode_file_descriptor.invoke_static_obj_obj(
    fd.as_file_descriptor().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_file_descriptor_rect_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeFileDescriptor", b"(Ljava/io/FileDescriptor;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode a bitmap from the file descriptor.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeFileDescriptor(java.io.FileDescriptor,%20android.graphics.Rect,%20android.graphics.BitmapFactory.Options)>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : IsRect, T2 : IsBitmapFactory_Options] BitmapFactory::decode_file_descriptor_rect_options(
  fd : T0,
  out_padding : T1,
  opts : T2,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_file_descriptor_rect_options.borrow_args(
    3,
  )
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_padding.as_rect().as_jobject()
  args.set_obj(1, held1)
  let held2 = opts.as_bitmap_factory_options().as_jobject()
  args.set_obj(2, held2)
  let value = m_bitmap_factory__decode_file_descriptor_rect_options.invoke_static_obj(
    args,
  )
  m_bitmap_factory__decode_file_descriptor_rect_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_file_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeFile", b"(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode a file path into a bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeFile(java.lang.String,%20android.graphics.BitmapFactory.Options)>
pub fn[T : IsBitmapFactory_Options] BitmapFactory::decode_file_options(
  path_name : String,
  opts : T,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_file_options.borrow_args(2)
  args.set_string(0, path_name)
  let held1 = opts.as_bitmap_factory_options().as_jobject()
  args.set_obj(1, held1)
  let value = m_bitmap_factory__decode_file_options.invoke_static_obj(args)
  args.drop_locals()
  m_bitmap_factory__decode_file_options.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeResource", b"(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Synonym for `#decodeResource(Resources, int, android.graphics.BitmapFactory.Options)` with null Options.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeResource(android.content.res.Resources,%20int)>
pub fn[T : @AndroidContentRes.IsResources] BitmapFactory::decode_resource(
  res : T,
  id : Int32,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_resource.borrow_args(2)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_bitmap_factory__decode_resource.invoke_static_obj(args)
  m_bitmap_factory__decode_resource.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_resource_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeResource", b"(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Synonym for opening the given resource and calling `#decodeResourceStream`.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeResource(android.content.res.Resources,%20int,%20android.graphics.BitmapFactory.Options)>
pub fn[T0 : @AndroidContentRes.IsResources, T2 : IsBitmapFactory_Options] BitmapFactory::decode_resource_options(
  res : T0,
  id : Int32,
  opts : T2,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_resource_options.borrow_args(3)
  let held0 = res.as_resources().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let held2 = opts.as_bitmap_factory_options().as_jobject()
  args.set_obj(2, held2)
  let value = m_bitmap_factory__decode_resource_options.invoke_static_obj(args)
  m_bitmap_factory__decode_resource_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_resource_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeResourceStream", b"(Landroid/content/res/Resources;Landroid/util/TypedValue;Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode a new Bitmap from an InputStream.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeResourceStream(android.content.res.Resources,%20android.util.TypedValue,%20java.io.InputStream,%20android.graphics.Rect,%20android.graphics.BitmapFactory.Options)>
pub fn[
  T0 : @AndroidContentRes.IsResources,
  T1 : @AndroidUtil.IsTypedValue,
  T2 : @JavaIo.IsInputStream,
  T3 : IsRect,
  T4 : IsBitmapFactory_Options,
] BitmapFactory::decode_resource_stream(
  res : T0?,
  value : T1?,
  is_ : T2?,
  pad : T3?,
  opts : T4?,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_resource_stream.borrow_args(5)
  let held0 = match res {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_resources().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_typed_value().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match is_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match pad {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap_factory_options().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_bitmap_factory__decode_resource_stream.invoke_static_obj(args)
  m_bitmap_factory__decode_resource_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeStream", b"(Ljava/io/InputStream;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode an input stream into a bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] BitmapFactory::decode_stream(
  is_ : T,
) -> Bitmap? {
  let value = m_bitmap_factory__decode_stream.invoke_static_obj_obj(
    is_.as_input_stream().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__decode_stream_rect_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"decodeStream", b"(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;",
  true,
)

///|
/// Decode an input stream into a bitmap.
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#decodeStream(java.io.InputStream,%20android.graphics.Rect,%20android.graphics.BitmapFactory.Options)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : IsRect, T2 : IsBitmapFactory_Options] BitmapFactory::decode_stream_rect_options(
  is_ : T0?,
  out_padding : T1?,
  opts : T2?,
) -> Bitmap? {
  let args = m_bitmap_factory__decode_stream_rect_options.borrow_args(3)
  let held0 = match is_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_input_stream().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match out_padding {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap_factory_options().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_bitmap_factory__decode_stream_rect_options.invoke_static_obj(
    args,
  )
  m_bitmap_factory__decode_stream_rect_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Bitmap::from_jobject(obj))
  }
}

///|
let m_bitmap_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/BitmapFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/BitmapFactory#BitmapFactory()>
pub fn BitmapFactory::new() -> BitmapFactory {
  let made = m_bitmap_factory__new.invoke_new_0()
  match made {
    Some(obj) => BitmapFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BitmapFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BitmapFactory::cast(
  obj : T,
) -> BitmapFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
