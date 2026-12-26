package vn.aptisstudy.exams;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.stereotype.Component;

import java.util.*;

@Component
public class ObjectiveGrader {
    private final ObjectMapper objectMapper;

    public ObjectiveGrader(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
    }

    public boolean isObjectiveType(String questionType) {
        return List.of("MCQ", "ORDERING", "MATCHING", "FILL_BLANK").contains(questionType);
    }

    /**
     * Grades an objective question strictly by rule-based comparison against the snapshot answer key.
     * Never auto-grades free-text (WRITING/SPEAKING).
     */
    public boolean grade(String questionType, String answerPayloadJson, String correctPayloadJson, boolean caseSensitive) {
        if (answerPayloadJson == null || answerPayloadJson.isBlank() || correctPayloadJson == null || correctPayloadJson.isBlank()) {
            return false;
        }
        try {
            JsonNode ans = objectMapper.readTree(answerPayloadJson);
            JsonNode key = objectMapper.readTree(correctPayloadJson);

            return switch (questionType) {
                case "MCQ" -> {
                    String given = ans.path("optionKey").asText("").trim();
                    String expected = key.path("optionKey").asText("").trim();
                    yield !expected.isEmpty() && given.equalsIgnoreCase(expected);
                }
                case "ORDERING" -> {
                    List<String> given = toStringList(ans.path("order"));
                    List<String> expected = toStringList(key.path("order"));
                    yield !expected.isEmpty() && given.equals(expected);
                }
                case "MATCHING" -> {
                    Map<String, String> given = toStringMap(ans.path("pairs"));
                    Map<String, String> expected = toStringMap(key.path("pairs"));
                    yield !expected.isEmpty() && given.equals(expected);
                }
                case "FILL_BLANK" -> {
                    String given = normalizeSpaces(ans.path("text").asText(""));
                    if (given.isEmpty()) yield false;
                    JsonNode accepted = key.path("accepted");
                    if (!accepted.isArray() || accepted.isEmpty()) yield false;
                    boolean match = false;
                    for (JsonNode item : accepted) {
                        String exp = normalizeSpaces(item.asText(""));
                        if (caseSensitive ? given.equals(exp) : given.equalsIgnoreCase(exp)) {
                            match = true;
                            break;
                        }
                    }
                    yield match;
                }
                default -> false;
            };
        } catch (Exception e) {
            return false;
        }
    }

    private List<String> toStringList(JsonNode node) {
        if (node == null || !node.isArray()) return List.of();
        List<String> list = new ArrayList<>();
        for (JsonNode el : node) {
            list.add(el.asText("").trim());
        }
        return list;
    }

    private Map<String, String> toStringMap(JsonNode node) {
        if (node == null || !node.isObject()) return Map.of();
        Map<String, String> map = new HashMap<>();
        Iterator<Map.Entry<String, JsonNode>> fields = node.fields();
        while (fields.hasNext()) {
            Map.Entry<String, JsonNode> entry = fields.next();
            map.put(entry.getKey().trim(), entry.getValue().asText("").trim());
        }
        return map;
    }

    private String normalizeSpaces(String s) {
        return s == null ? "" : s.trim().replaceAll("\\s+", " ");
    }
}
