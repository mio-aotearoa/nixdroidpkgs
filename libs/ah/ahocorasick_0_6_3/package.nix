{ maven_source_jar_common }:
maven_source_jar_common {
  groupId = "org.ahocorasick";
  artifactId = "ahocorasick";
  version = "0.6.3";
  srcHash = "sha256-s923T5n82ilw4usp6x1D9htouWjaO/CpchOG2x6r4jg=";
  pomHash = "sha256-JLWfVbhPI/UaMU/2WVY9NKV6w5mmKdtuTu+rzSrm4VY=";
  testClass = "AhoCorasickTest";
  testSource = ''
    import org.junit.Test;
    import static org.junit.Assert.*;
    import org.ahocorasick.trie.Trie;

    public class AhoCorasickTest {
        @Test
        public void testTrieMatch() {
            Trie trie = Trie.builder().addKeyword("he").build();
            assertTrue(trie.containsMatch("ushers"));
        }
    }
  '';
}
