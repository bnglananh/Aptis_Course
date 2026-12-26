import { Component, OnDestroy, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzRadioModule } from 'ng-zorro-antd/radio';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { ApiService } from '../../core/api.service';
import { AttemptDetail, AttemptResult, QuestionPublic } from '../../core/models';

@Component({
  selector: 'app-attempt-runner',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, NzButtonModule, NzRadioModule, NzInputModule, NzSelectModule, NzAlertModule, NzModalModule],
  styles: [`
    .exam-workspace {
      max-width: 1180px;
      margin: 0 auto;
    }
    .exam-topbar {
      background-color: var(--color-primary);
      color: #FFFFFF;
      border-radius: var(--radius-lg);
      padding: 12px 18px;
      margin-bottom: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      flex-wrap: wrap;
    }
    .exam-topbar-title {
      font-size: 15.5px;
      font-weight: 600;
      color: #FFFFFF;
    }
    .timer-pill {
      background-color: var(--color-accent);
      color: #1E293B;
      font-weight: 700;
      font-size: 14px;
      padding: 4px 12px;
      border-radius: var(--radius-sm);
    }
    .q-nav-bar {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      padding: 10px 14px;
      margin-bottom: 16px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      flex-wrap: wrap;
    }
    .q-pills {
      display: flex;
      gap: 6px;
      flex-wrap: wrap;
    }
    .q-pill {
      min-width: 38px;
      height: 34px;
      padding: 0 10px;
      border-radius: var(--radius-pill);
      border: 1px solid var(--color-border);
      background-color: var(--color-surface);
      color: var(--color-text);
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
      transition: background-color 0.15s ease, border-color 0.15s ease, transform 0.12s ease;
    }
    .q-pill.is-answered {
      background-color: var(--color-secondary-subtle);
      border-color: var(--color-secondary);
      color: var(--color-secondary-hover);
    }
    .q-pill.is-flagged {
      border-color: var(--color-accent);
      background-color: var(--color-accent-subtle);
      color: var(--color-accent-text);
    }
    .q-pill.is-current {
      background-color: var(--color-primary);
      border-color: var(--color-primary);
      color: #FFFFFF;
      font-weight: 700;
    }
    .option-row {
      display: flex;
      align-items: flex-start;
      padding: 10px 12px;
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      margin-bottom: 8px;
      background-color: var(--color-surface);
    }
    .option-row:hover {
      border-color: var(--color-primary);
    }
    .order-item {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      padding: 10px 12px;
      margin-bottom: 8px;
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      background-color: var(--color-surface);
    }
    .exam-exit-btn {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      color: #FFFFFF;
      font-size: 13px;
      font-weight: 500;
      border: 1px solid rgba(255, 255, 255, 0.28);
      background-color: rgba(255, 255, 255, 0.06);
      padding: 5px 12px;
      border-radius: var(--radius-md);
      text-decoration: none;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    .exam-exit-btn:hover,
    .exam-exit-btn:focus {
      color: #FFFFFF;
      background-color: rgba(255, 255, 255, 0.16);
      border-color: rgba(255, 255, 255, 0.5);
      text-decoration: none;
    }
    .result-summary-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 14px;
      margin-bottom: 18px;
    }
    @media (max-width: 720px) {
      .exam-exit-btn {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      color: #FFFFFF;
      font-size: 13px;
      font-weight: 500;
      border: 1px solid rgba(255, 255, 255, 0.28);
      background-color: rgba(255, 255, 255, 0.06);
      padding: 5px 12px;
      border-radius: var(--radius-md);
      text-decoration: none;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    .exam-exit-btn:hover,
    .exam-exit-btn:focus {
      color: #FFFFFF;
      background-color: rgba(255, 255, 255, 0.16);
      border-color: rgba(255, 255, 255, 0.5);
      text-decoration: none;
    }
    .result-summary-grid { grid-template-columns: 1fr; }
    }
  `],
  template: `
    <div class="exam-workspace" *ngIf="attempt() as att">
      <!-- Distraction-Free Top Exam Bar -->
      <header class="exam-topbar">
        <div style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
          <a
            [routerLink]="att.mode === 'STUDY' && (att.examSkill === 'READING' || att.examSkill === 'LISTENING') ? '/reading-listening' : '/exams'"
            [queryParams]="att.mode === 'STUDY' && att.examSkill === 'LISTENING' ? { tab: 'listening' } : null"
            class="exam-exit-btn"
          >
            {{ att.mode === 'STUDY' && (att.examSkill === 'READING' || att.examSkill === 'LISTENING') ? '← Quay lại luyện tập' : '← Thoát phòng thi' }}
          </a>
          <span class="exam-topbar-title">{{ att.examTitle }}</span>
          <span class="status-badge" style="background:rgba(255,255,255,0.16);color:#FFFFFF;">
            {{ att.mode === 'EXAM' ? 'Thi thử' : 'Chế độ Học' }}
          </span>
        </div>

        <div style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
          <span style="font-size:12.5px;color:rgba(255,255,255,0.85);">{{ saveStatus() }}</span>
          <span *ngIf="att.mode === 'EXAM' && att.status === 'IN_PROGRESS'" class="timer-pill" aria-live="polite">
            Thời gian còn lại: {{ formattedRemaining() }}
          </span>
          <button
            *ngIf="att.status === 'IN_PROGRESS'"
            nz-button
            style="background:#FFFFFF !important;color:var(--color-primary) !important;border:none !important;font-weight:600 !important;"
            [nzLoading]="submitting()"
            (click)="confirmSubmitOpen.set(true)"
          >
            Nộp bài
          </button>
        </div>
      </header>

      <nz-alert *ngIf="errorMsg()" nzType="error" [nzMessage]="errorMsg()!" nzShowIcon style="margin-bottom:14px;"></nz-alert>

      <!-- IN-PROGRESS MODE -->
      <ng-container *ngIf="att.status === 'IN_PROGRESS'">
        <div class="q-nav-bar">
          <div class="q-pills" role="navigation" aria-label="Danh sách câu hỏi">
            <button
              *ngFor="let q of att.questions; let i = index"
              type="button"
              class="q-pill"
              [class.is-answered]="hasAnswer(q.questionId)"
              [class.is-flagged]="flaggedMap[q.questionId]"
              [class.is-current]="currentIndex() === i"
              (click)="currentIndex.set(i)"
              [attr.aria-label]="'Câu ' + (i + 1)"
            >
              {{ i + 1 }}<span *ngIf="flaggedMap[q.questionId]">*</span>
            </button>
          </div>
          <div class="muted-text" style="font-size:12.5px;">
            Đã làm: <strong>{{ answeredCount() }} / {{ att.questions.length }}</strong> câu
          </div>
        </div>

        <div *ngIf="currentQuestion() as q" class="split-layout">
          <!-- Left pane: Context / Reading Passage / Listening Audio -->
          <section class="surface-panel">
            <div class="status-badge status-badge--neutral" style="margin-bottom:10px;">{{ q.sectionTitle }}</div>

            <div *ngIf="q.group as g; else standardGuide">
              <h2 class="section-heading">{{ g.title }}</h2>
              <div *ngIf="g.passageText" class="reading-passage">{{ g.passageText }}</div>

              <!-- Listening Controls -->
              <div *ngIf="q.skill === 'LISTENING'" style="margin-top:16px;padding:14px;background-color:var(--color-primary-subtle);border:1px solid #CBD7E6;border-radius:var(--radius-md);">
                <div style="font-weight:600;color:var(--color-primary);margin-bottom:6px;">
                  Trình phát Audio Listening
                </div>
                <p class="muted-text" style="margin:0 0 10px;">
                  <ng-container *ngIf="att.mode === 'EXAM'">
                    Số lượt nghe còn lại: <strong>{{ remainingPlays(q) }} / {{ g.maxPlaysExam }}</strong>. Transcript bị ẩn trong chế độ thi thử.
                  </ng-container>
                  <ng-container *ngIf="att.mode === 'STUDY'">
                    Chế độ học: Transcript sẽ hiển thị sau khi bạn nộp bài để đối chiếu.
                  </ng-container>
                </p>

                <div style="display:flex;align-items:center;gap:10px;flex-wrap:wrap;">
                  <button
                    nz-button
                    nzType="primary"
                    [nzLoading]="audioLoading()"
                    [disabled]="(att.mode === 'EXAM' && remainingPlays(q) <= 0) || audioPlaying()"
                    (click)="playListeningSample(q)"
                  >
                    {{ audioPlaying() ? 'Đang phát (Anh-Anh)...' : 'Phát đoạn nghe' }}
                  </button>
                  <button *ngIf="audioPlaying()" nz-button (click)="stopListeningAudio()">Dừng phát</button>
                  <span *ngIf="audioStatusMsg()" class="muted-text">{{ audioStatusMsg() }}</span>
                </div>
                <nz-alert *ngIf="audioErrorMsg()" nzType="error" [nzMessage]="audioErrorMsg()!" style="margin-top:10px;"></nz-alert>
              </div>
            </div>

            <ng-template #standardGuide>
              <h2 class="section-heading">Hướng dẫn thao tác</h2>
              <p class="muted-text" style="margin:0;">
                Chọn hoặc nhập câu trả lời ở cột bên phải. Hệ thống tự động lưu từng câu về máy chủ. Bạn có thể đánh dấu câu cần xem lại trước khi bấm <strong>Nộp bài</strong>.
              </p>
            </ng-template>
          </section>

          <!-- Right pane: Active Question -->
          <section class="surface-panel">
            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;flex-wrap:wrap;gap:8px;">
              <div style="display:flex;align-items:center;gap:8px;">
                <span class="status-badge status-badge--primary">Câu {{ currentIndex() + 1 }} / {{ att.questions.length }}</span>
                <span class="status-badge status-badge--neutral">{{ q.questionType }}</span>
              </div>
              <button nz-button nzSize="small" (click)="toggleFlag(q.questionId)">
                {{ flaggedMap[q.questionId] ? 'Bỏ đánh dấu xem lại' : 'Đánh dấu xem lại' }}
              </button>
            </div>

            <p style="font-size:15.5px;font-weight:600;color:var(--color-text);white-space:pre-line;margin-bottom:16px;">
              {{ q.prompt }}
            </p>

            <!-- MCQ -->
            <div *ngIf="q.questionType === 'MCQ'">
              <nz-radio-group [ngModel]="mcqAnswers[q.questionId]" (ngModelChange)="onMcqChange(q.questionId, $event)" style="width:100%;">
                <label *ngFor="let opt of q.options" nz-radio [nzValue]="opt.optionKey" class="option-row">
                  <span><strong>{{ opt.optionKey }}.</strong> {{ opt.optionText }}</span>
                </label>
              </nz-radio-group>
            </div>

            <!-- FILL_BLANK -->
            <div *ngIf="q.questionType === 'FILL_BLANK'">
              <label for="fillInput" class="muted-text" style="display:block;margin-bottom:6px;">Nhập từ cần điền (không phân biệt chữ hoa/thường trừ khi đề ghi rõ):</label>
              <input id="fillInput" nz-input [ngModel]="fillAnswers[q.questionId] || ''" (ngModelChange)="onFillChange(q.questionId, $event)" placeholder="Nhập câu trả lời..." />
            </div>

            <!-- ORDERING (Keyboard accessible Up/Down buttons) -->
            <div *ngIf="q.questionType === 'ORDERING'">
              <p class="muted-text" style="margin-top:0;margin-bottom:10px;">
                Dùng nút <strong>Lên</strong> / <strong>Xuống</strong> (hỗ trợ Tab & Enter) để sắp xếp các câu theo đúng mạch liên kết:
              </p>
              <div *ngFor="let item of getOrderItems(q); let idx = index" class="order-item">
                <div style="font-size:14px;"><strong>{{ idx + 1 }}.</strong> {{ item.text }}</div>
                <div style="display:flex;gap:6px;white-space:nowrap;">
                  <button nz-button nzSize="small" [disabled]="idx === 0" (click)="moveOrderItem(q, idx, -1)">Lên</button>
                  <button nz-button nzSize="small" [disabled]="idx === getOrderItems(q).length - 1" (click)="moveOrderItem(q, idx, 1)">Xuống</button>
                </div>
              </div>
            </div>

            <!-- MATCHING -->
            <div *ngIf="q.questionType === 'MATCHING'">
              <div *ngFor="let left of getMatchingPayload(q).leftItems" style="display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:10px;padding:10px 12px;background:var(--color-surface-alt);border:1px solid var(--color-border-light);border-radius:var(--radius-md);flex-wrap:wrap;">
                <strong>{{ left.text }}</strong>
                <nz-select
                  style="width:280px;"
                  [ngModel]="matchingAnswers[q.questionId]?.[left.id]"
                  (ngModelChange)="onMatchingChange(q.questionId, left.id, $event)"
                  nzPlaceHolder="Chọn phương án ghép"
                >
                  <nz-option *ngFor="let right of getMatchingPayload(q).rightItems" [nzValue]="right.id" [nzLabel]="right.text"></nz-option>
                </nz-select>
              </div>
            </div>

            <!-- WRITING / SPEAKING inside exam -->
            <div *ngIf="q.questionType === 'WRITING' || q.questionType === 'SPEAKING'">
              <div class="notice-bar" style="margin-bottom:10px;">
                Để nhận phản hồi AI chi tiết và ghi âm trực tiếp, bạn có thể luyện tại mục <a routerLink="/practice">Writing & Speaking</a>.
              </div>
              <textarea nz-input rows="6" [ngModel]="fillAnswers[q.questionId] || ''" (ngModelChange)="onFillChange(q.questionId, $event)" placeholder="Nhập câu trả lời..."></textarea>
            </div>

            <div style="display:flex;justify-content:space-between;margin-top:22px;padding-top:14px;border-top:1px solid var(--color-border-light);">
              <button nz-button [disabled]="currentIndex() === 0 || !att.allowBackNavigation" (click)="currentIndex.set(currentIndex() - 1)">
                ← Câu trước
              </button>
              <button nz-button nzType="primary" [disabled]="currentIndex() >= att.questions.length - 1" (click)="currentIndex.set(currentIndex() + 1)">
                Câu tiếp →
              </button>
            </div>
          </section>
        </div>
      </ng-container>

      <!-- SUBMITTED RESULT VIEW -->
      <ng-container *ngIf="att.status === 'SUBMITTED' && result() as res">
        <div class="result-summary-grid">
          <div class="surface-panel">
            <div class="muted-text" style="font-weight:600;">Số câu đúng (Khách quan)</div>
            <div style="font-size:26px;font-weight:700;color:var(--color-primary);margin-top:4px;">
              {{ res.correctCount }} / {{ res.totalObjectiveCount }}
            </div>
          </div>
          <div class="surface-panel">
            <div class="muted-text" style="font-weight:600;">Câu chưa trả lời</div>
            <div style="font-size:26px;font-weight:700;color:var(--color-accent-text);margin-top:4px;">
              {{ unansweredResultCount(res) }}
            </div>
          </div>
          <div class="surface-panel">
            <div class="muted-text" style="font-weight:600;">Trạng thái</div>
            <div style="margin-top:8px;">
              <span class="status-badge status-badge--teal">Đã nộp bài</span>
            </div>
          </div>
        </div>

        <div class="notice-bar">
          <strong>Lưu ý:</strong> {{ res.disclaimer }}
        </div>

        <div class="surface-panel">
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:14px;flex-wrap:wrap;gap:8px;">
            <h2 class="section-heading" style="margin:0;">Lời giải chi tiết & Nội dung cần ôn lại</h2>
            <a
              nz-button
              nzType="primary"
              [routerLink]="att.mode === 'STUDY' && (att.examSkill === 'READING' || att.examSkill === 'LISTENING') ? '/reading-listening' : '/exams'"
              [queryParams]="att.mode === 'STUDY' && att.examSkill === 'LISTENING' ? { tab: 'listening' } : null"
            >
              {{ att.mode === 'STUDY' && (att.examSkill === 'READING' || att.examSkill === 'LISTENING') ? 'Về danh sách bài luyện' : 'Về danh sách đề' }}
            </a>
          </div>

          <div *ngFor="let item of res.items; let idx = index" style="padding:14px 0;border-bottom:1px solid var(--color-border-light);">
            <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;margin-bottom:6px;flex-wrap:wrap;">
              <strong>Câu {{ idx + 1 }} ({{ item.questionType }})</strong>
              <span *ngIf="!item.userAnswerJson" class="status-badge status-badge--accent">Chưa trả lời</span>
              <span *ngIf="item.userAnswerJson && item.isCorrect === true" class="status-badge status-badge--teal">Đúng</span>
              <span *ngIf="item.userAnswerJson && item.isCorrect === false" class="status-badge status-badge--error">Chưa đúng</span>
            </div>

            <p style="margin:0 0 6px;white-space:pre-line;">{{ item.prompt }}</p>
            <div *ngIf="item.userAnswerJson" style="font-size:13.5px;color:var(--color-text);margin-bottom:4px;">
              <strong>Câu trả lời của bạn:</strong> {{ formatAnswerJson(item.userAnswerJson, item.questionType) }}
            </div>
            <div *ngIf="item.correctPayloadJson" style="font-size:13.5px;color:var(--color-secondary-hover);margin-bottom:6px;">
              <strong>Đáp án chuẩn:</strong> {{ formatAnswerJson(item.correctPayloadJson, item.questionType) }}
            </div>
            <div *ngIf="item.explanationVi" style="background-color:var(--color-surface-alt);border:1px solid var(--color-border-light);border-radius:var(--radius-md);padding:10px 12px;font-size:13.5px;">
              <strong>Giải thích:</strong> {{ item.explanationVi }}
              <div *ngIf="item.distractorNotesVi" class="muted-text" style="margin-top:4px;">
                Lưu ý phương án nhiễu: {{ item.distractorNotesVi }}
              </div>
            </div>
            <div *ngIf="item.audioTranscript" style="margin-top:8px;background-color:var(--color-primary-subtle);border-radius:var(--radius-md);padding:10px 12px;font-size:13.5px;white-space:pre-line;">
              <strong>Transcript Listening:</strong><br />{{ item.audioTranscript }}
            </div>
          </div>
        </div>
      </ng-container>

      <!-- Submit Confirmation Modal -->
      <nz-modal
        [nzVisible]="confirmSubmitOpen()"
        nzTitle="Xác nhận nộp bài"
        (nzOnCancel)="confirmSubmitOpen.set(false)"
        (nzOnOk)="submitNow()"
        nzOkText="Xác nhận nộp bài"
        nzCancelText="Tiếp tục làm"
        [nzOkLoading]="submitting()"
      >
        <ng-container *nzModalContent>
          <p style="margin-top:0;">
            Bạn đã trả lời <strong>{{ answeredCount() }} / {{ att.questions.length }}</strong> câu.
          </p>
          <p *ngIf="answeredCount() < att.questions.length" style="color:var(--color-accent-text);">
            Vẫn còn <strong>{{ att.questions.length - answeredCount() }}</strong> câu chưa trả lời. Sau khi nộp, bạn không thể chỉnh sửa bài làm này.
          </p>
          <p class="muted-text" style="margin-bottom:0;">
            Bạn có chắc chắn muốn nộp bài ngay bây giờ?
          </p>
        </ng-container>
      </nz-modal>
    </div>
  `
})
export class AttemptRunnerComponent implements OnInit, OnDestroy {
  private readonly route = inject(ActivatedRoute);
  private readonly api = inject(ApiService);

