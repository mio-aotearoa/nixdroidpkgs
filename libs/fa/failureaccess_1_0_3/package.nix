{
  fetchFromGitHub,
  java-hamcrest,
  jdk25_headless,
  junit_4,
  lib,
  stdenv,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "failureaccess";
  version = "1.0.3";

  src = fetchFromGitHub {
    owner = "google";
    repo = "guava";
    tag = "failureaccess-v${finalAttrs.version}";
    hash = "sha256-9737t4zyHLjUzeInPsXLztSY9+8dSsloJZ5xgA8lI8o=";
  };

  parentSrc = fetchFromGitHub {
    owner = "google";
    repo = "guava";
    tag = "v26.0";
    hash = "sha256-Y7Crkd32PyYCy/GAOJB5KaS/qBsV005paLoWuAB48+M=";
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
    mkdir -p classes
    find "${finalAttrs.src}/futures/failureaccess/src" -name '*.java' ! -name 'module-info.java' > sources.txt
    javac --release 8 -d classes @sources.txt
    (
      cd classes
      jar cf "$tmp/failureaccess-${finalAttrs.version}.jar" .
    )

    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck

    mkdir -p test-classes
    cat > FailureAccessTest.java <<'EOF'
    import org.junit.Test;
    import static org.junit.Assert.*;
    import com.google.common.util.concurrent.internal.InternalFutureFailureAccess;
    import com.google.common.util.concurrent.internal.InternalFutures;

    public class FailureAccessTest {
        @Test
        public void testFastPathFailure() {
            final Throwable failure = new RuntimeException("boom");
            InternalFutureFailureAccess future = new InternalFutureFailureAccess() {
                @Override
                protected Throwable tryInternalFastPathGetFailure() {
                    return failure;
                }
            };
            assertSame(failure, InternalFutures.tryInternalFastPathGetFailure(future));
        }
    }
    EOF

    testCp="$tmp/failureaccess-${finalAttrs.version}.jar:${junit_4}/share/java/junit.jar:${java-hamcrest}/share/java/hamcrest-3.0.jar"
    javac --release 8 -cp "$testCp" -d test-classes FailureAccessTest.java
    java -cp "test-classes:$testCp" org.junit.runner.JUnitCore FailureAccessTest

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out"
    install -Dm644 "$tmp/failureaccess-${finalAttrs.version}.jar" "$out/failureaccess-${finalAttrs.version}.jar"
    install -Dm644 "${finalAttrs.src}/futures/failureaccess/pom.xml" "$out/failureaccess-${finalAttrs.version}.pom"
    install -Dm644 "${finalAttrs.parentSrc}/android/pom.xml" "$out/guava-parent-26.0-android.pom"

    runHook postInstall
  '';

  meta = with lib; {
    description = "Guava internal future failure access helper";
    homepage = "https://github.com/google/guava";
    license = licenses.asl20;
    platforms = platforms.unix;
  };
})
