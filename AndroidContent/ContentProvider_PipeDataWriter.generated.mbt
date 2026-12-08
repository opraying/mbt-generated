///|
/// Interface to write a stream of data to a pipe.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider.PipeDataWriter>
/// java: android.content.ContentProvider$PipeDataWriter
pub struct ContentProvider_PipeDataWriter[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ContentProvider_PipeDataWriter[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ContentProvider_PipeDataWriter[T] with fn from_jobject(
  obj,
) {
  ContentProvider_PipeDataWriter(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ContentProvider_PipeDataWriter[T] with fn static_class_name() {
  Some(b"android/content/ContentProvider$PipeDataWriter")
}

///|
pub impl[T] Eq for ContentProvider_PipeDataWriter[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ContentProvider_PipeDataWriter[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ContentProvider_PipeDataWriter[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProvider_PipeDataWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProvider_PipeDataWriter with Eq::{equal, not_equal}

///|
pub extend ContentProvider_PipeDataWriter with Hash::{hash_combine, hash}

///|
pub extend ContentProvider_PipeDataWriter with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ContentProvider_PipeDataWriter[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ContentProvider_PipeDataWriter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProvider_PipeDataWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProvider_PipeDataWriter {
  fn as_content_provider_pipe_data_writer(Self) -> ContentProvider_PipeDataWriter[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsContentProvider_PipeDataWriter for ContentProvider_PipeDataWriter[
  T,
] with fn as_content_provider_pipe_data_writer(self) {
  ContentProvider_PipeDataWriter::from_jobject(self.0)
}

///|
pub extend ContentProvider_PipeDataWriter with IsContentProvider_PipeDataWriter::{
  as_content_provider_pipe_data_writer,
}

///|
pub impl[T] @JavaLang.IsObject for ContentProvider_PipeDataWriter[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProvider_PipeDataWriter with @JavaLang.IsObject::{as_object}

///|
let m_content_provider_pipe_data_writer__write_data_to_pipe : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProvider$PipeDataWriter", b"writeDataToPipe", b"(Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/Object;)V",
  false,
)

///|
/// Called from a background thread to stream data out to a pipe.
/// signature: (Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;TT;)V
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider.PipeDataWriter#writeDataToPipe(android.os.ParcelFileDescriptor,%20android.net.Uri,%20java.lang.String,%20android.os.Bundle,%20java.lang.Object)>
pub fn[
  T : @JniRuntime.JavaObject,
  T0 : @AndroidOs.IsParcelFileDescriptor,
  T1 : @AndroidNet.IsUri,
  T3 : @AndroidOs.IsBundle,
] ContentProvider_PipeDataWriter::write_data_to_pipe(
  self : ContentProvider_PipeDataWriter[T],
  output_ : T0,
  uri : T1,
  mime_type : String,
  opts : T3?,
  args_ : T?,
) -> Unit {
  let args = m_content_provider_pipe_data_writer__write_data_to_pipe.borrow_args(
    5,
  )
  let held0 = output_.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, mime_type)
  let held3 = match opts {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(4, held4)
  m_content_provider_pipe_data_writer__write_data_to_pipe.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_content_provider_pipe_data_writer__write_data_to_pipe.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ContentProvider_PipeDataWriter::cast(
  obj : W,
) -> ContentProvider_PipeDataWriter[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.content.ContentProvider$PipeDataWriter.writeDataToPipe`.
pub fn[T : @JniRuntime.JavaObject] ContentProvider_PipeDataWriter::implement(
  write_data_to_pipe : (
    @AndroidOs.ParcelFileDescriptor,
    @AndroidNet.Uri,
    String,
    @AndroidOs.Bundle?,
    T?,
  ) -> Unit raise?,
) -> ContentProvider_PipeDataWriter[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/content/ContentProvider$PipeDataWriter"],
    (__sig, __args) => {
      if __sig ==
        "writeDataToPipe(Landroid/os/ParcelFileDescriptor;Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/Object;)V" &&
        __args.length() >= 5 {
        let __a0 : @AndroidOs.ParcelFileDescriptor = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidOs.ParcelFileDescriptor::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => @AndroidOs.ParcelFileDescriptor::from_jobject(obj)
        }
        let __a1 : @AndroidNet.Uri = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidNet.Uri::from_jobject(obj)
        }
        let __a2 : String = match __args[2] {
          None => {
            @JniRuntime.abort_null()
            ""
          }
          Some(obj) => obj.as_string()
        }
        let __a3 : @AndroidOs.Bundle? = match __args[3] {
          None => None
          Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
        }
        let __a4 : T? = match __args[4] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
        }
        write_data_to_pipe(__a0, __a1, __a2, __a3, __a4)
        None
      } else {
        None
      }
    },
  )
  ContentProvider_PipeDataWriter::from_jobject(__proxy)
}
