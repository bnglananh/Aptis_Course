package vn.aptisstudy.common;

import org.springframework.stereotype.Service;

@Service
public class AuditService {
    private final AuditEventRepository repository;

    public AuditService(AuditEventRepository repository) {
        this.repository = repository;
    }

    public void record(Long actorUserId, String action, String entityType, String entityId, String metadataJson) {
        repository.save(new AuditEvent(actorUserId, action, entityType, entityId, metadataJson));
    }
}
