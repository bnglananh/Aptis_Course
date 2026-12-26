import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { ApiService } from '../../core/api.service';
import { ExamSummary } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-exams',
  standalone: true,
  imports: [CommonModule, FormsModule, NzButtonModule, NzSelectModule, NzModalModule, PageHeaderComponent],
  styles: [`
    .exam-list {
      display: flex;
      flex-direction: column;
      gap: 14px;
    }
    .exam-row {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-lg);
      padding: 18px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 20px;
      flex-wrap: wrap;
      transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }
    .exam-row:hover {
      border-color: var(--color-primary);
      box-shadow: var(--shadow-sm);
    }
    .exam-info {
      flex: 1;
      min-width: 260px;
    }
    .exam-title {
      font-size: 16px;
      font-weight: 700;
      color: var(--color-primary);
      margin: 6px 0 4px;
    }
    .exam-actions {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
    }
  `],
  template: `
    <app-page-header
      title="Ngân hàng đề & Thi thử"
      subtitle="Luyện từng phần hoặc thi thử trọn bộ đúng thời lượng chuẩn Aptis ESOL General (Core 25p, Reading 35p, Listening 40p)."
      breadcrumb="Đề & Thi thử"
    >
      <nz-select [ngModel]="examKind()" (ngModelChange)="examKind.set($event)" nzPlaceHolder="Loại đề" style="width:205px;">
        <nz-option nzValue="ALL" nzLabel="Tất cả loại đề"></nz-option>
        <nz-option nzValue="FULL_MOCK" nzLabel="Thi thử trọn bộ (Full Mock)"></nz-option>
        <nz-option nzValue="PART_PRACTICE" nzLabel="Luyện từng Part"></nz-option>
      </nz-select>
      <nz-select [(ngModel)]="skill" (ngModelChange)="load()" nzPlaceHolder="Tất cả kỹ năng" nzAllowClear style="width:175px;">
        <nz-option nzValue="GRAMMAR_VOCAB" nzLabel="Grammar & Vocab"></nz-option>
        <nz-option nzValue="READING" nzLabel="Reading"></nz-option>
        <nz-option nzValue="LISTENING" nzLabel="Listening"></nz-option>
        <nz-option nzValue="WRITING" nzLabel="Writing"></nz-option>
        <nz-option nzValue="SPEAKING" nzLabel="Speaking"></nz-option>
      </nz-select>
      <nz-select [(ngModel)]="level" (ngModelChange)="load()" nzPlaceHolder="Mức độ" nzAllowClear style="width:120px;">
        <nz-option nzValue="B1" nzLabel="B1"></nz-option>
        <nz-option nzValue="B2" nzLabel="B2"></nz-option>
      </nz-select>
    </app-page-header>

    <div class="notice-bar">
      <strong>Cấu trúc Aptis ESOL General:</strong> Các đề <strong>Thi thử trọn bộ (Full Mock)</strong> mô phỏng đủ các Part và đúng thời lượng thật (Core 25 phút · 50 câu, Reading 35 phút · 4 Part, Listening 40 phút · 4 Part · tối đa 2 lượt nghe). Mỗi lần thi dùng bản chụp (snapshot) riêng.
    </div>

    <div class="exam-list">
      <div *ngIf="displayedExams().length === 0" class="surface-panel muted-text">
        Không tìm thấy đề phù hợp với bộ lọc hiện tại.
      </div>

      <article *ngFor="let e of displayedExams()" class="exam-row" [style.border-left]="e.examKind === 'FULL_MOCK' ? '4px solid var(--color-secondary)' : null">
        <div class="exam-info">
          <div style="display:flex;gap:8px;flex-wrap:wrap;align-items:center;">
            <span class="status-badge status-badge--primary">{{ e.skill }}</span>
            <span class="status-badge status-badge--neutral">Mức {{ e.estimatedLevel }}</span>
            <span class="status-badge" [ngClass]="e.examKind === 'FULL_MOCK' ? 'status-badge--teal' : 'status-badge--accent'">{{ e.formatLabel }}</span>
          </div>
          <h2 class="exam-title">{{ e.title }}</h2>
          <p class="muted-text" style="margin:0 0 6px;">{{ e.description }}</p>
          <div style="font-size:13px;color:var(--color-text);">
            Thời lượng tham khảo: <strong>{{ e.durationMinutes }} phút</strong> · Số câu: <strong>{{ e.questionCount }}</strong>
          </div>
        </div>

        <div class="exam-actions">
          <button nz-button (click)="openGuide(e, 'STUDY')">Chế độ Học</button>
          <button nz-button nzType="primary" (click)="openGuide(e, 'EXAM')">Chế độ Thi thử</button>
        </div>
      </article>
    </div>

    <!-- Pre-exam Instructions Modal -->
    <nz-modal
      [nzVisible]="!!pendingExam()"
      [nzTitle]="'Hướng dẫn trước khi bắt đầu — ' + (pendingMode() === 'EXAM' ? 'Chế độ Thi thử' : 'Chế độ Học')"
      (nzOnCancel)="pendingExam.set(null)"
      (nzOnOk)="confirmStart()"
      nzOkText="Bắt đầu làm bài"
      nzCancelText="Quay lại"
      [nzOkLoading]="starting()"
    >
      <ng-container *nzModalContent>
        <div *ngIf="pendingExam() as pe">
          <p style="font-weight:600;color:var(--color-primary);margin-top:0;">{{ pe.title }}</p>
          <ul style="padding-left:18px;line-height:1.75;margin-bottom:14px;">
            <li><strong>Số câu hỏi:</strong> {{ pe.questionCount }} câu ({{ pe.skill }}).</li>
            <li *ngIf="pendingMode() === 'EXAM'">
              <strong>Thời gian làm bài:</strong> {{ pe.durationMinutes }} phút, tính theo đồng hồ máy chủ. Hết giờ hệ thống sẽ tự chốt các câu đã lưu.
            </li>
            <li *ngIf="pendingMode() === 'STUDY'">
              <strong>Thời gian:</strong> Không giới hạn trong chế độ Học; bạn có thể nộp và xem lời giải chi tiết sau khi hoàn thành.
            </li>
            <li><strong>Đáp án & Transcript:</strong> Ẩn trong lúc làm bài, chỉ hiển thị sau khi nộp.</li>
            <li *ngIf="pe.skill === 'LISTENING'">
              <strong>Tai nghe & Audio:</strong> Hãy kiểm tra âm lượng thiết bị trước khi bắt đầu. Chế độ thi giới hạn số lượt phát theo cấu hình đề.
            </li>
          </ul>
          <p class="muted-text" style="margin:0;font-size:12.5px;">
            Giao diện làm bài sẽ tự ẩn thanh điều hướng bên trái để bạn tập trung hoàn toàn.
          </p>
        </div>
      </ng-container>
    </nz-modal>
  `
})
export class ExamsComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly route = inject(ActivatedRoute);

  exams = signal<ExamSummary[]>([]);
  examKind = signal<'ALL' | 'FULL_MOCK' | 'PART_PRACTICE'>('ALL');
  pendingExam = signal<ExamSummary | null>(null);
  pendingMode = signal<'STUDY' | 'EXAM'>('STUDY');
  starting = signal(false);

  displayedExams = computed(() => {
    const kind = this.examKind();
    const list = this.exams().filter((e) => kind === 'ALL' || e.examKind === kind);
    return [...list].sort((a, b) => {
      const aFull = a.examKind === 'FULL_MOCK' ? 0 : 1;
      const bFull = b.examKind === 'FULL_MOCK' ? 0 : 1;
      return aFull - bFull;
    });
  });

  skill: string | null = null;
  level: string | null = null;

  ngOnInit(): void {
    const qSkill = this.route.snapshot.queryParamMap.get('skill');
    if (qSkill) this.skill = qSkill;
    this.load();
  }

  load(): void {
    this.api.getExams({ skill: this.skill ?? undefined, level: this.level ?? undefined })
      .subscribe((list) => this.exams.set(list));
  }

  openGuide(exam: ExamSummary, mode: 'STUDY' | 'EXAM'): void {
    this.pendingExam.set(exam);
    this.pendingMode.set(mode);
  }

  confirmStart(): void {
    const exam = this.pendingExam();
    if (!exam) return;
    this.starting.set(true);
    this.api.startAttempt(exam.id, this.pendingMode()).subscribe({
      next: (attempt) => {
        this.starting.set(false);
        this.pendingExam.set(null);
        this.router.navigate(['/exams/attempt', attempt.id]);
      },
      error: () => this.starting.set(false)
    });
  }
}
