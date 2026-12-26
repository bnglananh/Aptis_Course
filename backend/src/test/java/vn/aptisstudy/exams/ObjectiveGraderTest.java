package vn.aptisstudy.exams;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class ObjectiveGraderTest {
    private final ObjectiveGrader grader = new ObjectiveGrader(new ObjectMapper());

    @Test
    void gradesMcqOrderingMatchingAndFillBlankAccurately() {
        assertTrue(grader.grade("MCQ", "{\"optionKey\":\"B\"}", "{\"optionKey\":\"B\"}", false));
        assertFalse(grader.grade("MCQ", "{\"optionKey\":\"A\"}", "{\"optionKey\":\"B\"}", false));

        assertTrue(grader.grade("ORDERING", "{\"order\":[\"S2\",\"S4\",\"S1\",\"S3\"]}", "{\"order\":[\"S2\",\"S4\",\"S1\",\"S3\"]}", false));
        assertFalse(grader.grade("ORDERING", "{\"order\":[\"S1\",\"S2\",\"S3\",\"S4\"]}", "{\"order\":[\"S2\",\"S4\",\"S1\",\"S3\"]}", false));

        assertTrue(grader.grade("MATCHING", "{\"pairs\":{\"L1\":\"R2\",\"L2\":\"R1\"}}", "{\"pairs\":{\"L2\":\"R1\",\"L1\":\"R2\"}}", false));
        assertFalse(grader.grade("MATCHING", "{\"pairs\":{\"L1\":\"R1\",\"L2\":\"R2\"}}", "{\"pairs\":{\"L1\":\"R2\",\"L2\":\"R1\"}}", false));

        assertTrue(grader.grade("FILL_BLANK", "{\"text\":\"  Deadline \"}", "{\"accepted\":[\"deadline\"]}", false));
        assertFalse(grader.grade("FILL_BLANK", "{\"text\":\"Deadline\"}", "{\"accepted\":[\"deadline\"]}", true));
        assertFalse(grader.grade("WRITING", "{\"text\":\"anything\"}", "{\"text\":\"anything\"}", false));
    }
}