  attempt = signal<AttemptDetail | null>(null);
  result = signal<AttemptResult | null>(null);
  currentIndex = signal(0);
  saveStatus = signal('Đã đồng bộ máy chủ');
  submitting = signal(false);
  confirmSubmitOpen = signal(false);
  errorMsg = signal<string | null>(null);
  remainingSeconds = signal(0);

  audioLoading = signal(false);
  audioPlaying = signal(false);
  audioStatusMsg = signal<string | null>(null);
  audioErrorMsg = signal<string | null>(null);

  mcqAnswers: Record<number, string> = {};
  fillAnswers: Record<number, string> = {};
  orderingAnswers: Record<number, { id: string; text: string }[]> = {};
  orderingTouched: Record<number, boolean> = {};
  matchingAnswers: Record<number, Record<string, string>> = {};
  flaggedMap: Record<number, boolean> = {};
  playCountMap: Record<number, number> = {};

  private timerHandle: ReturnType<typeof setInterval> | null = null;
  private activeAudio: HTMLAudioElement | null = null;

  ngOnInit(): void {
    const id = Number(this.route.snapshot.paramMap.get('id'));
    this.loadAttempt(id);
  }

  ngOnDestroy(): void {
    if (this.timerHandle) clearInterval(this.timerHandle);
    this.stopListeningAudio();
  }

