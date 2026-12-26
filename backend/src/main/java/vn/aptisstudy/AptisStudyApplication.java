package vn.aptisstudy;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableAsync;

@SpringBootApplication
@EnableAsync
public class AptisStudyApplication {
    public static void main(String[] args) {
        SpringApplication.run(AptisStudyApplication.class, args);
    }
}
