{
  fetchurl,
  java-hamcrest,
  jdk25_headless,
  junit_4,
  lib,
  stdenv,
}:

# Common builder for BouncyCastle OpenPGP support (bcpg-jdk18on).
# bcpg depends on bcprov and bcutil; the caller supplies matching derivations.
{
  version,
  srcHash,
  pomHash,
  bcprov,
  bcutil,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "bcpg-jdk18on";
  inherit version;

  src = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcpg-jdk18on/${finalAttrs.version}/bcpg-jdk18on-${finalAttrs.version}-sources.jar";
    hash = srcHash;
  };

  pom = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/bouncycastle/bcpg-jdk18on/${finalAttrs.version}/bcpg-jdk18on-${finalAttrs.version}.pom";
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
      -cp "${bcprov}/bcprov-jdk18on-${bcprov.version}.jar:${bcutil}/bcutil-jdk18on-${bcutil.version}.jar" \
      -d classes \
      @sources.txt

    while IFS= read -r path; do
      rel_path="$(realpath --relative-to="$tmp" "$path")"
      install -Dm644 "$path" "classes/$rel_path"
    done < <(find org META-INF -type f ! -name '*.java' 2>/dev/null | sort)

    (
      cd classes
      jar cf "$tmp/bcpg-jdk18on-${finalAttrs.version}.jar" .
    )

    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck

    mkdir -p test-classes
    cat > BcpgTest.java <<'EOF'
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.bouncycastle.openpgp.PGPPublicKey;

    public class BcpgTest {
        @Test
        public void testPublicKeyClass() {
            assertNotNull(PGPPublicKey.class);
        }
    }
    EOF

    testCp="$tmp/bcpg-jdk18on-${finalAttrs.version}.jar:${bcprov}/bcprov-jdk18on-${bcprov.version}.jar:${bcutil}/bcutil-jdk18on-${bcutil.version}.jar:${junit_4}/share/java/junit.jar:${java-hamcrest}/share/java/hamcrest-3.0.jar"
    javac --release 8 -cp "$testCp" -d test-classes BcpgTest.java
    java -cp "test-classes:$testCp" org.junit.runner.JUnitCore BcpgTest

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    install -Dm644 "$tmp/bcpg-jdk18on-${finalAttrs.version}.jar" "$out/bcpg-jdk18on-${finalAttrs.version}.jar"
    install -Dm644 "$pom" "$out/bcpg-jdk18on-${finalAttrs.version}.pom"

    runHook postInstall
  '';

  meta = with lib; {
    description = "BouncyCastle OpenPGP API for Java";
    homepage = "https://www.bouncycastle.org/";
    license = licenses.mit;
    platforms = platforms.unix;
  };
})