  stopListeningAudio(): void {
    if (this.activeAudio) {
      this.activeAudio.pause();
      this.activeAudio.currentTime = 0;
      this.activeAudio = null;
    }
    if ('speechSynthesis' in window) window.speechSynthesis.cancel();
    this.audioPlaying.set(false);
  }

  currentQuestion(): QuestionPublic | null {
    const att = this.attempt();
    if (!att || att.questions.length === 0) return null;
    return att.questions[this.currentIndex()] ?? null;
  }

  answeredCount(): number {
    const att = this.attempt();
    if (!att) return 0;
    return att.questions.filter((q) => this.hasAnswer(q.questionId)).length;
  }

  unansweredResultCount(res: AttemptResult): number {
    return res.items.filter((i) => !i.userAnswerJson).length;
  }

  remainingPlays(q: QuestionPublic): number {
    const max = q.group?.maxPlaysExam ?? 2;
    const used = this.playCountMap[q.questionId] || 0;
    return Math.max(0, max - used);
  }

  loadAttempt(id: number): void {
    this.api.getAttempt(id).subscribe({
      next: (att) => {
        this.attempt.set(att);
        this.hydrateAnswers(att);
        if (att.status === 'SUBMITTED') {
          this.api.getAttemptResult(att.id).subscribe((res) => this.result.set(res));
        } else if (att.mode === 'EXAM' && att.serverDeadline) {
          this.startServerCountdown(att.serverNow, att.serverDeadline);
        }
      },
      error: (err) => this.errorMsg.set(err?.error?.message || 'Không thể tải bài làm.')
    });
  }

