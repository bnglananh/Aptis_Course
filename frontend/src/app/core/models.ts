export interface UserProfile {
  id: number;
  email: string;
  fullName: string;
  targetLevel: string;
  active: boolean;
  aiConsentAccepted: boolean;
  aiConsentAcceptedAt?: string;
  roles: string[];
}

export interface LoginResponse {
  accessToken: string;
  tokenType: string;
  user: UserProfile;
}

export interface LessonSummary {
  id: number;
  skill: string;
  partNumber: number;
  topic: string;
  title: string;
  estimatedLevel: string;
  status: string;
  summary: string;
  completed: boolean;
  completedAt?: string;
}

export interface LessonSection {
  id: number;
  sortOrder: number;
  heading: string;
  contentVi: string;
  exampleEn?: string;
}

export interface LessonDetail extends LessonSummary {
  strategyNotes?: string;
  commonMistakes?: string;
  revision: number;
  sourceLicense?: string;
  personalNotes?: string;
  sections: LessonSection[];
}

export interface StudyTemplate {
  id: number;
  skill: string;
  partNumber: number;
  purpose: string;
  estimatedLevel: string;
  title: string;
  versionNumber: number;
  structureVi: string;
  fillInFramesEn: string;
  sampleEn: string;
  mistakesToAvoidVi?: string;
  personalizationTipVi?: string;
}

export interface Topic {
  id: number;
  code: string;
  nameVi: string;
  nameEn: string;
}

export interface WordSense {
  id: number;
  senseOrder: number;
  meaningVi: string;
  contextNote?: string;
  exampleEn: string;
  collocations?: string;
}

export interface WordRelation {
  id: number;
  relationType: string;
  relatedWord: string;
  cautionNote?: string;
}

export interface VocabularyEntry {
  id: number;
  headword: string;
  partOfSpeech: string;
  ipa?: string;
  estimatedLevel: string;
  status: string;
  topics: string[];
  senses: WordSense[];
  relations: WordRelation[];
  inMyDeck: boolean;
}

export interface UserVocabulary {
  id: number;
  entry: VocabularyEntry;
  srsLevel: number;
  nextReviewAt: string;
  lastReviewedAt?: string;
  correctStreak: number;
  totalReviews: number;
  personalNote?: string;
}

export interface ExamSummary {
  id: number;
  code: string;
  title: string;
  description: string;
  skill: string;
  examKind: string;
  estimatedLevel: string;
  durationMinutes: number;
  verifiedFormat: boolean;
  formatLabel: string;
  status: string;
  questionCount: number;
}

export interface QuestionOption {
  optionKey: string;
  optionText: string;
  sortOrder: number;
}

export interface QuestionGroupPublic {
  id: number;
  title: string;
  passageText?: string;
  audioAssetId?: number;
  maxPlaysExam: number;
  audioTranscript?: string;
}

export interface QuestionPublic {
  questionId: number;
  sectionPartNumber: number;
  sectionTitle: string;
  skill: string;
  questionType: 'MCQ' | 'ORDERING' | 'MATCHING' | 'FILL_BLANK' | 'WRITING' | 'SPEAKING';
  prompt: string;
  payloadJson?: string;
  wordLimitMin?: number;
  wordLimitMax?: number;
  prepSeconds?: number;
  speakSeconds?: number;
  group?: QuestionGroupPublic;
  options: QuestionOption[];
}

export interface SavedAnswer {
  questionId: number;
  answerPayloadJson?: string;
  flagged: boolean;
  playCount: number;
  savedAt: string;
}

export interface AttemptDetail {
  id: number;
  examId: number;
  examTitle: string;
  examSkill: string;
  formatLabel: string;
  mode: 'STUDY' | 'EXAM';
  status: 'IN_PROGRESS' | 'SUBMITTED';
  startedAt: string;
  serverDeadline?: string;
  serverNow: string;
  submittedAt?: string;
  allowBackNavigation: boolean;
  questions: QuestionPublic[];
  savedAnswers: SavedAnswer[];
}

