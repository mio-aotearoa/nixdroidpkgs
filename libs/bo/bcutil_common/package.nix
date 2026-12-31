{
  fetchurl,
  java-hamcrest,
  jdk25_headless,
  junit_4,
  lib,
  stdenv,
}:

# Common builder for BouncyCastle utility library (bcutil-jdk18on).
# bcutil depends on bcprov; the caller must supply the matching bcprov derivation.
{
  version,
  srcHash,
  pomHash,
  bcprov,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "bcutil-jdk18on";
  inherit version;

  src = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcutil-jdk18on/${finalAttrs.version}/bcutil-jdk18on-${finalAttrs.version}-sources.jar";
    hash = srcHash;
  };

  pom = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcutil-jdk18on/${finalAttrs.version}/bcutil-jdk18on-${finalAttrs.version}.pom";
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

    mkdir -p classes
    find org -name '*.java' ! -name 'module-info.java' | sort > sources.txt
    javac --release 8 \
      -cp "${bcprov}/bcprov-jdk18on-${bcprov.version}.jar" \
      -d classes \
      @sources.txt

    while IFS= read -r path; do
      rel_path="$(realpath --relative-to="$tmp" "$path")"
      install -Dm644 "$path" "classes/$rel_path"
    done < <(find org META-INF -type f ! -name '*.java' 2>/dev/null | sort)

    (
      cd classes
      jar cf "$tmp/bcutil-jdk18on-${finalAttrs.version}.jar" .
    )

    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck

    mkdir -p test-classes
    cat > BcUtilTest.java <<'EOF'
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.bouncycastle.asn1.cmc.CMCFailInfo;

    public class BcUtilTest {
        @Test
        public void testCmcFailInfo() throws Exception {
            assertNotNull(CMCFailInfo.badMessageCheck);
            assertTrue(CMCFailInfo.badMessageCheck.toASN1Primitive().getEncoded().length > 0);
        }
    }
    EOF

    testCp="$tmp/bcutil-jdk18on-${finalAttrs.version}.jar:${bcprov}/bcprov-jdk18on-${bcprov.version}.jar:${junit_4}/share/java/junit.jar:${java-hamcrest}/share/java/hamcrest-3.0.jar"
    javac --release 8 -cp "$testCp" -d test-classes BcUtilTest.java
    java -cp "test-classes:$testCp" org.junit.runner.JUnitCore BcUtilTest

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    install -Dm644 "$tmp/bcutil-jdk18on-${finalAttrs.version}.jar" "$out/bcutil-jdk18on-${finalAttrs.version}.jar"
    install -Dm644 "$pom" "$out/bcutil-jdk18on-${finalAttrs.version}.pom"

    runHook postInstall
  '';

  meta = with lib; {
    description = "BouncyCastle utility classes for Java";
    homepage = "https://www.bouncycastle.org/";
    license = licenses.mit;
    platforms = platforms.unix;
  };
})