  private hydrateAnswers(att: AttemptDetail): void {
    for (const q of att.questions) {
      if (q.questionType === 'ORDERING' && q.payloadJson) {
        try {
          const parsed = JSON.parse(q.payloadJson);
          this.orderingAnswers[q.questionId] = parsed.items || [];
        } catch {}
      }
      if (q.questionType === 'MATCHING') {
        this.matchingAnswers[q.questionId] = {};
      }
    }
    for (const saved of att.savedAnswers) {
      this.flaggedMap[saved.questionId] = saved.flagged;
      this.playCountMap[saved.questionId] = saved.playCount;
      if (!saved.answerPayloadJson) continue;
      try {
        const obj = JSON.parse(saved.answerPayloadJson);
        if (obj.optionKey) this.mcqAnswers[saved.questionId] = obj.optionKey;
        if (obj.text !== undefined) this.fillAnswers[saved.questionId] = obj.text;
        if (obj.pairs) this.matchingAnswers[saved.questionId] = obj.pairs;
        if (Array.isArray(obj.order) && this.orderingAnswers[saved.questionId]) {
          const byId = new Map(this.orderingAnswers[saved.questionId].map((x) => [x.id, x]));
          this.orderingAnswers[saved.questionId] = obj.order.map((id: string) => byId.get(id)).filter(Boolean);
          this.orderingTouched[saved.questionId] = true;
        }
      } catch {}
    }
  }

