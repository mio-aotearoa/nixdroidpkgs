{
  fetchurl,
  java-hamcrest,
  jdk25_headless,
  junit_4,
  lib,
  stdenv,
}:

# Common builder for BouncyCastle provider (bcprov-jdk18on).
# bcprov is a self-contained pure-Java library; it ships resource files
# (service descriptors, property files) alongside its Java sources, so we copy
# those into the class output before packaging the jar.
{
  version,
  srcHash,
  pomHash,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "bcprov-jdk18on";
  inherit version;

  src = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcprov-jdk18on/${finalAttrs.version}/bcprov-jdk18on-${finalAttrs.version}-sources.jar";
    hash = srcHash;
  };

  pom = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcprov-jdk18on/${finalAttrs.version}/bcprov-jdk18on-${finalAttrs.version}.pom";
    hash = pomHash;
  };

  nativeBuildInputs = [ jdk25_headless ];
  nativeCheckInputs = [
    junit_4
    java-hamcrest
  ];

  dontConfigure = true;
  dontUnpack = true;

  buildPhase = ''
    runHook preBuild

    tmp="$(mktemp -d)"
    cd "$tmp"
    jar xf "$src"

    # Compile main sources (skip module-info.java which requires --release 9+)
    mkdir -p classes
    find org -name '*.java' ! -name 'module-info.java' | sort > sources.txt
    javac --release 8 -d classes @sources.txt

    # Copy non-Java resources (property files, service descriptors, …)
    while IFS= read -r path; do
      rel_path="$(realpath --relative-to="$tmp" "$path")"
      install -Dm644 "$path" "classes/$rel_path"
    done < <(find org META-INF -type f ! -name '*.java' 2>/dev/null | sort)

    (
      cd classes
      jar cf "$tmp/bcprov-jdk18on-${finalAttrs.version}.jar" .
    )

    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck

    mkdir -p test-classes
    cat > BcProvTest.java <<'EOF'
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.bouncycastle.jce.provider.BouncyCastleProvider;

    public class BcProvTest {
        @Test
        public void testProviderName() {
            BouncyCastleProvider provider = new BouncyCastleProvider();
            assertEquals("BC", provider.getName());
        }
    }
    EOF

    testCp="$tmp/bcprov-jdk18on-${finalAttrs.version}.jar:${junit_4}/share/java/junit.jar:${java-hamcrest}/share/java/hamcrest-3.0.jar"
    javac --release 8 -cp "$testCp" -d test-classes BcProvTest.java
    java -cp "test-classes:$testCp" org.junit.runner.JUnitCore BcProvTest

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    install -Dm644 "$tmp/bcprov-jdk18on-${finalAttrs.version}.jar" "$out/bcprov-jdk18on-${finalAttrs.version}.jar"
    install -Dm644 "$pom" "$out/bcprov-jdk18on-${finalAttrs.version}.pom"

    runHook postInstall
  '';

  meta = with lib; {
    description = "BouncyCastle Java cryptography provider";
    homepage = "https://www.bouncycastle.org/";
    license = licenses.mit;
    platforms = platforms.unix;
  };
})
