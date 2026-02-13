
package runner;
import com.intuit.karate.junit5.Karate;
public class PostsRunner {
    @Karate.Test
    Karate testPosts() {
        return Karate.run("classpath:features/posts");
    }
}