  private startServerCountdown(serverNowIso: string, deadlineIso: string): void {
    const diffSec = Math.max(0, Math.floor((new Date(deadlineIso).getTime() - new Date(serverNowIso).getTime()) / 1000));
    this.remainingSeconds.set(diffSec);
    if (this.timerHandle) clearInterval(this.timerHandle);
    this.timerHandle = setInterval(() => {
      const next = this.remainingSeconds() - 1;
      this.remainingSeconds.set(Math.max(0, next));
      if (next <= 0) {
        if (this.timerHandle) clearInterval(this.timerHandle);
        this.submitNow();
      }
    }, 1000);
  }

  formattedRemaining(): string {
    const s = this.remainingSeconds();
    const m = Math.floor(s / 60);
    const sec = s % 60;
    return `${String(m).padStart(2, '0')}:${String(sec).padStart(2, '0')}`;
  }

  hasAnswer(qId: number): boolean {
    return !!(
      this.mcqAnswers[qId] ||
      (this.fillAnswers[qId] && this.fillAnswers[qId].trim()) ||
      this.orderingTouched[qId] ||
      (this.matchingAnswers[qId] && Object.keys(this.matchingAnswers[qId]).length > 0)
    );
  }

  formatAnswerJson(rawJson: string | undefined, questionType: string): string {
    if (!rawJson) return 'Chưa trả lời';
    try {
      const obj = JSON.parse(rawJson);
      if (obj.optionKey) return `Phương án ${obj.optionKey}`;
      if (Array.isArray(obj.order)) return `Thứ tự: ${obj.order.join(' → ')}`;
      if (obj.pairs && typeof obj.pairs === 'object') {
        return Object.entries(obj.pairs)
          .map(([k, v]) => `${k} → ${v}`)
          .join(' · ');
      }
      if (Array.isArray(obj.accepted)) return obj.accepted.join(' / ');
      if (obj.text !== undefined) return String(obj.text);
      return rawJson;
    } catch {
      return rawJson;
    }
  }

