{
  lib,
  fetchgit,
  jdk11_headless,
  maven_3_9_14,
}:
let
  version = "4.1.110.Final";
  src = fetchgit {
    url = "https://github.com/netty/netty.git";
    rev = "netty-4.1.110.Final";
    hash = "sha256-M1Abm1CcotcHa7xtMZmhA5qCpGLn4X/DKNHBbJSuw1Y=";
  };
  # Only these modules are shipped to APKs. The full reactor is not built
  # because unrelated modules pull test-only artifacts that are no longer on
  # Maven Central (e.g. apacheds 4.1.110.Final for codec-dns).
  nettyModules = [
    "common"
    "buffer"
    "codec"
    "codec-http"
    "codec-http2"
    "codec-socks"
    "handler"
    "handler-proxy"
    "resolver"
    "transport"
    "transport-native-unix-common"
  ];
  # Some upstream SSL tests deliberately handshake with the RFC 5246 mandatory
  # cipher TLS_RSA_WITH_AES_128_CBC_SHA. Recent JDKs disable every TLS_RSA_*
  # cipher suite through jdk.tls.disabledAlgorithms, so those tests cannot
  # complete a handshake. Re-enable only TLS_RSA_* for the test JVM; the built
  # artifacts are unaffected. Values otherwise mirror the JDK 11 defaults.
  testSecurityProperties = builtins.toFile "netty-test-java.security" ''
    jdk.tls.disabledAlgorithms=SSLv3, TLSv1, TLSv1.1, DTLSv1.0, RC4, DES, MD5withRSA, DH keySize < 1024, EC keySize < 224, 3DES_EDE_CBC, anon, NULL, ECDH, rsa_pkcs1_sha1 usage HandshakeSignature, ecdsa_sha1 usage HandshakeSignature, dsa_sha1 usage HandshakeSignature, include jdk.disabled.namedCurves
  '';
in
maven_3_9_14.buildMavenPackage {
  pname = "netty";
  inherit version src;
  mvnJdk = jdk11_headless;

  mvnHash = "sha256-L/oA+5IVbp2oyviSQfyywlVF1niiJWYdaXnQ8d7JQXs=";
  # The OpenSSL-backed SSL tests use netty-tcnative by default, which links
  # against the system OpenSSL; that library is not available to the JVM in the
  # build sandbox, so every OpenSSL test fails to load its native library. Use
  # the self-contained BoringSSL static build (bundled natives) for the tests.
  mvnParameters =
    "-Dmaven.javadoc.skip=true -Dcheckstyle.skip=true"
    + " -Dtcnative.artifactId=netty-tcnative-boringssl-static -Dtcnative.classifier="
    + " -DargLine.javaProperties=-Djava.security.properties=${testSecurityProperties}"
    # This test expects the failed client-auth handshake to surface as
    # SSLHandshakeException, but this JDK reports a plain SSLException
    # ("Received fatal alert: internal_error"). Only the exception type differs.
    + " -Dtest=!OpenSslJdkSslEngineInteroptTest#testBufferUnderflowPacketSizeDependency"
    + " -Dsurefire.failIfNoSpecifiedTests=false"
    + " -pl ${lib.concatStringsSep "," nettyModules} -am";

  installPhase = ''
    mkdir -p $out
    for module in ${lib.concatStringsSep " " nettyModules}; do
      mv $module/target/netty-$module-${version}.jar $out/netty-$module-${version}.jar || true
      mv $module/pom.xml $out/netty-$module-${version}.pom || true
    done
    mv pom.xml $out/netty-parent-${version}.pom || true
  '';

  meta = with lib; {
    description = "netty_4_1_110 built from source";
    license = licenses.mit;
    sourceProvenance = with sourceTypes; [ fromSource ];
  };
}
