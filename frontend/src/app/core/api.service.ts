import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';
import {
  AiFeedbackRecord,
  AiJob,
  AiQuotaStatus,
  AttemptDetail,
  AttemptHistoryItem,
  AttemptResult,
  ExamSummary,
  LessonDetail,
  LessonSummary,
  ProgressDashboard,
  SpeakingSubmission,
  StudyTemplate,
  TaskSummary,
  Topic,
  UserProfile,
  UserVocabulary,
  VocabularyEntry,
  WritingSubmission
} from './models';

@Injectable({ providedIn: 'root' })
export class ApiService {
  private readonly base = '/api/v1';

  constructor(private http: HttpClient) {}

  // Lessons & Templates
  getLessons(filters?: { skill?: string; level?: string; topic?: string }): Observable<LessonSummary[]> {
    let params = new HttpParams();
    if (filters?.skill) params = params.set('skill', filters.skill);
    if (filters?.level) params = params.set('level', filters.level);
    if (filters?.topic) params = params.set('topic', filters.topic);
    return this.http.get<LessonSummary[]>(`${this.base}/lessons`, { params });
  }

  getLesson(id: number): Observable<LessonDetail> {
    return this.http.get<LessonDetail>(`${this.base}/lessons/${id}`);
  }

  updateLessonProgress(id: number, completed: boolean, notes?: string): Observable<LessonDetail> {
    return this.http.put<LessonDetail>(`${this.base}/lessons/${id}/progress`, { completed, notes });
  }

  getTemplates(filters?: { skill?: string; level?: string }): Observable<StudyTemplate[]> {
    let params = new HttpParams();
    if (filters?.skill) params = params.set('skill', filters.skill);
    if (filters?.level) params = params.set('level', filters.level);
    return this.http.get<StudyTemplate[]>(`${this.base}/templates`, { params });
  }

  // Vocabulary
  getTopics(): Observable<Topic[]> {
    return this.http.get<Topic[]>(`${this.base}/vocabulary/topics`);
  }

  getVocabulary(filters?: { topic?: string; level?: string; search?: string }): Observable<VocabularyEntry[]> {
    let params = new HttpParams();
    if (filters?.topic) params = params.set('topic', filters.topic);
    if (filters?.level) params = params.set('level', filters.level);
    if (filters?.search) params = params.set('search', filters.search);
    return this.http.get<VocabularyEntry[]>(`${this.base}/vocabulary`, { params });
  }

  getMyVocabulary(): Observable<UserVocabulary[]> {
    return this.http.get<UserVocabulary[]>(`${this.base}/me/vocabulary`);
  }

  addToMyVocabulary(vocabId: number): Observable<UserVocabulary> {
    return this.http.post<UserVocabulary>(`${this.base}/me/vocabulary/${vocabId}`, {});
  }

  getDueReviews(): Observable<UserVocabulary[]> {
    return this.http.get<UserVocabulary[]>(`${this.base}/me/reviews/due`);
  }

  submitReviewAnswer(userVocabId: number, correct: boolean, mode: string): Observable<UserVocabulary> {
    return this.http.post<UserVocabulary>(`${this.base}/me/reviews/${userVocabId}/answer`, { correct, mode });
  }

  // Exams & Attempts
  getExams(filters?: { skill?: string; level?: string }): Observable<ExamSummary[]> {
    let params = new HttpParams();
    if (filters?.skill) params = params.set('skill', filters.skill);
    if (filters?.level) params = params.set('level', filters.level);
    return this.http.get<ExamSummary[]>(`${this.base}/exams`, { params });
  }

  startAttempt(examId: number, mode: 'STUDY' | 'EXAM', idempotencyKey?: string): Observable<AttemptDetail> {
    return this.http.post<AttemptDetail>(`${this.base}/exams/${examId}/attempts`, { mode, idempotencyKey });
  }

  getAttempt(attemptId: number): Observable<AttemptDetail> {
    return this.http.get<AttemptDetail>(`${this.base}/attempts/${attemptId}`);
  }

  saveAnswer(attemptId: number, questionId: number, body: { answerPayloadJson?: string; flagged?: boolean; playCount?: number }): Observable<unknown> {
    return this.http.put(`${this.base}/attempts/${attemptId}/answers/${questionId}`, body);
  }

  playListeningAudio(attemptId: number, questionId: number): Observable<{ playCount: number; remainingPlays: number; audioAssetId?: number; speechText: string }> {
    return this.http.post<{ playCount: number; remainingPlays: number; audioAssetId?: number; speechText: string }>(
      `${this.base}/attempts/${attemptId}/questions/${questionId}/play`,
      {}
    );
  }

  submitAttempt(attemptId: number): Observable<AttemptResult> {
    return this.http.post<AttemptResult>(`${this.base}/attempts/${attemptId}/submit`, {});
  }

  getAttemptResult(attemptId: number): Observable<AttemptResult> {
    return this.http.get<AttemptResult>(`${this.base}/attempts/${attemptId}/result`);
  }

  getMyAttempts(): Observable<AttemptHistoryItem[]> {
    return this.http.get<AttemptHistoryItem[]>(`${this.base}/me/attempts`);
  }

  // Writing & AI
  getWritingTasks(): Observable<TaskSummary[]> {
    return this.http.get<TaskSummary[]>(`${this.base}/writing/tasks`);
  }

  getMyWritingSubmissions(): Observable<WritingSubmission[]> {
    return this.http.get<WritingSubmission[]>(`${this.base}/writing/submissions`);
  }