  onMcqChange(qId: number, optionKey: string): void {
    this.mcqAnswers[qId] = optionKey;
    this.persistAnswer(qId, JSON.stringify({ optionKey }));
  }

  onFillChange(qId: number, text: string): void {
    this.fillAnswers[qId] = text;
    this.persistAnswer(qId, JSON.stringify({ text }));
  }

  getOrderItems(q: QuestionPublic): { id: string; text: string }[] {
    return this.orderingAnswers[q.questionId] || [];
  }

  moveOrderItem(q: QuestionPublic, index: number, delta: number): void {
    const arr = [...this.getOrderItems(q)];
    const target = index + delta;
    if (target < 0 || target >= arr.length) return;
    [arr[index], arr[target]] = [arr[target], arr[index]];
    this.orderingAnswers[q.questionId] = arr;
    this.orderingTouched[q.questionId] = true;
    this.persistAnswer(q.questionId, JSON.stringify({ order: arr.map((x) => x.id) }));
  }

  getMatchingPayload(q: QuestionPublic): { leftItems: { id: string; text: string }[]; rightItems: { id: string; text: string }[] } {
    try {
      return q.payloadJson ? JSON.parse(q.payloadJson) : { leftItems: [], rightItems: [] };
    } catch {
      return { leftItems: [], rightItems: [] };
    }
  }

