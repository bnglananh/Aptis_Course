package vn.aptisstudy.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;

@Configuration
@ConfigurationProperties(prefix = "app")
public class AppProperties {
    private Security security = new Security();
    private Seed seed = new Seed();
    private Storage storage = new Storage();
    private Ai ai = new Ai();
    private Stt stt = new Stt();

    public Security getSecurity() { return security; }
    public void setSecurity(Security security) { this.security = security; }
    public Seed getSeed() { return seed; }
    public void setSeed(Seed seed) { this.seed = seed; }
    public Storage getStorage() { return storage; }
    public void setStorage(Storage storage) { this.storage = storage; }
    public Ai getAi() { return ai; }
    public void setAi(Ai ai) { this.ai = ai; }
    public Stt getStt() { return stt; }
    public void setStt(Stt stt) { this.stt = stt; }

    public static class Security {
        private String jwtSecret;
        private long jwtExpirationMs = 86400000L;
        private String corsAllowedOrigins = "http://localhost:4200";

        public String getJwtSecret() { return jwtSecret; }
        public void setJwtSecret(String jwtSecret) { this.jwtSecret = jwtSecret; }
        public long getJwtExpirationMs() { return jwtExpirationMs; }
        public void setJwtExpirationMs(long jwtExpirationMs) { this.jwtExpirationMs = jwtExpirationMs; }
        public String getCorsAllowedOrigins() { return corsAllowedOrigins; }
        public void setCorsAllowedOrigins(String corsAllowedOrigins) { this.corsAllowedOrigins = corsAllowedOrigins; }
    }

    public static class Seed {
        private boolean demoEnabled = false;
        private String adminPassword;
        private String learnerPassword;

        public boolean isDemoEnabled() { return demoEnabled; }
        public void setDemoEnabled(boolean demoEnabled) { this.demoEnabled = demoEnabled; }
        public String getAdminPassword() { return adminPassword; }
        public void setAdminPassword(String adminPassword) { this.adminPassword = adminPassword; }
        public String getLearnerPassword() { return learnerPassword; }
        public void setLearnerPassword(String learnerPassword) { this.learnerPassword = learnerPassword; }
    }

    public static class Storage {
        private String mode = "local";
        private String localDir = "./data/private-media";
        private String endpoint;
        private String accessKey;
        private String secretKey;
        private String bucket = "aptis-private-media";
        private String region = "us-east-1";
        private long maxAudioSizeBytes = 10485760L;
        private int retentionDays = 30;

        public String getMode() { return mode; }
        public void setMode(String mode) { this.mode = mode; }
        public String getLocalDir() { return localDir; }
        public void setLocalDir(String localDir) { this.localDir = localDir; }
        public String getEndpoint() { return endpoint; }
        public void setEndpoint(String endpoint) { this.endpoint = endpoint; }
        public String getAccessKey() { return accessKey; }
        public void setAccessKey(String accessKey) { this.accessKey = accessKey; }
        public String getSecretKey() { return secretKey; }
        public void setSecretKey(String secretKey) { this.secretKey = secretKey; }
        public String getBucket() { return bucket; }
        public void setBucket(String bucket) { this.bucket = bucket; }
        public String getRegion() { return region; }
        public void setRegion(String region) { this.region = region; }
        public long getMaxAudioSizeBytes() { return maxAudioSizeBytes; }
        public void setMaxAudioSizeBytes(long maxAudioSizeBytes) { this.maxAudioSizeBytes = maxAudioSizeBytes; }
        public int getRetentionDays() { return retentionDays; }
        public void setRetentionDays(int retentionDays) { this.retentionDays = retentionDays; }
    }

    public static class Ai {
        private String provider = "mock";
        private String apiKey = "";
        private String model = "gemini-2.5-flash";
        private String apiBaseUrl = "https://generativelanguage.googleapis.com/v1beta";
        private int timeoutSeconds = 45;
        private int maxRetries = 2;
        private int dailyWritingQuota = 5;
        private int dailySpeakingQuota = 5;
        private boolean globalEnabled = true;

        public String getProvider() { return provider; }
        public void setProvider(String provider) { this.provider = provider; }
        public String getApiKey() { return apiKey; }
        public void setApiKey(String apiKey) { this.apiKey = apiKey; }
        public String getModel() { return model; }
        public void setModel(String model) { this.model = model; }
        public String getApiBaseUrl() { return apiBaseUrl; }
        public void setApiBaseUrl(String apiBaseUrl) { this.apiBaseUrl = apiBaseUrl; }
        public int getTimeoutSeconds() { return timeoutSeconds; }
        public void setTimeoutSeconds(int timeoutSeconds) { this.timeoutSeconds = timeoutSeconds; }
        public int getMaxRetries() { return maxRetries; }
        public void setMaxRetries(int maxRetries) { this.maxRetries = maxRetries; }
        public int getDailyWritingQuota() { return dailyWritingQuota; }
        public void setDailyWritingQuota(int dailyWritingQuota) { this.dailyWritingQuota = dailyWritingQuota; }
        public int getDailySpeakingQuota() { return dailySpeakingQuota; }
        public void setDailySpeakingQuota(int dailySpeakingQuota) { this.dailySpeakingQuota = dailySpeakingQuota; }
        public boolean isGlobalEnabled() { return globalEnabled; }
        public void setGlobalEnabled(boolean globalEnabled) { this.globalEnabled = globalEnabled; }
    }

    public static class Stt {
        private String provider = "mock";
        private String apiKey = "";
        private String model = "gemini-2.5-flash";

        public String getProvider() { return provider; }
        public void setProvider(String provider) { this.provider = provider; }
        public String getApiKey() { return apiKey; }
        public void setApiKey(String apiKey) { this.apiKey = apiKey; }
        public String getModel() { return model; }
        public void setModel(String model) { this.model = model; }
    }
}
