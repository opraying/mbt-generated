///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl>
/// java: java.net.SocketImpl
pub struct SocketImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketImpl with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketImpl with fn from_jobject(obj) {
  SocketImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketImpl with fn static_class_name() {
  Some(b"java/net/SocketImpl")
}

///|
pub impl Eq for SocketImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketImpl with Eq::{equal, not_equal}

///|
pub extend SocketImpl with Hash::{hash_combine, hash}

///|
pub extend SocketImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketImpl with fn to_repr(self) {
  @debug.Repr::opaque_("SocketImpl", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SocketImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketImpl {
  fn as_socket_impl(Self) -> SocketImpl
}

///|
pub impl IsSocketImpl for SocketImpl with fn as_socket_impl(self) {
  self
}

///|
pub extend SocketImpl with IsSocketImpl::{as_socket_impl}

///|
pub impl @JavaLang.IsObject for SocketImpl with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketImpl with @JavaLang.IsObject::{as_object}

///|
pub impl IsSocketOptions for SocketImpl with fn as_socket_options(self) {
  SocketOptions::from_jobject(self.0)
}

///|
pub extend SocketImpl with IsSocketOptions::{as_socket_options}

///|
let f_socket_impl__address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/SocketImpl", b"address", b"Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#address>
pub fn SocketImpl::get_address(self : SocketImpl) -> InetAddress? {
  match f_socket_impl__address.get_obj(self.0) {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
pub fn SocketImpl::set_address(self : SocketImpl, value : InetAddress) -> Unit {
  f_socket_impl__address.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_socket_impl__fd : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/SocketImpl", b"fd", b"Ljava/io/FileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#fd>
pub fn SocketImpl::get_fd(self : SocketImpl) -> @JavaIo.FileDescriptor? {
  match f_socket_impl__fd.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
pub fn SocketImpl::set_fd(
  self : SocketImpl,
  value : @JavaIo.FileDescriptor,
) -> Unit {
  f_socket_impl__fd.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_socket_impl__localport : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/SocketImpl", b"localport", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#localport>
pub fn SocketImpl::get_localport(self : SocketImpl) -> Int32 {
  f_socket_impl__localport.get_i32(self.0)
}

///|
pub fn SocketImpl::set_localport(self : SocketImpl, value : Int32) -> Unit {
  f_socket_impl__localport.set_i32(self.0, value)
}

///|
let f_socket_impl__port : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/SocketImpl", b"port", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#port>
pub fn SocketImpl::get_port(self : SocketImpl) -> Int32 {
  f_socket_impl__port.get_i32(self.0)
}

///|
pub fn SocketImpl::set_port(self : SocketImpl, value : Int32) -> Unit {
  f_socket_impl__port.set_i32(self.0, value)
}

///|
let m_socket_impl__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"accept", b"(Ljava/net/SocketImpl;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#accept(java.net.SocketImpl)>
pub fn[T : IsSocketImpl] SocketImpl::accept(
  self : SocketImpl,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__accept.invoke_void_obj(
    self.0,
    arg0.as_socket_impl().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#available()>
pub fn SocketImpl::available(
  self : SocketImpl,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_socket_impl__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_socket_impl__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"bind", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#bind(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] SocketImpl::bind(
  self : SocketImpl,
  arg0 : T,
  arg1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__bind.invoke_void_obj_i32(
    self.0,
    arg0.as_inet_address().as_jobject(),
    arg1,
  )
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#close()>
pub fn SocketImpl::close(self : SocketImpl) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"connect", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#connect(java.lang.String,%20int)>
pub fn SocketImpl::connect(
  self : SocketImpl,
  arg0 : String,
  arg1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_socket_impl__connect.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  m_socket_impl__connect.invoke_void(self.0, args)
  args.drop_locals()
  m_socket_impl__connect.release_args()
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__connect_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"connect", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#connect(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] SocketImpl::connect_inet_address_int(
  self : SocketImpl,
  arg0 : T,
  arg1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__connect_inet_address_int.invoke_void_obj_i32(
    self.0,
    arg0.as_inet_address().as_jobject(),
    arg1,
  )
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__connect_socket_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"connect", b"(Ljava/net/SocketAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#connect(java.net.SocketAddress,%20int)>
pub fn[T : IsSocketAddress] SocketImpl::connect_socket_address_int(
  self : SocketImpl,
  arg0 : T,
  arg1 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__connect_socket_address_int.invoke_void_obj_i32(
    self.0,
    arg0.as_socket_address().as_jobject(),
    arg1,
  )
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"create", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#create(boolean)>
pub fn SocketImpl::create(
  self : SocketImpl,
  arg0 : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__create.invoke_void_bool(self.0, arg0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getFileDescriptor()>
pub fn SocketImpl::file_descriptor(
  self : SocketImpl,
) -> @JavaIo.FileDescriptor? {
  let value = m_socket_impl__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
let m_socket_impl__get_option_socket_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getOption", b"(Ljava/net/SocketOption;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] SocketImpl::get_option_socket_option(
  self : SocketImpl,
  name : SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_socket_impl__get_option_socket_option.invoke_obj_obj(
    self.0,
    name.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn SocketImpl::get_option_socket_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket_impl__inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getInetAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getInetAddress()>
pub fn SocketImpl::inet_address(self : SocketImpl) -> InetAddress? {
  let value = m_socket_impl__inet_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_socket_impl__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getInputStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getInputStream()>
pub fn SocketImpl::input_stream(
  self : SocketImpl,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_socket_impl__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_socket_impl__listen : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"listen", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#listen(int)>
pub fn SocketImpl::listen(
  self : SocketImpl,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__listen.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__local_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getLocalPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getLocalPort()>
pub fn SocketImpl::local_port(self : SocketImpl) -> Int32 {
  let value = m_socket_impl__local_port.invoke_i32_0(self.0)
  value
}

///|
let m_socket_impl__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#SocketImpl()>
pub fn SocketImpl::new() -> SocketImpl {
  let made = m_socket_impl__new.invoke_new_0()
  match made {
    Some(obj) => SocketImpl::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SocketImpl::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_socket_impl__output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getOutputStream", b"()Ljava/io/OutputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getOutputStream()>
pub fn SocketImpl::output_stream(
  self : SocketImpl,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  let value = m_socket_impl__output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.OutputStream::from_jobject(obj))
  }
}

///|
let m_socket_impl__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#getPort()>
pub fn SocketImpl::port(self : SocketImpl) -> Int32 {
  let value = m_socket_impl__port.invoke_i32_0(self.0)
  value
}

///|
let m_socket_impl__send_urgent_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"sendUrgentData", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#sendUrgentData(int)>
pub fn SocketImpl::send_urgent_data(
  self : SocketImpl,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__send_urgent_data.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__set_option_socket_option_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"setOption", b"(Ljava/net/SocketOption;Ljava/lang/Object;)V",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] SocketImpl::set_option_socket_option_object(
  self : SocketImpl,
  name : W,
  value : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_socket_impl__set_option_socket_option_object.invoke_void_obj_obj(
    self.0,
    name.as_socket_option().as_jobject(),
    value.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn SocketImpl::set_option_socket_option_object_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket_impl__set_performance_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"setPerformancePreferences", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#setPerformancePreferences(int,%20int,%20int)>
pub fn SocketImpl::set_performance_preferences(
  self : SocketImpl,
  connection_time : Int32,
  latency : Int32,
  bandwidth : Int32,
) -> Unit {
  let args = m_socket_impl__set_performance_preferences.borrow_args(3)
  args.set_i32(0, connection_time)
  args.set_i32(1, latency)
  args.set_i32(2, bandwidth)
  m_socket_impl__set_performance_preferences.invoke_void(self.0, args)
  m_socket_impl__set_performance_preferences.release_args()
}

///|
let m_socket_impl__shutdown_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"shutdownInput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#shutdownInput()>
pub fn SocketImpl::shutdown_input(
  self : SocketImpl,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__shutdown_input.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__shutdown_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"shutdownOutput", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#shutdownOutput()>
pub fn SocketImpl::shutdown_output(
  self : SocketImpl,
) -> Unit raise @JniRuntime.JniError {
  m_socket_impl__shutdown_output.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_socket_impl__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"supportedOptions", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#supportedOptions()>
pub fn SocketImpl::supported_options(
  self : SocketImpl,
) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_socket_impl__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn SocketImpl::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_socket_impl__supports_urgent_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"supportsUrgentData", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#supportsUrgentData()>
pub fn SocketImpl::supports_urgent_data(self : SocketImpl) -> Bool {
  let value = m_socket_impl__supports_urgent_data.invoke_bool_0(self.0)
  value
}

///|
let m_socket_impl__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketImpl", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketImpl#toString()>
pub fn SocketImpl::to_string_(self : SocketImpl) -> String? {
  let value = m_socket_impl__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketImpl::cast(obj : T) -> SocketImpl? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#setOption(int,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SocketImpl::set_option(
  self : SocketImpl,
  arg0 : Int32,
  arg1 : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket_options().set_option(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketOptions#getOption(int)>
pub fn SocketImpl::get_option(
  self : SocketImpl,
  arg0 : Int32,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_socket_options().get_option(arg0)
}
