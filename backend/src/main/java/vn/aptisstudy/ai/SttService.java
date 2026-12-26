package vn.aptisstudy.ai;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import vn.aptisstudy.config.AppProperties;

import java.time.Duration;
import java.util.Base64;
import java.util.List;
import java.util.Map;

@Service
public class SttService {
    private final AppProperties properties;
    private final ObjectMapper objectMapper;
    private final RestClient restClient;

    public SttService(AppProperties properties, ObjectMapper objectMapper) {
        this.properties = properties;
        this.objectMapper = objectMapper;
        SimpleClientHttpRequestFactory factory = new SimpleClientHttpRequestFactory();
        factory.setConnectTimeout(Duration.ofSeconds(15));
        factory.setReadTimeout(Duration.ofSeconds(60));
        this.restClient = RestClient.builder().requestFactory(factory).build();
    }

    public record SttResult(String transcript, String confidenceNote, int audioSeconds, String provider, String model) {}

    public SttResult transcribeAudio(byte[] audioBytes, String mimeType, Integer durationSeconds, String hintPrompt) {
        int seconds = durationSeconds != null && durationSeconds > 0 ? durationSeconds : Math.max(5, audioBytes.length / 8000);

        String sttProvider = properties.getStt().getProvider();
        String apiKey = (properties.getStt().getApiKey() != null && !properties.getStt().getApiKey().isBlank())
                ? properties.getStt().getApiKey()
                : properties.getAi().getApiKey();
        String effectiveProvider = ("gemini".equalsIgnoreCase(sttProvider) || ("gemini".equalsIgnoreCase(properties.getAi().getProvider()) && apiKey != null && !apiKey.isBlank()))
                ? "gemini"
                : sttProvider;
        String model = ("gemini".equalsIgnoreCase(effectiveProvider) && properties.getAi().getModel() != null && !properties.getAi().getModel().isBlank())
                ? properties.getAi().getModel()
                : properties.getStt().getModel();

        if ("gemini".equalsIgnoreCase(effectiveProvider) && apiKey != null && !apiKey.isBlank() && audioBytes != null && audioBytes.length > 0) {
            try {
                String cleanMime = (mimeType != null && !mimeType.isBlank()) ? mimeType.split(";")[0].trim() : "audio/webm";
                String base64Audio = Base64.getEncoder().encodeToString(audioBytes);
                String url = properties.getAi().getApiBaseUrl() + "/models/" + model + ":generateContent?key=" + apiKey;

                Map<String, Object> body = Map.of(
                        "contents", List.of(Map.of(
                                "parts", List.of(
                                        Map.of("text", "Transcribe the spoken English in this audio verbatim into plain text. Do not add commentary or timestamps. If the audio is silent or unintelligible, return '[Không nghe rõ giọng nói]'."),
                                        Map.of("inline_data", Map.of(
                                                "mime_type", cleanMime,
                                                "data", base64Audio
                                        ))
                                )
                        )),
                        "generationConfig", Map.of("temperature", 0.0)
                );

                String raw = restClient.post()
                        .uri(url)
                        .contentType(MediaType.APPLICATION_JSON)
                        .body(body)
                        .retrieve()
                        .body(String.class);

                JsonNode root = objectMapper.readTree(raw);
                String transcript = root.path("candidates").path(0).path("content").path("parts").path(0).path("text").asText("").trim();
                if (!transcript.isBlank()) {
                    return new SttResult(
                            transcript,
                            "Phiên âm tự động từ Gemini (" + model + "). Ở chế độ học, bạn có thể nghe lại audio và chỉnh sửa nếu máy nhận nhầm từ.",
                            seconds,
                            "gemini",
                            model
                    );
                }
            } catch (Exception ignored) {
                // Fall back gracefully if audio format/API fails so learner can still edit transcript manually
            }
        }

        String mockTranscript = "In my free time, I usually practice speaking English with my study group because it helps me feel more confident. For example, we met yesterday evening to discuss our weekly topics.";
        String note = "Bản chép mẫu cục bộ (mock STT hoặc chưa nhận dạng được âm thanh). Ở chế độ học, bạn có thể nghe lại audio và tự chỉnh sửa transcript trước khi gửi chấm AI.";
        return new SttResult(mockTranscript, note, seconds, "mock", properties.getStt().getModel());
    }
}
