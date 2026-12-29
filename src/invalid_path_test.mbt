///|
#panic
test "Ambiguous path" {
  let path = try! @path.Path::parse("file.txt")
  inspect(path, content="file.txt")
}

///|
#panic
test "verbatim can not use in relative path" {
  let path = try! @path.Path::parse("\\\\?\\\\file")
  inspect(path, content="\\\\?\\file")
  let path = try! @path.Path::parse("\\\\?\\\\file.txt")
  inspect(path, content="\\\\?\\file.txt")
  let path = try! @path.Path::parse("\\\\?\\\\folder\\")
  inspect(path, content="\\\\?\\folder\\")
  let path = try! @path.Path::parse("\\\\?\\\\folder")
  inspect(path, content="\\\\?\\folder")
}
