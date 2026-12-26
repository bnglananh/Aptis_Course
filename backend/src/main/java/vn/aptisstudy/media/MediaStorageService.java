package vn.aptisstudy.media;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;
import vn.aptisstudy.common.ApiException;
import vn.aptisstudy.common.AuditService;
import vn.aptisstudy.config.AppProperties;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Set;
import java.util.UUID;

@Service
public class MediaStorageService {
    private static final Set<String> ALLOWED_AUDIO_MIMES = Set.of(
            "audio/webm", "audio/ogg", "audio/mpeg", "audio/mp3", "audio/wav", "audio/x-wav", "audio/mp4", "audio/aac", "video/webm"
    );

    private final MediaAssetRepository assetRepository;
    private final AppProperties properties;
    private final AuditService auditService;

    public MediaStorageService(MediaAssetRepository assetRepository,
                               AppProperties properties,
                               AuditService auditService) {
        this.assetRepository = assetRepository;
        this.properties = properties;
        this.auditService = auditService;
    }

    @Transactional
    public MediaAsset storePrivateAudio(Long ownerUserId, MultipartFile file, Integer durationSeconds) {
        if (file == null || file.isEmpty()) {
            throw ApiException.badRequest("EMPTY_AUDIO", "Tệp ghi âm trống.");
        }
        long maxBytes = properties.getStorage().getMaxAudioSizeBytes();
        if (file.getSize() > maxBytes) {
            throw ApiException.badRequest("AUDIO_TOO_LARGE",
                    "Tệp âm thanh vượt quá giới hạn " + (maxBytes / (1024 * 1024)) + " MB.");
        }
        String contentType = file.getContentType() != null ? file.getContentType().toLowerCase().split(";")[0].trim() : "";
        if (!ALLOWED_AUDIO_MIMES.contains(contentType)) {
            throw ApiException.badRequest("UNSUPPORTED_AUDIO_TYPE",
                    "Định dạng âm thanh không được hỗ trợ (" + contentType + ").");
        }

        String objectKey = "private/users/" + ownerUserId + "/speaking/" + UUID.randomUUID() + ".audio";
        try {
            Path root = Paths.get(properties.getStorage().getLocalDir()).toAbsolutePath().normalize();
            Path target = root.resolve(objectKey).normalize();
            if (!target.startsWith(root)) {
                throw ApiException.badRequest("INVALID_PATH", "Đường dẫn lưu trữ không hợp lệ.");
            }
            Files.createDirectories(target.getParent());
            Files.write(target, file.getBytes());
        } catch (IOException e) {
            throw ApiException.badRequest("STORAGE_ERROR", "Không thể lưu tệp âm thanh.");
        }

        MediaAsset asset = new MediaAsset();
        asset.setOwnerUserId(ownerUserId);
        asset.setObjectKey(objectKey);
        asset.setOriginalFilename(file.getOriginalFilename() != null ? file.getOriginalFilename() : "recording.webm");
        asset.setMimeType(contentType);
        asset.setSizeBytes(file.getSize());
        asset.setDurationSeconds(durationSeconds);
        asset.setAssetScope("SPEAKING_RECORDING");
        asset.setStatus("ACTIVE");
        asset.setExpiresAt(Instant.now().plus(properties.getStorage().getRetentionDays(), ChronoUnit.DAYS));
        asset.setUpdatedAt(Instant.now());

        MediaAsset saved = assetRepository.save(asset);
        auditService.record(ownerUserId, "UPLOAD_AUDIO", "MEDIA_ASSET", String.valueOf(saved.getId()), null);
        return saved;
    }

    @Transactional(readOnly = true)
    public byte[] loadOwnedAudioBytes(Long ownerUserId, Long assetId) {
        MediaAsset asset = assetRepository.findByIdAndOwnerUserId(assetId, ownerUserId)
                .filter(a -> "ACTIVE".equals(a.getStatus()))
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy tệp âm thanh hoặc bạn không có quyền truy cập."));
        try {
            Path root = Paths.get(properties.getStorage().getLocalDir()).toAbsolutePath().normalize();
            Path target = root.resolve(asset.getObjectKey()).normalize();
            if (!Files.exists(target)) {
                throw ApiException.notFound("Tệp âm thanh không còn tồn tại trong kho lưu trữ.");
            }
            return Files.readAllBytes(target);
        } catch (IOException e) {
            throw ApiException.badRequest("STORAGE_READ_ERROR", "Không thể đọc tệp âm thanh.");
        }
    }

    @Transactional(readOnly = true)
    public MediaAsset getOwnedAsset(Long ownerUserId, Long assetId) {
        return assetRepository.findByIdAndOwnerUserId(assetId, ownerUserId)
                .filter(a -> "ACTIVE".equals(a.getStatus()))
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy tệp âm thanh hoặc bạn không có quyền truy cập."));
    }

    @Transactional
    public void deleteOwnedAudio(Long ownerUserId, Long assetId) {
        MediaAsset asset = assetRepository.findByIdAndOwnerUserId(assetId, ownerUserId)
                .orElseThrow(() -> ApiException.forbidden("Không tìm thấy tệp âm thanh hoặc bạn không có quyền xóa."));
        try {
            Path root = Paths.get(properties.getStorage().getLocalDir()).toAbsolutePath().normalize();
            Path target = root.resolve(asset.getObjectKey()).normalize();
            Files.deleteIfExists(target);
        } catch (IOException ignored) {
            // Continue marking deleted in DB
        }
        asset.setStatus("DELETED");
        asset.setUpdatedAt(Instant.now());
        assetRepository.save(asset);
        auditService.record(ownerUserId, "DELETE_AUDIO", "MEDIA_ASSET", String.valueOf(assetId), null);
    }
}
