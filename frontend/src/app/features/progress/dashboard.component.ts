import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NzProgressModule } from 'ng-zorro-antd/progress';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { ApiService } from '../../core/api.service';
import { AuthService } from '../../core/auth.service';
import { ProgressDashboard } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink, NzButtonModule, NzTableModule, NzProgressModule, NzAlertModule, PageHeaderComponent],
  styles: [`
    .dash-section {
      margin-bottom: 28px;
    }
    .dash-section-head {
      display: flex;
      justify-content: space-between;
      align-items: baseline;
      gap: 12px;
      margin-bottom: 14px;
      flex-wrap: wrap;
    }
    .dash-section-title {
      font-size: 16px;
      font-weight: 600;
      color: var(--color-primary);
      margin: 0;
    }
    .dash-section-note {
      font-size: 12.5px;
      color: var(--color-text-secondary);
    }

    /* Differentiated KPI Row: 1 focal due-vocab card + 1 unified 3-column metrics bar */
    .metrics-layout {
      display: grid;
      grid-template-columns: 280px 1fr;
      gap: 16px;
      align-items: stretch;
    }
    @media (max-width: 900px) {
      .metrics-layout { grid-template-columns: 1fr; }
    }
    .vocab-focus-card {
      background-color: var(--color-accent-subtle);
      border: 1px solid #EED096;
      border-left: 3px solid var(--color-accent);
      border-radius: var(--radius-lg);
      padding: 18px 20px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 8px;
    }
    .metric-label {
      font-size: 12.5px;
      font-weight: 500;
      color: var(--color-text-secondary);
    }
    .vocab-focus-card .metric-label {
      color: var(--color-accent-text);
      font-weight: 600;
    }
    .metric-value {
      font-size: 26px;
      font-weight: 700;
      color: var(--color-primary);
      line-height: 1.15;
      letter-spacing: -0.02em;
      margin: 2px 0;
    }
    .metric-value--muted {
      font-size: 18px;
      font-weight: 600;
      color: var(--color-text-secondary);
    }
    .metric-sub {
      font-size: 12.5px;
      color: var(--color-text-secondary);
    }
    .unified-stats {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-lg);
      padding: 18px 0;
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      box-shadow: var(--shadow-xs);
    }
    .unified-stat-col {
      padding: 0 22px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 6px;
      border-right: 1px solid var(--color-border-light);
    }
    .unified-stat-col:last-child {
      border-right: none;
    }
    @media (max-width: 640px) {
      .unified-stats {
        grid-template-columns: 1fr;
        padding: 6px 0;
      }
      .unified-stat-col {
        padding: 14px 18px;
        border-right: none;
        border-bottom: 1px solid var(--color-border-light);
      }
      .unified-stat-col:last-child {
        border-bottom: none;
      }
    }

    /* 5 Skills Grid: uniform height, clean line icons, subtle distinction */
    .skills-grid {
      display: grid;
      grid-template-columns: repeat(5, 1fr);
      gap: 14px;
    }
    @media (max-width: 1080px) {
      .skills-grid { grid-template-columns: repeat(3, 1fr); }
    }
    @media (max-width: 640px) {
      .skills-grid { grid-template-columns: 1fr; }
    }
    .skill-card {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-lg);
      padding: 16px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 14px;
      color: var(--color-text);
      text-decoration: none;
      box-shadow: var(--shadow-xs);
      transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }
    .skill-card:hover {
      border-color: var(--color-primary);
      box-shadow: var(--shadow-sm);
      text-decoration: none;
    }
    .skill-card-top {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 10px;
    }
    .skill-icon {
      width: 34px;
      height: 34px;
      border-radius: var(--radius-md);
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }
    .skill-icon--navy {
      background-color: var(--color-primary-subtle);
      color: var(--color-primary);
    }
    .skill-icon--teal {
      background-color: var(--color-secondary-subtle);
      color: var(--color-secondary);
    }
    .skill-time {
      font-size: 11.5px;
      font-weight: 500;
      color: var(--color-text-secondary);
      background-color: var(--color-bg);
      padding: 2px 8px;
      border-radius: var(--radius-sm);
    }
    .skill-name {
      font-size: 14.5px;
      font-weight: 600;
      color: var(--color-primary);
      margin: 0 0 4px;
      line-height: 1.3;
    }
    .skill-desc {
      font-size: 12.5px;
      color: var(--color-text-secondary);
      margin: 0;
      line-height: 1.5;
    }
    .skill-cta {
      font-size: 12.5px;
      font-weight: 600;
      color: var(--color-secondary);
      display: inline-flex;
      align-items: center;
      gap: 4px;
    }
    .skill-card:hover .skill-cta {
      color: var(--color-primary);
    }

    /* Compact 3-Step Onboarding Strip for New Users */
    .onboarding-panel {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-lg);
      padding: 20px 22px;
      box-shadow: var(--shadow-xs);
    }
    .steps-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 0;
      margin-top: 16px;
      border-top: 1px solid var(--color-border-light);
      padding-top: 16px;
    }
    .step-col {
      padding: 0 18px;
      border-right: 1px solid var(--color-border-light);
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 10px;
    }
    .step-col:first-child { padding-left: 0; }
    .step-col:last-child { border-right: none; padding-right: 0; }
    @media (max-width: 768px) {
      .steps-grid { grid-template-columns: 1fr; }
      .step-col {
        padding: 12px 0;
        border-right: none;
        border-bottom: 1px solid var(--color-border-light);
      }
      .step-col:last-child { border-bottom: none; padding-bottom: 0; }
    }
    .step-num {
      width: 24px;
      height: 24px;
      border-radius: 50%;
      background-color: var(--color-primary-subtle);
      color: var(--color-primary);
      font-size: 12px;
      font-weight: 700;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      margin-right: 8px;
      flex-shrink: 0;
    }
    .step-title {
      display: flex;
      align-items: center;
      font-size: 14px;
      font-weight: 600;
      color: var(--color-text);
      margin-bottom: 4px;
    }
    .step-desc {
      font-size: 13px;
      color: var(--color-text-secondary);
      margin: 0;
      line-height: 1.5;
    }
  `],
  template: `
    <app-page-header
      [title]="'Xin chào, ' + (auth.currentUser()?.fullName || 'bạn')"
      subtitle="Theo dõi tiến độ thực tế và chọn nội dung luyện tập phù hợp cho mục tiêu B1–B2."
    >
      <a nz-button nzType="default" routerLink="/exams">Làm bài thi thử</a>
      <a nz-button nzType="primary" routerLink="/lessons">Tiếp tục học</a>
    </app-page-header>

    <nz-alert
      *ngIf="loadError()"
      nzType="error"
      [nzMessage]="loadError()!"
      nzShowIcon
      style="margin-bottom:20px;"
    ></nz-alert>

    <!-- Loading state -->
    <div *ngIf="loading()" class="surface-panel muted-text" style="margin-bottom:24px;">
      Đang tải dữ liệu học tập của bạn...
    </div>

    <!-- KPI & Progress Summary -->
    <section class="dash-section" *ngIf="progress() as p" aria-label="Tổng hợp tiến độ">
      <div class="metrics-layout">
        <!-- Focal attention card: Due Vocabulary -->
        <div class="vocab-focus-card">
          <div>
            <div class="metric-label">Từ vựng cần ôn hôm nay</div>
            <div class="metric-value">{{ p.dueVocabularyCount }}</div>
            <div class="metric-sub">Đã lưu {{ p.myVocabularyCount }} từ vào bộ ôn cá nhân</div>
          </div>
          <a routerLink="/vocabulary" style="font-size:13px;font-weight:600;color:var(--color-accent-text);">
            {{ p.dueVocabularyCount > 0 ? 'Bắt đầu ôn ngay →' : 'Mở kho từ vựng →' }}
          </a>
        </div>

        <!-- Unified 3-column metrics strip -->
        <div class="unified-stats">
          <div class="unified-stat-col">
            <div class="metric-label">Bài học lý thuyết</div>
            <div class="metric-value">{{ p.completedLessons }} <span style="font-size:15px;font-weight:500;color:var(--color-text-secondary);">/ {{ p.totalPublishedLessons }}</span></div>
            <div class="metric-sub">Bài đã đánh dấu hoàn thành</div>
          </div>

          <div class="unified-stat-col">
            <div class="metric-label">Câu hỏi khách quan</div>
            <div *ngIf="p.objectiveQuestionsTotal > 0; else noObj" class="metric-value">
              {{ p.objectiveCorrectTotal }} <span style="font-size:15px;font-weight:500;color:var(--color-text-secondary);">/ {{ p.objectiveQuestionsTotal }}</span>
            </div>
            <ng-template #noObj>
              <div class="metric-value metric-value--muted">Chưa có bài nộp</div>
            </ng-template>
            <div class="metric-sub">Số câu đúng trên tổng câu đã chấm</div>
          </div>

          <div class="unified-stat-col">
            <div class="metric-label">Phản hồi AI (Tham khảo)</div>
            <div class="metric-value">{{ p.aiEstimatedFeedbackCount }}</div>
            <div class="metric-sub">Writing: {{ p.writingSubmissionCount }} · Speaking: {{ p.speakingSubmissionCount }}</div>
          </div>
        </div>
      </div>
    </section>

    <!-- 5 Aptis Skills -->
    <section class="dash-section" aria-label="Năm kỹ năng Aptis ESOL General">
      <div class="dash-section-head">
        <h2 class="dash-section-title">Kỹ năng Aptis ESOL General</h2>
        <span class="dash-section-note">Thời lượng hiển thị mang tính tham khảo theo cấu trúc đề</span>
      </div>

      <div class="skills-grid">
        <a routerLink="/exams" [queryParams]="{ skill: 'GRAMMAR_VOCAB' }" class="skill-card">
          <div>
            <div class="skill-card-top">
              <span class="skill-icon skill-icon--navy" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <polyline points="4 7 4 4 20 4 20 7"></polyline><line x1="9" y1="20" x2="15" y2="20"></line><line x1="12" y1="4" x2="12" y2="20"></line>
                </svg>
              </span>
              <span class="skill-time">25 phút</span>
            </div>
            <h3 class="skill-name">Grammar & Vocabulary</h3>
            <p class="skill-desc">Trắc nghiệm ngữ pháp, đồng nghĩa và collocation.</p>
          </div>
          <span class="skill-cta">Luyện ngay →</span>
        </a>

        <a routerLink="/reading-listening" class="skill-card">
          <div>
            <div class="skill-card-top">
              <span class="skill-icon skill-icon--navy" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"></path><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"></path>
                </svg>
              </span>
              <span class="skill-time">35 phút</span>
            </div>
            <h3 class="skill-name">Reading</h3>
            <p class="skill-desc">Điền từ, sắp xếp câu, ghép ý kiến và tiêu đề.</p>
          </div>
          <span class="skill-cta">Luyện ngay →</span>
        </a>

        <a routerLink="/reading-listening" [queryParams]="{ tab: 'listening' }" class="skill-card">
          <div>
            <div class="skill-card-top">
              <span class="skill-icon skill-icon--navy" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M3 18v-6a9 9 0 0 1 18 0v6"></path><path d="M21 19a2 2 0 0 1-2 2h-1a2 2 0 0 1-2-2v-3a2 2 0 0 1 2-2h3zM3 19a2 2 0 0 0 2 2h1a2 2 0 0 0 2-2v-3a2 2 0 0 0-2-2H3z"></path>
                </svg>
              </span>
              <span class="skill-time">~40 phút</span>
            </div>
            <h3 class="skill-name">Listening</h3>
            <p class="skill-desc">Bắt thông tin chi tiết, hội thoại và thái độ.</p>
          </div>
          <span class="skill-cta">Luyện ngay →</span>
        </a>

        <a routerLink="/practice" class="skill-card">
          <div>
            <div class="skill-card-top">
              <span class="skill-icon skill-icon--teal" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
                </svg>
              </span>
              <span class="skill-time">50 phút</span>
            </div>
            <h3 class="skill-name">Writing</h3>
            <p class="skill-desc">Viết 4 phần với nhận xét AI tham khảo theo rubric.</p>
          </div>
          <span class="skill-cta">Viết & chấm AI →</span>
        </a>

        <a routerLink="/practice" [queryParams]="{ tab: 'speaking' }" class="skill-card">
          <div>
            <div class="skill-card-top">
              <span class="skill-icon skill-icon--teal" aria-hidden="true">
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                  <path d="M12 1a3 3 0 0 0-3 3v8a3 3 0 0 0 6 0V4a3 3 0 0 0-3-3z"></path><path d="M19 10v2a7 7 0 0 1-14 0v-2"></path><line x1="12" y1="19" x2="12" y2="23"></line><line x1="8" y1="23" x2="16" y2="23"></line>
                </svg>
              </span>
              <span class="skill-time">~12 phút</span>
            </div>
            <h3 class="skill-name">Speaking</h3>
            <p class="skill-desc">Ghi âm từng phần, xem bản chép và gợi ý sửa.</p>
          </div>
          <span class="skill-cta">Luyện nói →</span>
        </a>
      </div>
    </section>

    <!-- Onboarding (when no real history yet) OR Real Progress Details -->
    <ng-container *ngIf="progress() as p">
      <section *ngIf="p.totalObjectiveAttempts === 0 && p.completedLessons === 0 && p.aiEstimatedFeedbackCount === 0" class="onboarding-panel">
        <div style="display:flex;justify-content:space-between;align-items:baseline;flex-wrap:wrap;gap:8px;">
          <h2 class="dash-section-title">Gợi ý 3 bước bắt đầu</h2>
          <span class="dash-section-note">Tiến độ sẽ tự động cập nhật sau khi bạn hoàn thành bài đầu tiên</span>
        </div>

        <div class="steps-grid">
          <div class="step-col">
            <div>
              <div class="step-title"><span class="step-num">1</span>Đọc một bài lý thuyết</div>
              <p class="step-desc">Nắm cấu trúc đề và chiến lược làm bài cho kỹ năng bạn muốn ưu tiên trước.</p>
            </div>
            <a routerLink="/lessons" style="font-size:13px;font-weight:600;">Mở bài học →</a>
          </div>

          <div class="step-col">
            <div>
              <div class="step-title"><span class="step-num">2</span>Thêm từ vựng vào bộ ôn</div>
              <p class="step-desc">Chọn 5–10 từ theo chủ đề để hệ thống tự lên lịch ôn lặp lại hằng ngày.</p>
            </div>
            <a routerLink="/vocabulary" style="font-size:13px;font-weight:600;">Xem 12 chủ đề từ vựng →</a>
          </div>

          <div class="step-col">
            <div>
              <div class="step-title"><span class="step-num">3</span>Làm thử một bài luyện</div>
              <p class="step-desc">Thử chế độ Học để xem lời giải chi tiết ngay sau khi nộp bài.</p>
            </div>
            <a routerLink="/exams" style="font-size:13px;font-weight:600;">Chọn đề luyện →</a>
          </div>
        </div>
      </section>

      <div *ngIf="p.totalObjectiveAttempts > 0 || p.recentAttempts.length > 0" class="split-layout">
        <section class="surface-panel">
          <h2 class="section-heading">Tỷ lệ đúng khách quan theo kỹ năng</h2>
          <p class="muted-text" style="margin-top:0;margin-bottom:14px;">
            Chỉ tính từ các câu có đáp án duyệt sẵn; không quy đổi thành điểm Aptis chính thức hay mức CEFR.
          </p>
          <div *ngIf="p.objectiveBySkill.length === 0" class="muted-text">
            Chưa có bài nộp khách quan nào.
          </div>
          <div *ngFor="let s of p.objectiveBySkill" style="margin-bottom:14px;">
            <div style="display:flex;justify-content:space-between;font-size:13.5px;margin-bottom:4px;">
              <strong>{{ s.skill }}</strong>
              <span>{{ s.correct }}/{{ s.total }} câu ({{ s.accuracyPercent }}%)</span>
            </div>
            <nz-progress [nzPercent]="s.accuracyPercent" [nzShowInfo]="false" nzStrokeColor="#3C8D85"></nz-progress>
          </div>
        </section>

        <section class="surface-panel">
          <h2 class="section-heading">Bài luyện & thi gần đây</h2>
          <nz-table #tbl [nzData]="p.recentAttempts" [nzFrontPagination]="false" nzSize="small">
            <thead>
              <tr>
                <th>Đề luyện tập</th>
                <th>Chế độ</th>
                <th>Trạng thái</th>
                <th>Kết quả</th>
                <th></th>
              </tr>
            </thead>
            <tbody>
              <tr *ngFor="let item of tbl.data">
                <td>{{ item.examTitle }}</td>
                <td>
                  <span class="status-badge" [ngClass]="item.mode === 'EXAM' ? 'status-badge--primary' : 'status-badge--teal'">
                    {{ item.mode === 'EXAM' ? 'Thi thử' : 'Học' }}
                  </span>
                </td>
                <td>
                  <span class="status-badge" [ngClass]="item.status === 'SUBMITTED' ? 'status-badge--teal' : 'status-badge--accent'">
                    {{ item.status === 'SUBMITTED' ? 'Đã nộp' : 'Đang làm' }}
                  </span>
                </td>
                <td>{{ item.totalObjectiveCount != null && item.totalObjectiveCount > 0 ? (item.correctCount + '/' + item.totalObjectiveCount) : '—' }}</td>
                <td><a [routerLink]="['/exams/attempt', item.attemptId]">Xem</a></td>
              </tr>
            </tbody>
          </nz-table>
        </section>
      </div>
    </ng-container>
  `
})
export class DashboardComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly auth = inject(AuthService);
  progress = signal<ProgressDashboard | null>(null);
  loading = signal(true);
  loadError = signal<string | null>(null);

  ngOnInit(): void {
    this.api.getProgress().subscribe({
      next: (data) => {
        this.progress.set(data);
        this.loading.set(false);
      },
      error: () => {
        this.loading.set(false);
        this.loadError.set('Không thể tải dữ liệu tiến độ lúc này. Vui lòng thử tải lại trang.');
      }
    });
  }
}