  onMatchingChange(qId: number, leftId: string, rightId: string): void {
    if (!this.matchingAnswers[qId]) this.matchingAnswers[qId] = {};
    this.matchingAnswers[qId][leftId] = rightId;
    this.persistAnswer(qId, JSON.stringify({ pairs: this.matchingAnswers[qId] }));
  }

  toggleFlag(qId: number): void {
    const next = !this.flaggedMap[qId];
    this.flaggedMap[qId] = next;
    const att = this.attempt();
    if (!att) return;
    this.api.saveAnswer(att.id, qId, { flagged: next }).subscribe();
  }

  playListeningSample(q: QuestionPublic): void {
    const att = this.attempt();
    if (!att) return;
    this.stopListeningAudio();
    this.audioLoading.set(true);
    this.audioErrorMsg.set(null);
    this.api.playListeningAudio(att.id, q.questionId).subscribe({
      next: (res) => {
        this.audioLoading.set(false);
        this.playCountMap[q.questionId] = res.playCount;
        const groupId = q.group?.id;
        if (groupId) {
          const audio = new Audio(`/listening-audio/group-${groupId}.mp3`);
          this.activeAudio = audio;
          audio.onplay = () => {
            this.audioPlaying.set(true);
            this.audioStatusMsg.set('Đang phát audio giọng Anh-Anh...');
          };
          audio.onended = () => {
            this.audioPlaying.set(false);
            this.audioStatusMsg.set('Đã phát xong đoạn nghe.');
            this.activeAudio = null;
          };
          audio.onerror = () => {
            this.activeAudio = null;
            this.fallbackSpeechPlayback(res.speechText);
          };
          audio.play().catch(() => {
            this.activeAudio = null;
            this.fallbackSpeechPlayback(res.speechText);
          });
        } else {
          this.fallbackSpeechPlayback(res.speechText);
        }
      },
      error: (err) => {
        this.audioLoading.set(false);
        this.audioErrorMsg.set(err?.error?.message || 'Đã hết lượt nghe cho phép.');
      }
    });
  }

