import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { ApiService } from '../../core/api.service';
import { LessonDetail, LessonSummary } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-lessons',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, NzSelectModule, NzButtonModule, NzInputModule, PageHeaderComponent],
  styles: [`
    .lesson-list {
      display: flex;
      flex-direction: column;
      gap: 10px;
      max-height: calc(100vh - 210px);
      overflow-y: auto;
      padding-right: 4px;
    }
    .lesson-item {
      width: 100%;
      text-align: left;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-left: 3px solid transparent;
      border-radius: var(--radius-md);
      padding: 13px 15px;
      cursor: pointer;
      transition: border-color 0.15s ease, background-color 0.15s ease;
    }
    .lesson-item:hover {
      border-color: var(--color-primary);
    }
    .lesson-item.is-selected {
      border-color: var(--color-primary);
      border-left-color: var(--color-primary);
      background-color: var(--color-primary-subtle);
    }
    .lesson-item-title {
      font-weight: 600;
      font-size: 14.5px;
      color: var(--color-text);
      margin: 6px 0 4px;
    }
    .goal-banner {
      background-color: var(--color-primary-subtle);
      border: 1px solid #CBD7E6;
      border-left: 4px solid var(--color-primary);
      border-radius: var(--radius-md);
      padding: 13px 16px;
      margin: 12px 0 18px;
      font-size: 14.5px;
      line-height: 1.6;
      color: var(--color-text);
    }
    .callout-kicker {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-size: 11.5px;
      font-weight: 700;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      line-height: 1.3;
      padding: 5px 11px 4px;
      border-radius: var(--radius-sm);
      margin-bottom: 8px;
    }
    .callout-kicker--navy {
      background-color: var(--color-primary);
      color: #FFFFFF;
    }
    .callout-kicker--teal {
      background-color: var(--color-secondary);
      color: #FFFFFF;
    }
    .callout-kicker--amber {
      background-color: #B47B1B;
      color: #FFFFFF;
    }
    .key-boxes-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 14px;
      margin-bottom: 20px;
    }
    .key-boxes-grid.is-single {
      grid-template-columns: 1fr;
    }
    @media (max-width: 900px) {
      .key-boxes-grid {
        grid-template-columns: 1fr;
      }
    }
    .method-callout {
      background-color: var(--color-secondary-subtle);
      border: 1px solid #BFE0DC;
      border-left: 4px solid var(--color-secondary);
      border-radius: var(--radius-md);
      padding: 14px 16px;
      font-size: 14px;
      line-height: 1.65;
      color: var(--color-text);
      white-space: pre-line;
    }
    .mistake-callout {
      background-color: var(--color-accent-subtle);
      border: 1px solid #EED096;
      border-left: 4px solid var(--color-accent);
      border-radius: var(--radius-md);
      padding: 14px 16px;
      font-size: 14px;
      line-height: 1.65;
      color: var(--color-text);
      white-space: pre-line;
    }
    .theory-section {
      background-color: var(--color-surface-alt);
      border: 1px solid var(--color-border-light);
      border-radius: var(--radius-md);
      padding: 16px 18px;
      margin-bottom: 12px;
    }
    .theory-section-head {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 10px;
    }
    .theory-num {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-width: 28px;
      height: 28px;
      padding: 0 7px;
      border-radius: var(--radius-sm);
      background-color: var(--color-primary);
      color: #FFFFFF;
      font-size: 12.5px;
      font-weight: 700;
      flex-shrink: 0;
    }
    .theory-heading {
      margin: 0;
      font-size: 15.5px;
      font-weight: 700;
      color: var(--color-primary);
      line-height: 1.35;
    }
    .theory-body {
      margin: 0;
      white-space: pre-line;
      font-size: 14.5px;
      line-height: 1.72;
      color: var(--color-text);
    }
    .example-callout {
      margin-top: 12px;
      background-color: var(--color-surface);
      border: 1px solid #BFE0DC;
      border-left: 4px solid var(--color-secondary);
      padding: 11px 14px;
      border-radius: var(--radius-sm);
      font-size: 14px;
      line-height: 1.65;
      white-space: pre-line;
    }
    .example-label {
      display: inline-flex;
      align-items: center;
      font-size: 11px;
      font-weight: 700;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      line-height: 1.3;
      color: var(--color-secondary-hover);
      background-color: var(--color-secondary-subtle);
      padding: 4px 9px 3px;
      border-radius: var(--radius-sm);
      margin-right: 6px;
      vertical-align: middle;
    }
  `],
  template: `
    <app-page-header
      title="Kỹ năng & Bài học lý thuyết"
      subtitle="Nắm vững cấu trúc từng phần, chiến lược làm bài và lỗi thường gặp trước khi vào luyện tập."
      breadcrumb="Kỹ năng & Bài học"
    >
      <nz-select [(ngModel)]="selectedSkill" (ngModelChange)="loadLessons()" nzPlaceHolder="Tất cả kỹ năng" nzAllowClear style="width:175px;">
        <nz-option nzValue="GRAMMAR_VOCAB" nzLabel="Grammar & Vocab"></nz-option>
        <nz-option nzValue="READING" nzLabel="Reading"></nz-option>
        <nz-option nzValue="LISTENING" nzLabel="Listening"></nz-option>
        <nz-option nzValue="WRITING" nzLabel="Writing"></nz-option>
        <nz-option nzValue="SPEAKING" nzLabel="Speaking"></nz-option>
      </nz-select>
      <nz-select [(ngModel)]="selectedLevel" (ngModelChange)="loadLessons()" nzPlaceHolder="Mức độ" nzAllowClear style="width:120px;">
        <nz-option nzValue="B1" nzLabel="B1"></nz-option>
        <nz-option nzValue="B2" nzLabel="B2"></nz-option>
      </nz-select>
    </app-page-header>

    <div class="split-layout--sidebar">
      <div class="lesson-list" role="list">
        <div *ngIf="lessons().length === 0" class="surface-panel muted-text">
          Không tìm thấy bài học phù hợp với bộ lọc hiện tại.
        </div>

        <button
          *ngFor="let l of lessons()"
          type="button"
          class="lesson-item"
          [class.is-selected]="activeLesson()?.id === l.id"
          (click)="openLesson(l.id)"
        >
          <div style="display:flex;justify-content:space-between;align-items:center;gap:6px;flex-wrap:wrap;">
            <span class="status-badge status-badge--primary">{{ l.skill }} · Part {{ l.partNumber }}</span>
            <span *ngIf="l.completed" class="status-badge status-badge--teal">Đã hoàn thành</span>
            <span *ngIf="!l.completed" class="status-badge status-badge--neutral">{{ l.estimatedLevel }}</span>
          </div>
          <div class="lesson-item-title">{{ l.title }}</div>
          <div class="muted-text" style="font-size:12.5px;">Chủ đề: {{ l.topic }}</div>
        </button>
      </div>

      <div class="surface-panel" *ngIf="activeLesson() as detail; else noSelection">
        <div style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:10px;">
          <span class="status-badge status-badge--primary">{{ detail.skill }} · Part {{ detail.partNumber }}</span>
          <span class="status-badge status-badge--neutral">Mức ước lượng: {{ detail.estimatedLevel }}</span>
          <span *ngIf="detail.completed" class="status-badge status-badge--teal">Đã hoàn thành</span>
        </div>

        <h2 style="margin:0 0 6px;font-size:21px;color:var(--color-primary);line-height:1.35;">{{ detail.title }}</h2>

        <!-- Goal / Core Takeaway Banner -->
        <div class="goal-banner">
          <div><span class="callout-kicker callout-kicker--navy">Trọng tâm bài học</span></div>
          <div>{{ detail.summary }}</div>
        </div>

        <!-- Prominent Method & Common Mistakes Summary Cards -->
        <div
          *ngIf="detail.strategyNotes || detail.commonMistakes"
          class="key-boxes-grid"
          [class.is-single]="!detail.strategyNotes || !detail.commonMistakes"
        >
          <div *ngIf="detail.strategyNotes" class="method-callout">
            <div><span class="callout-kicker callout-kicker--teal">Phương pháp làm bài cần nhớ</span></div>
            <div>{{ detail.strategyNotes }}</div>
          </div>

          <div *ngIf="detail.commonMistakes" class="mistake-callout">
            <div><span class="callout-kicker callout-kicker--amber">Bẫy thi &amp; Lỗi cần tránh</span></div>
            <div>{{ detail.commonMistakes }}</div>
          </div>
        </div>

        <!-- Structured Theory Sections -->
        <h3 class="section-heading" style="font-size:15px;margin-bottom:12px;">Nội dung lý thuyết chi tiết</h3>
        <div *ngFor="let sec of detail.sections" class="theory-section">
          <div class="theory-section-head">
            <span class="theory-num">{{ sec.sortOrder < 10 ? '0' + sec.sortOrder : sec.sortOrder }}</span>
            <h4 class="theory-heading">{{ sec.heading }}</h4>
          </div>
          <p class="theory-body">{{ sec.contentVi }}</p>
          <div *ngIf="sec.exampleEn" class="example-callout">
            <span class="example-label">Ví dụ chuẩn</span>
            <span>{{ sec.exampleEn }}</span>
          </div>
        </div>

        <div style="margin-top:20px;padding-top:16px;border-top:1px solid var(--color-border-light);">
          <label for="lessonNotes" style="display:block;font-weight:600;margin-bottom:6px;font-size:13.5px;">Ghi chú cá nhân</label>
          <textarea id="lessonNotes" nz-input rows="3" [(ngModel)]="personalNotes" placeholder="Ghi lại điểm ngữ pháp hoặc mẹo bạn cần nhớ..."></textarea>

          <div style="display:flex;gap:10px;flex-wrap:wrap;margin-top:12px;">
            <button nz-button nzType="primary" (click)="saveProgress(!detail.completed)">
              {{ detail.completed ? 'Bỏ đánh dấu hoàn thành' : 'Đánh dấu đã hoàn thành' }}
            </button>
            <button nz-button (click)="saveProgress(detail.completed)">Lưu ghi chú</button>
            <a nz-button [routerLink]="practiceRouteFor(detail.skill)" [queryParams]="practiceQueryFor(detail.skill)">
              Bắt đầu luyện tập →
            </a>
          </div>
        </div>
      </div>

      <ng-template #noSelection>
        <div class="surface-panel muted-text">Chọn một bài học bên trái để đọc nội dung lý thuyết.</div>
      </ng-template>
    </div>
  `
})
export class LessonsComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);
  lessons = signal<LessonSummary[]>([]);
  activeLesson = signal<LessonDetail | null>(null);

  selectedSkill: string | null = null;
  selectedLevel: string | null = null;
  personalNotes = '';

  ngOnInit(): void {
    const qSkill = this.route.snapshot.queryParamMap.get('skill');
    if (qSkill) this.selectedSkill = qSkill;
    this.loadLessons();
  }

  practiceRouteFor(skill: string): string {
    if (skill === 'READING' || skill === 'LISTENING') return '/reading-listening';
    if (skill === 'WRITING' || skill === 'SPEAKING') return '/practice';
    return '/exams';
  }

  practiceQueryFor(skill: string): Record<string, string> | null {
    if (skill === 'LISTENING') return { tab: 'listening' };
    if (skill === 'SPEAKING') return { tab: 'speaking' };
    if (skill === 'GRAMMAR_VOCAB') return { skill: 'GRAMMAR_VOCAB' };
    return null;
  }

  loadLessons(): void {
    this.api.getLessons({
      skill: this.selectedSkill ?? undefined,
      level: this.selectedLevel ?? undefined
    }).subscribe((list) => {
      this.lessons.set(list);
      const current = this.activeLesson();
      if (list.length > 0 && (!current || !list.some((l) => l.id === current.id))) {
        this.openLesson(list[0].id);
      } else if (list.length === 0) {
        this.activeLesson.set(null);
      }
    });
  }

  openLesson(id: number): void {
    this.api.getLesson(id).subscribe((detail) => {
      this.activeLesson.set(detail);
      this.personalNotes = detail.personalNotes ?? '';
    });
  }

  saveProgress(completed: boolean): void {
    const cur = this.activeLesson();
    if (!cur) return;
    this.api.updateLessonProgress(cur.id, completed, this.personalNotes).subscribe((updated) => {
      this.activeLesson.set(updated);
      this.loadLessons();
    });
  }
}