export interface QuestionResult {
  questionId: number;
  skill: string;
  questionType: string;
  prompt: string;
  userAnswerJson?: string;
  correctPayloadJson?: string;
  isCorrect?: boolean;
  explanationVi?: string;
  distractorNotesVi?: string;
  audioTranscript?: string;
}

export interface AttemptResult {
  attemptId: number;
  examId: number;
  examTitle: string;
  examSkill: string;
  mode: string;
  status: string;
  submittedAt: string;
  correctCount: number;
  totalObjectiveCount: number;
  disclaimer: string;
  skillBreakdown: Record<string, { correct: number; total: number }>;
  items: QuestionResult[];
}

export interface AttemptHistoryItem {
  attemptId: number;
  examId: number;
  examTitle: string;
  skill: string;
  mode: string;
  status: string;
  startedAt: string;
  submittedAt?: string;
  correctCount?: number;
  totalObjectiveCount?: number;
}

export interface TaskSummary {
  questionId: number;
  skill: string;
  partNumber: number;
  prompt: string;
  estimatedLevel: string;
  topic?: string;
  wordLimitMin?: number;
  wordLimitMax?: number;
  prepSeconds?: number;
  speakSeconds?: number;
  payloadJson?: string;
}

export interface WritingSubmission {
  id: number;
  questionId: number;
  attemptId?: number;
  partNumber: number;
  taskPrompt: string;
  wordLimitMin?: number;
  wordLimitMax?: number;
  content: string;
  wordCount: number;
  status: 'DRAFT' | 'SUBMITTED';
  submittedAt?: string;
  updatedAt: string;
}

export interface SpeakingSubmission {
  id: number;
  questionId: number;
  attemptId?: number;
  partNumber: number;
  mode: string;
  taskPrompt: string;
  audioAssetId?: number;
  originalTranscript?: string;
  editedTranscript?: string;
  transcriptVersion: number;
  sttConfidenceNote?: string;
  durationSeconds?: number;
  status: string;
  updatedAt: string;
}

export interface AiJob {
  id: number;
  jobType: string;
  submissionId: number;
  status: 'QUEUED' | 'PROCESSING' | 'SUCCEEDED' | 'FAILED';
  provider: string;
  modelName: string;
  retryCount: number;
  safeErrorMessage?: string;
  createdAt: string;
  updatedAt: string;
}

export interface AiFeedbackRecord {
  id: number;
  jobId: number;
  skill: string;
  submissionId: number;
  rubricVersionCode: string;
  provider: string;
  modelName: string;
  feedbackJson: string;
  userReportedInaccurate: boolean;
  userReportNote?: string;
  createdAt: string;
}

export interface ParsedAiFeedback {
  rubric_version: string;
  disclaimer: string;
  estimated_band_hint: string;
  criteria: {
    criterion: string;
    internal_score: number;
    evidence: string;
    explanation_vi: string;
    improvement: string;
  }[];
  corrections: {
    original: string;
    suggestion: string;
    reason: string;
  }[];
  improved_version_b1?: string;
  improved_version_b2?: string;
  next_steps?: string[];
  limitations?: string[];
}

export interface AiQuotaStatus {
  globalEnabled: boolean;
  provider: string;
  model: string;
  writingUsedToday: number;
  writingDailyLimit: number;
  speakingUsedToday: number;
  speakingDailyLimit: number;
}

export interface ProgressDashboard {
  completedLessons: number;
  totalPublishedLessons: number;
  myVocabularyCount: number;
  dueVocabularyCount: number;
  totalObjectiveAttempts: number;
  objectiveCorrectTotal: number;
  objectiveQuestionsTotal: number;
  objectiveBySkill: { skill: string; correct: number; total: number; accuracyPercent: number }[];
  writingSubmissionCount: number;
  speakingSubmissionCount: number;
  aiEstimatedFeedbackCount: number;
  aiStatsNote: string;
  recentAttempts: AttemptHistoryItem[];
}