  private fallbackSpeechPlayback(speechText?: string): void {
    if ('speechSynthesis' in window && speechText) {
      const u = new SpeechSynthesisUtterance(speechText);
      u.lang = 'en-GB';
      u.rate = 0.96;
      u.onstart = () => {
        this.audioPlaying.set(true);
        this.audioStatusMsg.set('Đang phát đoạn nghe (giọng trình duyệt)...');
      };
      u.onend = () => {
        this.audioPlaying.set(false);
        this.audioStatusMsg.set('Đã phát xong.');
      };
      u.onerror = () => {
        this.audioPlaying.set(false);
        this.audioErrorMsg.set('Trình duyệt không thể phát âm thanh. Vui lòng kiểm tra loa/tai nghe.');
      };
      window.speechSynthesis.cancel();
      window.speechSynthesis.speak(u);
    } else {
      this.audioPlaying.set(false);
      this.audioErrorMsg.set('Chưa có tệp âm thanh hoặc trình duyệt không hỗ trợ phát giọng đọc.');
    }
  }

  private persistAnswer(qId: number, answerPayloadJson: string): void {
    const att = this.attempt();
    if (!att) return;
    this.saveStatus.set('Đang lưu...');
    this.api.saveAnswer(att.id, qId, { answerPayloadJson }).subscribe({
      next: () => this.saveStatus.set('Đã lưu máy chủ lúc ' + new Date().toLocaleTimeString()),
      error: (err) => {
        this.saveStatus.set('Chưa lưu được');
        this.errorMsg.set(err?.error?.message || 'Không thể lưu câu trả lời. Vui lòng kiểm tra kết nối mạng.');
      }
    });
  }

  submitNow(): void {
    const att = this.attempt();
    if (!att || this.submitting()) return;
    this.submitting.set(true);
    this.api.submitAttempt(att.id).subscribe({
      next: (res) => {
        this.submitting.set(false);
        this.confirmSubmitOpen.set(false);
        if (this.timerHandle) clearInterval(this.timerHandle);
        this.result.set(res);
        this.attempt.set({ ...att, status: 'SUBMITTED', submittedAt: res.submittedAt });
      },
      error: (err) => {
        this.submitting.set(false);
        this.confirmSubmitOpen.set(false);
        this.errorMsg.set(err?.error?.message || 'Không thể nộp bài.');
      }
    });
  }
}
