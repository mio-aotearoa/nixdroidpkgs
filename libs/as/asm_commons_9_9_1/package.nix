{
  asm_9_9_1,
  asm_tree_9_9_1,
  asm_common,
}:
asm_common {
  artifactId = "asm-commons";
  version = "9.9.1";
  srcHash = "sha256-GW4bJLUfNf6bCckw4VmDDc3tixE6src5TYrDU3UtigA=";
  pomHash = "sha256-3vcPp9Oku3FmC8ZhUjMpV5pLwxzMlsQtOlw7n3amtkk=";
  useSourceTarget = true;
  classpath = [
    "${asm_9_9_1}/asm-9.9.1.jar"
    "${asm_tree_9_9_1}/asm-tree-9.9.1.jar"
  ];
}