  createWritingSubmission(body: { questionId: number; content: string; submit: boolean }): Observable<WritingSubmission> {
    return this.http.post<WritingSubmission>(`${this.base}/writing/submissions`, body);
  }

  updateWritingSubmission(id: number, body: { questionId: number; content: string; submit: boolean }): Observable<WritingSubmission> {
    return this.http.put<WritingSubmission>(`${this.base}/writing/submissions/${id}`, body);
  }

  gradeWriting(submissionId: number, idempotencyKey: string): Observable<AiJob> {
    const headers = new HttpHeaders({ 'Idempotency-Key': idempotencyKey });
    return this.http.post<AiJob>(`${this.base}/submissions/${submissionId}/grade`, { idempotencyKey }, { headers });
  }

  getWritingFeedback(submissionId: number): Observable<AiFeedbackRecord[]> {
    return this.http.get<AiFeedbackRecord[]>(`${this.base}/submissions/${submissionId}/feedback`);
  }

  // Speaking & STT
  getSpeakingTasks(): Observable<TaskSummary[]> {
    return this.http.get<TaskSummary[]>(`${this.base}/speaking/tasks`);
  }

  getMySpeakingSubmissions(): Observable<SpeakingSubmission[]> {
    return this.http.get<SpeakingSubmission[]>(`${this.base}/speaking/submissions`);
  }

  uploadSpeakingAudio(questionId: number, blob: Blob, filename: string, mode: string, durationSeconds: number): Observable<SpeakingSubmission> {
    const formData = new FormData();
    formData.append('questionId', String(questionId));
    formData.append('mode', mode);
    formData.append('durationSeconds', String(durationSeconds));
    formData.append('file', blob, filename);
    return this.http.post<SpeakingSubmission>(`${this.base}/speaking/audio`, formData);
  }

  transcribeSpeaking(submissionId: number): Observable<SpeakingSubmission> {
    return this.http.post<SpeakingSubmission>(`${this.base}/speaking/${submissionId}/transcribe`, {});
  }

  updateSpeakingTranscript(submissionId: number, editedTranscript: string): Observable<SpeakingSubmission> {
    return this.http.put<SpeakingSubmission>(`${this.base}/speaking/${submissionId}/transcript`, { editedTranscript });
  }

  gradeSpeaking(submissionId: number, idempotencyKey: string): Observable<AiJob> {
    const headers = new HttpHeaders({ 'Idempotency-Key': idempotencyKey });
    return this.http.post<AiJob>(`${this.base}/speaking/${submissionId}/grade`, { idempotencyKey }, { headers });
  }

  getSpeakingFeedback(submissionId: number): Observable<AiFeedbackRecord[]> {
    return this.http.get<AiFeedbackRecord[]>(`${this.base}/speaking/${submissionId}/feedback`);
  }

  deleteSpeakingAudio(submissionId: number): Observable<unknown> {
    return this.http.delete(`${this.base}/speaking/${submissionId}/audio`);
  }

  getAudioBlob(assetId: number): Observable<Blob> {
    return this.http.get(`${this.base}/media/${assetId}/stream`, { responseType: 'blob' });
  }

  // AI Quota & Feedback report
  getAiQuota(): Observable<AiQuotaStatus> {
    return this.http.get<AiQuotaStatus>(`${this.base}/ai/quota`);
  }

  reportAiFeedback(feedbackId: number, note: string): Observable<AiFeedbackRecord> {
    return this.http.post<AiFeedbackRecord>(`${this.base}/ai-feedback/${feedbackId}/report`, { note });
  }

  // Progress
  getProgress(): Observable<ProgressDashboard> {
    return this.http.get<ProgressDashboard>(`${this.base}/me/progress`);
  }

  // Admin
  adminListUsers(): Observable<UserProfile[]> {
    return this.http.get<UserProfile[]>(`${this.base}/admin/users`);
  }

  adminCreateUser(body: { email: string; fullName: string; password: string; targetLevel: string; admin: boolean }): Observable<UserProfile> {
    return this.http.post<UserProfile>(`${this.base}/admin/users`, body);
  }

  adminToggleUserActive(id: number, active: boolean): Observable<UserProfile> {
    return this.http.patch<UserProfile>(`${this.base}/admin/users/${id}/active`, { active });
  }

  adminResetUserPassword(id: number, newPassword: string): Observable<{ status: string }> {
    return this.http.post<{ status: string }>(`${this.base}/admin/users/${id}/reset-password`, { newPassword });
  }

  adminListLessons(): Observable<LessonSummary[]> {
    return this.http.get<LessonSummary[]>(`${this.base}/admin/lessons`);
  }

  adminCreateLesson(body: unknown): Observable<LessonDetail> {
    return this.http.post<LessonDetail>(`${this.base}/admin/lessons`, body);
  }

  adminUpdateLessonStatus(id: number, status: string): Observable<LessonSummary> {
    return this.http.patch<LessonSummary>(`${this.base}/admin/lessons/${id}/status`, { status });
  }

  adminGetAiUsage(): Observable<Record<string, unknown>> {
    return this.http.get<Record<string, unknown>>(`${this.base}/admin/ai-usage`);
  }

  adminToggleGlobalAi(enabled: boolean): Observable<Record<string, unknown>> {
    return this.http.post<Record<string, unknown>>(`${this.base}/admin/ai-config/toggle`, { enabled });
  }
}
