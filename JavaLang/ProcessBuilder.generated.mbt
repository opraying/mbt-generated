///|
/// This class is used to create operating system processes.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder>
/// java: java.lang.ProcessBuilder
pub struct ProcessBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder with fn from_jobject(obj) {
  ProcessBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProcessBuilder with fn static_class_name() {
  Some(b"java/lang/ProcessBuilder")
}

///|
pub impl Eq for ProcessBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProcessBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProcessBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProcessBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProcessBuilder with Eq::{equal, not_equal}

///|
pub extend ProcessBuilder with Hash::{hash_combine, hash}

///|
pub extend ProcessBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for ProcessBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProcessBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProcessBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsProcessBuilder {
  fn as_process_builder(Self) -> ProcessBuilder
}

///|
pub impl IsProcessBuilder for ProcessBuilder with fn as_process_builder(self) {
  self
}

///|
pub extend ProcessBuilder with IsProcessBuilder::{as_process_builder}

///|
pub impl IsObject for ProcessBuilder with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ProcessBuilder with IsObject::{as_object}

///|
let m_process_builder__command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"command", b"()Ljava/util/List;", false,
)

///|
/// Returns this process builder's operating system program and arguments.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#command()>
pub fn ProcessBuilder::command(self : ProcessBuilder) -> @JniRuntime.JObject? {
  let value = m_process_builder__command.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process_builder__command_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"command", b"([Ljava/lang/String;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's operating system program and arguments.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#command(java.lang.String[])>
pub fn ProcessBuilder::command_array_string(
  self : ProcessBuilder,
  command : @JniRuntime.JObjectArray[JString],
) -> ProcessBuilder {
  let value = m_process_builder__command_array_string.invoke_obj_obj(
    self.0,
    command.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__command_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"command", b"(Ljava/util/List;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's operating system program and arguments.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Ljava/lang/ProcessBuilder;
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#command(java.util.List)>
pub fn ProcessBuilder::command_list(
  self : ProcessBuilder,
  command : @JniRuntime.JObject,
) -> ProcessBuilder {
  let value = m_process_builder__command_list.invoke_obj_obj(
    self.0,
    command.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__directory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"directory", b"()Ljava/io/File;", false,
)

///|
/// Returns this process builder's working directory.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#directory()>
pub fn ProcessBuilder::directory(self : ProcessBuilder) -> @JniRuntime.JObject? {
  let value = m_process_builder__directory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process_builder__directory_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"directory", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's working directory.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#directory(java.io.File)>
pub fn ProcessBuilder::directory_file(
  self : ProcessBuilder,
  directory : @JniRuntime.JObject,
) -> ProcessBuilder {
  let value = m_process_builder__directory_file.invoke_obj_obj(
    self.0,
    directory.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__environment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"environment", b"()Ljava/util/Map;", false,
)

///|
/// Returns a string map view of this process builder's environment.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#environment()>
pub fn ProcessBuilder::environment(
  self : ProcessBuilder,
) -> @JniRuntime.JObject? {
  let value = m_process_builder__environment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_process_builder__inherit_io : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"inheritIO", b"()Ljava/lang/ProcessBuilder;", false,
)

///|
/// Sets the source and destination for subprocess standard I/O to be the same as those of the current Java process.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#inheritIO()>
pub fn ProcessBuilder::inherit_io(self : ProcessBuilder) -> ProcessBuilder {
  let value = m_process_builder__inherit_io.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"<init>", b"(Ljava/util/List;)V", false,
)

///|
/// Constructs a process builder with the specified operating system program and arguments.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#ProcessBuilder(java.util.List)>
pub fn ProcessBuilder::new(command : @JniRuntime.JObject) -> ProcessBuilder {
  let made = m_process_builder__new.invoke_new_obj(command.as_jobject())
  match made {
    Some(obj) => ProcessBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_process_builder__new_array_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"<init>", b"([Ljava/lang/String;)V", false,
)

///|
/// Constructs a process builder with the specified operating system program and arguments.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#ProcessBuilder(java.lang.String[])>
pub fn ProcessBuilder::new_array_string(
  command : @JniRuntime.JObjectArray[JString],
) -> ProcessBuilder {
  let made = m_process_builder__new_array_string.invoke_new_obj(
    command.as_jobject(),
  )
  match made {
    Some(obj) => ProcessBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_process_builder__redirect_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectError", b"()Ljava/lang/ProcessBuilder$Redirect;",
  false,
)

///|
/// Returns this process builder's standard error destination.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectError()>
pub fn ProcessBuilder::redirect_error(
  self : ProcessBuilder,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder__redirect_error.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder__redirect_error_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectError", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard error destination to a file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectError(java.io.File)>
pub fn ProcessBuilder::redirect_error_file(
  self : ProcessBuilder,
  file : @JniRuntime.JObject,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_error_file.invoke_obj_obj(
    self.0,
    file.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_error_redirect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectError", b"(Ljava/lang/ProcessBuilder$Redirect;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard error destination.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectError(java.lang.ProcessBuilder.Redirect)>
pub fn[T : IsProcessBuilder_Redirect] ProcessBuilder::redirect_error_redirect(
  self : ProcessBuilder,
  destination : T,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_error_redirect.invoke_obj_obj(
    self.0,
    destination.as_process_builder_redirect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_error_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectErrorStream", b"()Z", false,
)

///|
/// Tells whether this process builder merges standard error and standard output.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectErrorStream()>
pub fn ProcessBuilder::redirect_error_stream(self : ProcessBuilder) -> Bool {
  let value = m_process_builder__redirect_error_stream.invoke_bool_0(self.0)
  value
}

///|
let m_process_builder__redirect_error_stream_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectErrorStream", b"(Z)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's `redirectErrorStream` property.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectErrorStream(boolean)>
pub fn ProcessBuilder::redirect_error_stream_bool(
  self : ProcessBuilder,
  redirect_error_stream : Bool,
) -> ProcessBuilder {
  let args = m_process_builder__redirect_error_stream_bool.borrow_args(1)
  args.set_bool(0, redirect_error_stream)
  let value = m_process_builder__redirect_error_stream_bool.invoke_obj(
    self.0,
    args,
  )
  m_process_builder__redirect_error_stream_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectInput", b"()Ljava/lang/ProcessBuilder$Redirect;",
  false,
)

///|
/// Returns this process builder's standard input source.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectInput()>
pub fn ProcessBuilder::redirect_input(
  self : ProcessBuilder,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder__redirect_input.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder__redirect_input_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectInput", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard input source to a file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectInput(java.io.File)>
pub fn ProcessBuilder::redirect_input_file(
  self : ProcessBuilder,
  file : @JniRuntime.JObject,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_input_file.invoke_obj_obj(
    self.0,
    file.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_input_redirect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectInput", b"(Ljava/lang/ProcessBuilder$Redirect;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard input source.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectInput(java.lang.ProcessBuilder.Redirect)>
pub fn[T : IsProcessBuilder_Redirect] ProcessBuilder::redirect_input_redirect(
  self : ProcessBuilder,
  source : T,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_input_redirect.invoke_obj_obj(
    self.0,
    source.as_process_builder_redirect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectOutput", b"()Ljava/lang/ProcessBuilder$Redirect;",
  false,
)

///|
/// Returns this process builder's standard output destination.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectOutput()>
pub fn ProcessBuilder::redirect_output(
  self : ProcessBuilder,
) -> ProcessBuilder_Redirect? {
  let value = m_process_builder__redirect_output.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProcessBuilder_Redirect::from_jobject(obj))
  }
}

///|
let m_process_builder__redirect_output_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectOutput", b"(Ljava/io/File;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard output destination to a file.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectOutput(java.io.File)>
pub fn ProcessBuilder::redirect_output_file(
  self : ProcessBuilder,
  file : @JniRuntime.JObject,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_output_file.invoke_obj_obj(
    self.0,
    file.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__redirect_output_redirect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"redirectOutput", b"(Ljava/lang/ProcessBuilder$Redirect;)Ljava/lang/ProcessBuilder;",
  false,
)

///|
/// Sets this process builder's standard output destination.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#redirectOutput(java.lang.ProcessBuilder.Redirect)>
pub fn[T : IsProcessBuilder_Redirect] ProcessBuilder::redirect_output_redirect(
  self : ProcessBuilder,
  destination : T,
) -> ProcessBuilder {
  let value = m_process_builder__redirect_output_redirect.invoke_obj_obj(
    self.0,
    destination.as_process_builder_redirect().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProcessBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProcessBuilder::from_jobject(obj)
  }
}

///|
let m_process_builder__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ProcessBuilder", b"start", b"()Ljava/lang/Process;", false,
)

///|
/// Starts a new process using the attributes of this process builder.
/// Docs: <https://developer.android.com/reference/java/lang/ProcessBuilder#start()>
pub fn ProcessBuilder::start(
  self : ProcessBuilder,
) -> Process? raise @JniRuntime.JniError {
  let value = m_process_builder__start.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Process::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProcessBuilder::cast(
  obj : T,
) -> ProcessBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}
