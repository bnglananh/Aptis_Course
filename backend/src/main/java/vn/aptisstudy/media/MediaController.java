package vn.aptisstudy.media;

import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import vn.aptisstudy.auth.UserPrincipal;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/media")
public class MediaController {
    private final MediaStorageService storageService;

    public MediaController(MediaStorageService storageService) {
        this.storageService = storageService;
    }

    @GetMapping("/{assetId}/stream")
    public ResponseEntity<byte[]> streamOwnedAudio(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long assetId) {
        MediaAsset asset = storageService.getOwnedAsset(principal.getId(), assetId);
        byte[] bytes = storageService.loadOwnedAudioBytes(principal.getId(), assetId);
        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_TYPE, asset.getMimeType())
                .header(HttpHeaders.CACHE_CONTROL, "private, no-store")
                .body(bytes);
    }

    @DeleteMapping("/{assetId}")
    public ResponseEntity<Map<String, String>> deleteOwnedAudio(
            @AuthenticationPrincipal UserPrincipal principal,
            @PathVariable Long assetId) {
        storageService.deleteOwnedAudio(principal.getId(), assetId);
        return ResponseEntity.ok(Map.of("status", "deleted"));
    }
}
