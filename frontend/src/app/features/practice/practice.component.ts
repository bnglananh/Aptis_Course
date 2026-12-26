import { Component, OnDestroy, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute } from '@angular/router';
import { NzTabsModule } from 'ng-zorro-antd/tabs';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { ApiService } from '../../core/api.service';
import { AuthService } from '../../core/auth.service';
import {
  AiFeedbackRecord,
  AiQuotaStatus,
  ParsedAiFeedback,
  SpeakingSubmission,
  TaskSummary,
  WritingSubmission
} from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';
import { AiFeedbackPanelComponent } from '../../shared/ai-feedback-panel.component';

@Component({
  selector: 'app-practice',
  standalone: true,
  imports: [CommonModule, FormsModule, NzTabsModule, NzButtonModule, NzInputModule, NzAlertModule, NzSelectModule, PageHeaderComponent, AiFeedbackPanelComponent],
  styles: [`
    .filter-row {
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
      align-items: center;
      margin-bottom: 12px;
    }
    .task-list-scroll {
      max-height: 410px;
      overflow-y: auto;
      padding-right: 4px;
    }
    .task-selector {
      width: 100%;
      text-align: left;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-left: 3px solid transparent;
      border-radius: var(--radius-md);
      padding: 12px 14px;
      margin-bottom: 10px;
      cursor: pointer;
    }
    .task-selector.is-selected {
      border-color: var(--color-primary);
      border-left-color: var(--color-primary);
      background-color: var(--color-primary-subtle);
    }
    .speaking-step-bar {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
      margin-bottom: 14px;
    }
    .topic-pill-grid {
      display: grid;
      grid-template-columns: repeat(6, 1fr);
      gap: 8px;
      margin-bottom: 14px;
    }
    .topic-pill {
      text-align: left;
      padding: 9px 11px;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      cursor: pointer;
      transition: border-color 0.15s ease, background-color 0.15s ease;
    }
    .topic-pill:hover {
      border-color: var(--color-primary);
    }
    .topic-pill.is-active {
      border-color: var(--color-primary);
      background-color: var(--color-primary-subtle);
      box-shadow: inset 3px 0 0 var(--color-primary);
    }
    .topic-pill-title {
      font-size: 13px;
      font-weight: 600;
      color: var(--color-primary);
      line-height: 1.3;
    }
    .topic-pill-sub {
      font-size: 11px;
      color: var(--color-text-secondary);
      margin-top: 2px;
    }
    .part-stepper {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 10px;
      margin-bottom: 0;
    }
    .speaking-desk {
      display: grid;
      grid-template-columns: 1.45fr 1fr;
      gap: 20px;
      align-items: start;
      margin-top: 18px;
    }
    .speaking-recorder-sticky {
      position: sticky;
      top: 20px;
    }
    .speaking-images-grid {
      display: grid;
      grid-template-columns: 1fr;
      gap: 14px;
      margin: 14px 0 16px;
    }
    .speaking-images-grid.is-pair {
      grid-template-columns: repeat(2, 1fr);
    }
    .speaking-photo-card {
      margin: 0;
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      overflow: hidden;
      background-color: var(--color-surface-alt);
    }
    .speaking-photo-card img {
      display: block;
      width: 100%;
      aspect-ratio: 16 / 10;
      max-height: 430px;
      object-fit: cover;
    }
    .speaking-images-grid.is-pair .speaking-photo-card img {
      aspect-ratio: 4 / 3;
      max-height: 300px;
    }
    .speaking-photo-card figcaption {
      padding: 9px 12px;
      font-size: 12.5px;
      font-weight: 500;
      color: var(--color-text-secondary);
      border-top: 1px solid var(--color-border-light);
      background-color: var(--color-surface);
    }
    .part-step-btn {
      padding: 9px 10px;
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      background-color: var(--color-surface);
      text-align: center;
      cursor: pointer;
      font-size: 12.5px;
      font-weight: 600;
      color: var(--color-text);
      transition: border-color 0.15s ease, background-color 0.15s ease;
    }
    .part-step-btn:hover {
      border-color: var(--color-primary);
    }
    .part-step-btn.is-active {
      background-color: var(--color-primary);
      border-color: var(--color-primary);
      color: #FFFFFF;
    }
    .part-step-sub {
      display: block;
      font-size: 11px;
      font-weight: 400;
      opacity: 0.85;
      margin-top: 2px;
    }
    .outline-box {
      margin-top: 12px;
      padding: 14px 16px;
      border: 1px solid #BFE0DC;
      border-left: 4px solid var(--color-secondary);
      border-radius: var(--radius-md);
      background-color: var(--color-secondary-subtle);
    }
    .outline-steps {
      margin: 8px 0 10px;
      padding-left: 18px;
      font-size: 13.5px;
      line-height: 1.65;
      color: var(--color-text);
    }
    .outline-frames {
      font-size: 13px;
      line-height: 1.65;
      color: var(--color-primary);
      background-color: var(--color-surface);
      border: 1px solid #CBD7E6;
      border-left: 3px solid var(--color-primary);
      border-radius: var(--radius-sm);
      padding: 10px 12px;
      white-space: pre-line;
      font-weight: 500;
    }
    .writing-workspace {
      display: grid;
      grid-template-columns: 310px 1fr;
      gap: 20px;
      align-items: start;
    }
    .writing-list-scroll {
      max-height: 540px;
      overflow-y: auto;
      padding-right: 4px;
    }
    .writing-textarea {
      width: 100%;
      min-height: 310px !important;
      padding: 14px 16px !important;
      font-size: 15px !important;
      line-height: 1.75 !important;
      resize: vertical;
    }
    .writing-actions-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 10px;
      margin-top: 14px;
      flex-wrap: wrap;
    }
    .exam-sim-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      flex-wrap: wrap;
      padding: 10px 14px;
      margin-bottom: 14px;
      border-radius: var(--radius-md);
      border: 1px solid #CBD7E6;
      border-left: 4px solid var(--color-primary);
      background-color: var(--color-primary-subtle);
    }
    .exam-sim-bar.is-speaking {
      border-color: #BFE0DC;
      border-left-color: var(--color-secondary);
      background-color: var(--color-secondary-subtle);
    }
    .exam-sim-bar.is-prep {
      border-color: #EED096;
      border-left-color: var(--color-accent);
      background-color: var(--color-accent-subtle);
    }
    .sim-clock {
      font-variant-numeric: tabular-nums;
      font-size: 16px;
      font-weight: 700;
      color: var(--color-primary);
      padding: 2px 10px;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-sm);
    }
    @media (max-width: 1120px) {
      .topic-pill-grid {
        grid-template-columns: repeat(3, 1fr);
      }
      .speaking-desk {
        grid-template-columns: 1fr;
      }
      .speaking-recorder-sticky {
        position: static;
      }
    }
    @media (max-width: 992px) {
      .writing-workspace {
        grid-template-columns: 1fr;
      }
      .writing-list-scroll {
        max-height: 300px;
      }
    }
    @media (max-width: 640px) {
      .topic-pill-grid {
        grid-template-columns: repeat(2, 1fr);
      }
      .part-stepper {
        grid-template-columns: repeat(2, 1fr);
      }
      .speaking-images-grid.is-pair {
        grid-template-columns: 1fr;
      }
    }
  `],
  template: `
    <app-page-header
      title="Luyện Writing & Speaking với AI"
      subtitle="Nộp bài viết hoặc ghi âm bài nói để nhận phản hồi tham khảo theo rubric nội bộ (0–4)."
      breadcrumb="Writing & Speaking"
    >
      <div *ngIf="quota() as q" class="status-badge status-badge--neutral" style="padding:6px 12px;font-size:12.5px;">
        Hạn mức AI hôm nay: Writing {{ q.writingUsedToday }}/{{ q.writingDailyLimit }} · Speaking {{ q.speakingUsedToday }}/{{ q.speakingDailyLimit }}
      </div>
    </app-page-header>

    <div *ngIf="!auth.currentUser()?.aiConsentAccepted" class="notice-bar">
      <strong>Xác nhận quyền riêng tư AI:</strong>
      Nội dung bài viết hoặc bản chép lời nói sẽ được gửi tới nhà cung cấp AI ({{ quota()?.provider ?? 'cấu hình máy chủ' }}) để tạo nhận xét luyện tập. Nếu không đồng ý, bạn vẫn có thể học lý thuyết, từ vựng và làm đề khách quan bình thường.
      <div style="margin-top:8px;">
        <button nz-button nzType="primary" nzSize="small" (click)="acceptConsent()">Tôi hiểu và đồng ý dùng phản hồi AI</button>
      </div>
    </div>

    <nz-alert *ngIf="errorMsg()" nzType="error" [nzMessage]="errorMsg()!" nzShowIcon nzCloseable (nzOnClose)="errorMsg.set(null)" style="margin-bottom:14px;"></nz-alert>

    <nz-tabset [(nzSelectedIndex)]="selectedTabIndex">
      <!-- WRITING -->
      <nz-tab nzTitle="Luyện Writing">
        <div class="writing-workspace">
          <!-- Left column: compact prompt selector -->
          <section class="surface-panel">
            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;gap:8px;flex-wrap:wrap;">
              <h2 class="section-heading" style="margin:0;">1. Chọn đề Writing</h2>
              <span class="muted-text" style="font-size:12px;">{{ filteredWritingTasks().length }}/{{ writingTasks().length }} đề</span>
            </div>

            <div class="filter-row">
              <nz-select [ngModel]="writingPartFilter()" (ngModelChange)="writingPartFilter.set($event)" style="width:100%;" nzPlaceHolder="Tất cả Part">
                <nz-option [nzValue]="0" nzLabel="Tất cả Part"></nz-option>
                <nz-option [nzValue]="1" nzLabel="Part 1 (1–5 từ)"></nz-option>
                <nz-option [nzValue]="2" nzLabel="Part 2 (20–30 từ)"></nz-option>
                <nz-option [nzValue]="3" nzLabel="Part 3 (3 câu chat)"></nz-option>
                <nz-option [nzValue]="4" nzLabel="Part 4 (2 Email)"></nz-option>
              </nz-select>
              <nz-select [ngModel]="writingTopicFilter()" (ngModelChange)="writingTopicFilter.set($event)" style="width:100%;" nzPlaceHolder="Tất cả chủ đề">
                <nz-option nzValue="" nzLabel="Tất cả chủ đề"></nz-option>
                <nz-option *ngFor="let tp of writingTopics()" [nzValue]="tp" [nzLabel]="topicLabel(tp)"></nz-option>
              </nz-select>
            </div>

            <div class="writing-list-scroll">
              <div *ngIf="filteredWritingTasks().length === 0" class="muted-text" style="padding:12px 0;">
                Không có đề Writing phù hợp với bộ lọc hiện tại.
              </div>
              <button
                *ngFor="let t of filteredWritingTasks()"
                type="button"
                class="task-selector"
                [class.is-selected]="selectedWritingTask()?.questionId === t.questionId"
                (click)="selectWritingTask(t)"
              >
                <div style="display:flex;gap:6px;align-items:center;margin-bottom:6px;flex-wrap:wrap;">
                  <span class="status-badge status-badge--primary">Part {{ t.partNumber }}</span>
                  <span class="status-badge status-badge--teal">{{ topicLabel(t.topic) }}</span>
                  <span class="status-badge status-badge--neutral">{{ t.estimatedLevel }}</span>
                </div>
                <div style="font-size:13px;color:var(--color-text);display:-webkit-box;-webkit-line-clamp:3;-webkit-box-orient:vertical;overflow:hidden;">
                  {{ t.prompt }}
                </div>
              </button>
            </div>
          </section>

          <!-- Right column: wide exam-style writing desk -->
          <section class="surface-panel" *ngIf="selectedWritingTask() as task">
            <!-- Optional 50-minute Writing Exam Timer -->
            <div class="exam-sim-bar">
              <div style="display:flex;align-items:center;gap:10px;flex-wrap:wrap;">
                <strong style="font-size:13.5px;color:var(--color-primary);">Đồng hồ thi thử Writing (50 phút · 4 Part)</strong>
                <span class="sim-clock">{{ formatClock(writingTimerSeconds()) }}</span>
              </div>
              <div style="display:flex;gap:8px;flex-wrap:wrap;">
                <button nz-button nzSize="small" [nzType]="writingTimerRunning() ? 'default' : 'primary'" (click)="toggleWritingTimer()">
                  {{ writingTimerRunning() ? 'Tạm dừng' : (writingTimerSeconds() < 3000 ? 'Tiếp tục' : 'Bắt đầu 50 phút') }}
                </button>
                <button nz-button nzSize="small" (click)="resetWritingTimer()">Đặt lại</button>
              </div>
            </div>

            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;flex-wrap:wrap;gap:8px;">
              <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;">
                <h2 class="section-heading" style="margin:0;">2. Bài viết của bạn</h2>
                <span class="status-badge status-badge--primary">Writing Part {{ task.partNumber }}</span>
                <span class="status-badge status-badge--teal">{{ topicLabel(task.topic) }}</span>
              </div>
              <span class="muted-text" style="font-size:13px;">{{ writingStatusMsg() }}</span>
            </div>

            <div class="reading-passage" style="margin-bottom:14px;font-size:14px;padding:12px 16px;">{{ task.prompt }}</div>

            <div style="display:flex;justify-content:space-between;align-items:center;font-size:13.5px;margin-bottom:8px;flex-wrap:wrap;gap:8px;">
              <span>Số từ hiện tại: <strong style="color:var(--color-primary);">{{ countWords(writingContent) }}</strong></span>
              <span *ngIf="task.wordLimitMin" class="muted-text">
                Gợi ý chuẩn Aptis: <strong>{{ task.wordLimitMin }}–{{ task.wordLimitMax }} từ</strong>
                <ng-container *ngIf="task.partNumber === 1"> (5 câu × 1–5 từ/câu)</ng-container>
                <ng-container *ngIf="task.partNumber === 3"> (3 câu chat × 30–40 từ/câu)</ng-container>
                <ng-container *ngIf="task.partNumber === 4"> (Email 1 ~50 từ + Email 2: 120–150 từ)</ng-container>
                · không chặn nhập
              </span>
            </div>

            <textarea
              nz-input
              class="writing-textarea"
              rows="13"
              [(ngModel)]="writingContent"
              placeholder="Nhập bài viết tiếng Anh tại đây..."
            ></textarea>

            <div class="writing-actions-bar">
              <div style="display:flex;gap:10px;flex-wrap:wrap;">
                <button nz-button (click)="saveWriting(false)" [nzLoading]="savingWriting()">Lưu nháp</button>
                <button nz-button nzType="primary" (click)="saveAndGradeWriting()" [nzLoading]="gradingWriting()">Nộp bài &amp; Nhận phản hồi AI</button>
              </div>
              <button nz-button (click)="startNewWritingDraft()">Tạo lần viết mới</button>
            </div>
          </section>
        </div>

        <!-- Full-width AI Feedback & History below -->
        <section class="surface-panel" style="margin-top:20px;">
          <h2 class="section-heading">Phản hồi AI &amp; Lịch sử bài viết</h2>
          <div *ngIf="!activeWritingFeedback()" class="muted-text" style="margin-bottom:16px;">
            Sau khi nộp bài, kết quả nhận xét chi tiết (điểm mạnh, lỗi cần sửa, gợi ý B1/B2) sẽ hiển thị rộng rãi tại đây.
          </div>

          <div *ngIf="activeWritingSubmission() as sub" style="margin-bottom:14px;">
            <div style="font-size:13px;font-weight:600;color:var(--color-primary);margin-bottom:6px;">
              Nội dung bài đã nộp (Part {{ sub.partNumber }} · {{ sub.wordCount }} từ)
            </div>
            <div class="reading-passage" style="font-size:14px;">{{ sub.content }}</div>
          </div>

          <app-ai-feedback-panel [feedback]="activeWritingFeedback()" (report)="reportFeedback($event)"></app-ai-feedback-panel>

          <div style="margin-top:20px;padding-top:14px;border-top:1px solid var(--color-border-light);">
            <h3 style="font-size:14px;font-weight:600;color:var(--color-primary);margin:0 0 10px;">Các bài đã viết gần đây</h3>
            <div *ngIf="writingHistory().length === 0" class="muted-text">Chưa có bài viết nào được lưu.</div>
            <div *ngFor="let s of writingHistory()" style="display:flex;justify-content:space-between;align-items:center;padding:8px 0;border-bottom:1px solid var(--color-border-light);gap:8px;">
              <div style="font-size:13.5px;">
                <strong>Part {{ s.partNumber }}</strong> · {{ s.wordCount }} từ ·
                <span class="status-badge" [ngClass]="s.status === 'SUBMITTED' ? 'status-badge--teal' : 'status-badge--accent'">{{ s.status }}</span>
              </div>
              <button nz-button nzSize="small" (click)="loadWritingFeedback(s)">Xem phản hồi</button>
            </div>
          </div>
        </section>
      </nz-tab>

      <!-- SPEAKING -->
      <nz-tab nzTitle="Luyện Speaking">
        <div class="notice-bar">
          <strong>Giới hạn đánh giá Speaking:</strong> Khi chấm từ bản chép lời (transcript), AI chỉ đánh giá nội dung, mạch lạc, từ vựng và ngữ pháp — <strong>không chấm hay kết luận phát âm, ngữ điệu</strong>. Bản ghi âm được lưu riêng tư và bạn có thể xóa bất cứ lúc nào.
        </div>

        <!-- Top full-width selector: 12 Topics + 4-Part Stepper -->
        <section class="surface-panel">
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;gap:8px;flex-wrap:wrap;">
            <h2 class="section-heading" style="margin:0;">1. Chọn Chủ đề Speaking (Đủ {{ speakingTopicSets().length }} Chủ đề × 4 Part)</h2>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <button
                *ngIf="!speakingBrowseAll() && activeSpeakingTopic()"
                nz-button
                nzSize="small"
                [nzType]="speakingMockActive() ? 'default' : 'primary'"
                (click)="speakingMockActive() ? stopSpeakingMock() : startSpeakingMock()"
              >
                {{ speakingMockActive() ? 'Dừng thi thử 4 Part' : 'Thi thử 4 Part liên hoàn (~12p)' }}
              </button>
              <button nz-button nzSize="small" (click)="speakingBrowseAll.set(!speakingBrowseAll())">
                {{ speakingBrowseAll() ? 'Quay lại ôn theo Chủ đề (4 Part)' : 'Xem tất cả ' + speakingTasks().length + ' đề lẻ' }}
              </button>
            </div>
          </div>

          <!-- Live 4-Part Continuous Speaking Mock Bar -->
          <div
            *ngIf="speakingMockActive()"
            class="exam-sim-bar"
            [class.is-prep]="speakingMockPhase() === 'PREP'"
            [class.is-speaking]="speakingMockPhase() === 'SPEAK'"
          >
            <div style="display:flex;align-items:center;gap:10px;flex-wrap:wrap;">
              <span class="status-badge status-badge--primary">Part {{ activeSpeakingPart() }} / 4</span>
              <strong style="font-size:13.5px;color:var(--color-primary);">
                {{ speakingMockPhase() === 'PREP' ? 'Thời gian chuẩn bị (Nháp ý)' : (speakingMockPhase() === 'SPEAK' ? 'Đang nói — Hãy bấm Ghi âm!' : 'Đã hoàn thành trọn bộ 4 Part!') }}
              </strong>
              <span class="sim-clock" *ngIf="speakingMockPhase() !== 'DONE'">{{ formatClock(speakingMockSeconds()) }}</span>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <button *ngIf="speakingMockPhase() !== 'DONE'" nz-button nzSize="small" (click)="advanceSpeakingMockPhase()">
                {{ speakingMockPhase() === 'PREP' ? 'Bỏ qua nháp → Nói ngay' : (activeSpeakingPart() < 4 ? 'Sang Part ' + (activeSpeakingPart() + 1) + ' →' : 'Kết thúc') }}
              </button>
              <button nz-button nzSize="small" (click)="stopSpeakingMock()">Thoát chế độ liên hoàn</button>
            </div>
          </div>

          <!-- Structured 12-Topic × 4-Part Studio Mode -->
          <ng-container *ngIf="!speakingBrowseAll(); else allSpeakingList">
            <div class="topic-pill-grid">
              <button
                *ngFor="let tp of speakingTopicSets()"
                type="button"
                class="topic-pill"
                [class.is-active]="activeSpeakingTopic() === tp.key"
                (click)="selectSpeakingTopicSet(tp.key)"
              >
                <div class="topic-pill-title">{{ tp.label }}</div>
                <div class="topic-pill-sub">4 Part · Có ảnh</div>
              </button>
            </div>

            <div class="part-stepper" *ngIf="activeSpeakingTopic()">
              <button
                *ngFor="let p of [1, 2, 3, 4]"
                type="button"
                class="part-step-btn"
                [class.is-active]="activeSpeakingPart() === p"
                (click)="selectSpeakingTopicPart(p)"
              >
                Part {{ p }}
                <span class="part-step-sub">{{ p === 1 ? '30s · Cá nhân' : (p === 2 ? '45s · 1 ảnh' : (p === 3 ? '45s · 2 ảnh' : '2p · Trừu tượng')) }}</span>
              </button>
            </div>
          </ng-container>

          <!-- Fallback flat filter list for all Speaking prompts -->
          <ng-template #allSpeakingList>
            <div class="filter-row">
              <nz-select [ngModel]="speakingPartFilter()" (ngModelChange)="speakingPartFilter.set($event)" style="min-width:140px;" nzPlaceHolder="Tất cả Part">
                <nz-option [nzValue]="0" nzLabel="Tất cả Part"></nz-option>
                <nz-option [nzValue]="1" nzLabel="Part 1 (30s)"></nz-option>
                <nz-option [nzValue]="2" nzLabel="Part 2 (Mô tả ảnh)"></nz-option>
                <nz-option [nzValue]="3" nzLabel="Part 3 (So sánh 2 ảnh)"></nz-option>
                <nz-option [nzValue]="4" nzLabel="Part 4 (2 phút)"></nz-option>
              </nz-select>
              <nz-select [ngModel]="speakingTopicFilter()" (ngModelChange)="speakingTopicFilter.set($event)" style="min-width:190px;" nzPlaceHolder="Tất cả chủ đề">
                <nz-option nzValue="" nzLabel="Tất cả chủ đề"></nz-option>
                <nz-option *ngFor="let tp of speakingTopics()" [nzValue]="tp" [nzLabel]="topicLabel(tp)"></nz-option>
              </nz-select>
            </div>

            <div class="task-list-scroll">
              <div *ngIf="filteredSpeakingTasks().length === 0" class="muted-text" style="padding:12px 0;">
                Không có câu hỏi Speaking phù hợp với bộ lọc hiện tại.
              </div>
              <button
                *ngFor="let t of filteredSpeakingTasks()"
                type="button"
                class="task-selector"
                [class.is-selected]="selectedSpeakingTask()?.questionId === t.questionId"
                (click)="selectedSpeakingTask.set(t)"
              >
                <div style="display:flex;gap:8px;align-items:center;margin-bottom:6px;flex-wrap:wrap;">
                  <span class="status-badge status-badge--primary">Speaking Part {{ t.partNumber }}</span>
                  <span class="status-badge status-badge--teal">{{ topicLabel(t.topic) }}</span>
                  <span class="status-badge status-badge--neutral">{{ t.estimatedLevel }}</span>
                  <span class="muted-text" style="font-size:12px;">Chuẩn bị {{ t.prepSeconds ?? 10 }}s · Trả lời {{ t.speakSeconds ?? 30 }}s</span>
                </div>
                <div style="white-space:pre-line;font-size:13.5px;color:var(--color-text);">{{ t.prompt }}</div>
              </button>
            </div>
          </ng-template>
        </section>

        <!-- Balanced 2-Column Speaking Desk: Wide Photo & Prompt (left) + Sticky Recorder (right) -->
        <div class="speaking-desk" *ngIf="selectedSpeakingTask() as st">
          <section class="surface-panel">
            <div style="display:flex;gap:8px;align-items:center;margin-bottom:10px;flex-wrap:wrap;">
              <span class="status-badge status-badge--primary">Speaking Part {{ st.partNumber }}</span>
              <span class="status-badge status-badge--teal">{{ topicLabel(st.topic) }}</span>
              <span class="status-badge status-badge--neutral">{{ st.estimatedLevel }}</span>
              <span class="muted-text" style="font-size:12.5px;">Chuẩn bị {{ st.prepSeconds ?? 10 }}s · Trả lời {{ st.speakSeconds ?? 30 }}s</span>
            </div>

            <!-- Large Exam Photographs for Part 2 (1 wide photo) & Part 3 (2 side-by-side photos) -->
            <div *ngIf="selectedSpeakingImages().length > 0" class="speaking-images-grid" [class.is-pair]="selectedSpeakingImages().length === 2">
              <figure *ngFor="let img of selectedSpeakingImages()" class="speaking-photo-card">
                <img [src]="img.url" [alt]="img.caption" loading="lazy" />
                <figcaption>{{ img.caption }}</figcaption>
              </figure>
            </div>

            <div style="white-space:pre-line;font-size:14.5px;line-height:1.72;color:var(--color-text);">{{ st.prompt }}</div>

            <!-- Tailored Speaking Framework / Sườn ôn for active Part -->
            <div class="outline-box" *ngIf="speakingFramework(st.partNumber) as fw">
              <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;">
                <strong style="font-size:13.5px;color:var(--color-primary);">Sườn ôn chuẩn {{ fw.title }} ({{ fw.target }})</strong>
                <button nz-button nzSize="small" (click)="showSpeakingOutline.set(!showSpeakingOutline())">
                  {{ showSpeakingOutline() ? 'Ẩn sườn ôn' : 'Hiện sườn ôn' }}
                </button>
              </div>
              <ng-container *ngIf="showSpeakingOutline()">
                <ol class="outline-steps">
                  <li *ngFor="let step of fw.steps">{{ step }}</li>
                </ol>
                <div class="outline-frames">{{ fw.frames }}</div>
              </ng-container>
            </div>
          </section>

          <section class="surface-panel speaking-recorder-sticky">
            <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;flex-wrap:wrap;gap:8px;">
              <h2 class="section-heading" style="margin:0;">2. Kiểm tra mic &amp; Ghi âm</h2>
              <span class="status-badge" [ngClass]="speakingStateClass()">Trạng thái: {{ speakingStateLabel() }}</span>
            </div>

            <div class="speaking-step-bar">
              <button nz-button (click)="checkMicrophone()">Kiểm tra Microphone</button>
              <button nz-button nzType="primary" [disabled]="recording()" (click)="startRecording()">Bắt đầu ghi âm</button>
              <button nz-button nzDanger [disabled]="!recording()" (click)="stopRecording()">Kết thúc ghi âm ({{ recordSeconds() }}s)</button>
            </div>

            <nz-alert *ngIf="micError()" nzType="error" [nzMessage]="micError()!" nzShowIcon style="margin-bottom:10px;"></nz-alert>
            <p *ngIf="micStatus() && !micError()" class="muted-text" style="margin:0 0 10px;">{{ micStatus() }}</p>

            <div *ngIf="localAudioUrl()" style="margin-top:12px;padding:12px;background:var(--color-surface-alt);border:1px solid var(--color-border-light);border-radius:var(--radius-md);">
              <div style="font-size:13px;font-weight:600;margin-bottom:6px;">Nghe lại bản ghi (Chế độ luyện tập)</div>
              <audio [src]="localAudioUrl()!" controls style="width:100%;"></audio>
              <div style="margin-top:10px;">
                <button nz-button nzType="primary" (click)="uploadRecordedAudio()" [nzLoading]="uploadingAudio()">Tải lên bản ghi riêng tư</button>
              </div>
            </div>

            <div *ngIf="currentSpeakingSub() as sub" style="margin-top:16px;padding-top:14px;border-top:1px solid var(--color-border-light);">
              <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;flex-wrap:wrap;gap:8px;">
                <strong>Bản ghi #{{ sub.id }}</strong>
                <div style="display:flex;gap:8px;">
                  <button nz-button nzSize="small" (click)="transcribeCurrentSpeaking()" [nzLoading]="transcribing()">Tạo bản chép (STT)</button>
                  <button nz-button nzSize="small" nzDanger *ngIf="sub.audioAssetId" (click)="deleteCurrentAudio()">Xóa tệp audio</button>
                </div>
              </div>

              <p *ngIf="sub.sttConfidenceNote" class="muted-text" style="margin:0 0 8px;">{{ sub.sttConfidenceNote }}</p>

              <label for="spTranscript" style="display:block;font-weight:600;font-size:13px;margin-bottom:6px;">
                Bản chép lời (Chế độ học cho phép sửa lỗi nhận dạng trước khi chấm AI)
              </label>
              <textarea id="spTranscript" nz-input rows="4" [(ngModel)]="editableTranscript" placeholder="Bấm Tạo bản chép (STT) sau khi tải audio..."></textarea>

              <div style="display:flex;gap:8px;margin-top:10px;flex-wrap:wrap;">
                <button nz-button (click)="saveEditedTranscript()">Lưu bản chỉnh (v{{ sub.transcriptVersion }})</button>
                <button nz-button nzType="primary" (click)="gradeCurrentSpeaking()" [nzLoading]="gradingSpeaking()">Gửi chấm AI theo Transcript</button>
              </div>
            </div>
          </section>
        </div>

        <!-- Full-width AI Feedback panel below -->
        <section class="surface-panel" style="margin-top:18px;">
          <h2 class="section-heading">Phản hồi AI cho Speaking (Theo Transcript)</h2>
          <div *ngIf="!activeSpeakingFeedback()" class="muted-text">
              Thực hiện lần lượt: Kiểm tra mic → Ghi âm → Tải lên → Tạo bản chép (STT) → Gửi chấm AI.
            </div>
            <app-ai-feedback-panel [feedback]="activeSpeakingFeedback()" (report)="reportFeedback($event)"></app-ai-feedback-panel>
        </section>
      </nz-tab>
    </nz-tabset>
  `
})
export class PracticeComponent implements OnInit, OnDestroy {
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);
  readonly auth = inject(AuthService);

  selectedTabIndex = 0;
  quota = signal<AiQuotaStatus | null>(null);
  errorMsg = signal<string | null>(null);

  // Writing
  writingTasks = signal<TaskSummary[]>([]);
  writingPartFilter = signal<number>(0);
  writingTopicFilter = signal<string>('');
  writingTopics = computed(() => Array.from(new Set(this.writingTasks().map((t) => (t.topic || '').toLowerCase()).filter(Boolean))).sort());
  filteredWritingTasks = computed(() => {
    const part = this.writingPartFilter();
    const topic = this.writingTopicFilter();
    return this.writingTasks().filter((t) =>
      (part === 0 || t.partNumber === part) &&
      (!topic || (t.topic || '').toLowerCase() === topic)
    );
  });
  selectedWritingTask = signal<TaskSummary | null>(null);
  writingHistory = signal<WritingSubmission[]>([]);
  currentWritingId = signal<number | null>(null);
  writingContent = '';
  writingStatusMsg = signal('Chưa lưu');
  savingWriting = signal(false);
  gradingWriting = signal(false);
  activeWritingSubmission = signal<WritingSubmission | null>(null);
  activeWritingFeedback = signal<{ record: AiFeedbackRecord; parsed: ParsedAiFeedback } | null>(null);

  // Speaking
  speakingTasks = signal<TaskSummary[]>([]);
  speakingBrowseAll = signal(false);
  showSpeakingOutline = signal(true);
  activeSpeakingTopic = signal<string>('travel');
  activeSpeakingPart = signal<number>(1);
  speakingPartFilter = signal<number>(0);
  speakingTopicFilter = signal<string>('');
  speakingTopics = computed(() => Array.from(new Set(this.speakingTasks().map((t) => (t.topic || '').toLowerCase()).filter(Boolean))).sort());
  speakingTopicSets = computed(() => {
    const core = [
      'travel', 'education', 'health', 'food', 'work', 'housing',
      'environment', 'hobbies', 'technology', 'community', 'family', 'shopping'
    ];
    const all = this.speakingTasks();
    return core
      .filter((key) => [1, 2, 3, 4].every((p) => all.some((t) => (t.topic || '').toLowerCase() === key && t.partNumber === p)))
      .map((key) => ({ key, label: this.topicLabel(key) }));
  });
  filteredSpeakingTasks = computed(() => {
    const part = this.speakingPartFilter();
    const topic = this.speakingTopicFilter();
    return this.speakingTasks().filter((t) =>
      (part === 0 || t.partNumber === part) &&
      (!topic || (t.topic || '').toLowerCase() === topic)
    );
  });
  selectedSpeakingTask = signal<TaskSummary | null>(null);
  selectedSpeakingImages = computed<{ url: string; caption: string }[]>(() => {
    const raw = this.selectedSpeakingTask()?.payloadJson;
    if (!raw) return [];
    try {
      const parsed = JSON.parse(raw);
      return Array.isArray(parsed?.images) ? parsed.images : [];
    } catch {
      return [];
    }
  });
  currentSpeakingSub = signal<SpeakingSubmission | null>(null);
  activeSpeakingFeedback = signal<{ record: AiFeedbackRecord; parsed: ParsedAiFeedback } | null>(null);
  editableTranscript = '';
  micStatus = signal<string | null>(null);
  micError = signal<string | null>(null);
  recording = signal(false);
  recordSeconds = signal(0);
  localAudioUrl = signal<string | null>(null);
  uploadingAudio = signal(false);
  transcribing = signal(false);
  gradingSpeaking = signal(false);

  private mediaRecorder: MediaRecorder | null = null;
  private audioChunks: Blob[] = [];
  private recordedBlob: Blob | null = null;
  private recordTimer: ReturnType<typeof setInterval> | null = null;

  // Writing 50-minute optional exam timer
  writingTimerSeconds = signal(50 * 60);
  writingTimerRunning = signal(false);
  private writingTimerHandle: ReturnType<typeof setInterval> | null = null;

  // Speaking 4-Part continuous auto-flow mock
  speakingMockActive = signal(false);
  speakingMockPhase = signal<'PREP' | 'SPEAK' | 'DONE'>('PREP');
  speakingMockSeconds = signal(0);
  private speakingMockHandle: ReturnType<typeof setInterval> | null = null;

  ngOnDestroy(): void {
    if (this.recordTimer) clearInterval(this.recordTimer);
    if (this.writingTimerHandle) clearInterval(this.writingTimerHandle);
    if (this.speakingMockHandle) clearInterval(this.speakingMockHandle);
  }

  formatClock(totalSec: number): string {
    const s = Math.max(0, totalSec);
    const m = Math.floor(s / 60);
    const rem = s % 60;
    return `${String(m).padStart(2, '0')}:${String(rem).padStart(2, '0')}`;
  }

  toggleWritingTimer(): void {
    if (this.writingTimerRunning()) {
      if (this.writingTimerHandle) clearInterval(this.writingTimerHandle);
      this.writingTimerHandle = null;
      this.writingTimerRunning.set(false);
      return;
    }
    this.writingTimerRunning.set(true);
    this.writingTimerHandle = setInterval(() => {
      const next = this.writingTimerSeconds() - 1;
      if (next <= 0) {
        this.writingTimerSeconds.set(0);
        this.toggleWritingTimer();
      } else {
        this.writingTimerSeconds.set(next);
      }
    }, 1000);
  }

  resetWritingTimer(): void {
    if (this.writingTimerHandle) clearInterval(this.writingTimerHandle);
    this.writingTimerHandle = null;
    this.writingTimerRunning.set(false);
    this.writingTimerSeconds.set(50 * 60);
  }

  startSpeakingMock(): void {
    if (!this.activeSpeakingTopic()) return;
    this.stopSpeakingMock();
    this.speakingMockActive.set(true);
    this.selectSpeakingTopicPart(1);
    this.beginSpeakingMockStep(1, 'PREP');
  }

  private beginSpeakingMockStep(part: number, phase: 'PREP' | 'SPEAK'): void {
    if (this.speakingMockHandle) clearInterval(this.speakingMockHandle);
    this.selectSpeakingTopicPart(part);
    const task = this.selectedSpeakingTask();
    const prepSec = task?.prepSeconds ?? (part === 4 ? 60 : 10);
    const speakSec = task?.speakSeconds ?? (part === 1 ? 30 : part === 4 ? 120 : 45);
    this.speakingMockPhase.set(phase);
    this.speakingMockSeconds.set(phase === 'PREP' ? prepSec : speakSec);
    this.speakingMockHandle = setInterval(() => {
      const next = this.speakingMockSeconds() - 1;
      if (next <= 0) {
        this.advanceSpeakingMockPhase();
      } else {
        this.speakingMockSeconds.set(next);
      }
    }, 1000);
  }

  advanceSpeakingMockPhase(): void {
    const part = this.activeSpeakingPart();
    const phase = this.speakingMockPhase();
    if (phase === 'PREP') {
      this.beginSpeakingMockStep(part, 'SPEAK');
    } else if (phase === 'SPEAK') {
      if (part < 4) {
        this.beginSpeakingMockStep(part + 1, 'PREP');
      } else {
        if (this.speakingMockHandle) clearInterval(this.speakingMockHandle);
        this.speakingMockHandle = null;
        this.speakingMockPhase.set('DONE');
        this.speakingMockSeconds.set(0);
      }
    }
  }

  stopSpeakingMock(): void {
    if (this.speakingMockHandle) clearInterval(this.speakingMockHandle);
    this.speakingMockHandle = null;
    this.speakingMockActive.set(false);
  }

  ngOnInit(): void {
    if (this.route.snapshot.queryParamMap.get('tab') === 'speaking') {
      this.selectedTabIndex = 1;
    }
    this.loadQuota();
    this.api.getWritingTasks().subscribe((t) => {
      this.writingTasks.set(t);
      if (t.length > 0) this.selectedWritingTask.set(t[0]);
    });
    this.api.getMyWritingSubmissions().subscribe((list) => this.writingHistory.set(list));
    this.api.getSpeakingTasks().subscribe((t) => {
      this.speakingTasks.set(t);
      const sets = this.speakingTopicSets();
      if (sets.length > 0) {
        this.selectSpeakingTopicSet(sets[0].key);
      } else if (t.length > 0) {
        this.selectedSpeakingTask.set(t[0]);
      }
    });
  }

  selectSpeakingTopicSet(topicKey: string): void {
    this.activeSpeakingTopic.set(topicKey);
    this.selectSpeakingTopicPart(1);
  }

  selectSpeakingTopicPart(part: number): void {
    this.activeSpeakingPart.set(part);
    const topicKey = this.activeSpeakingTopic();
    const matches = this.speakingTasks().filter(
      (t) => (t.topic || '').toLowerCase() === topicKey && t.partNumber === part
    );
    // Prefer the prompt that has real photos attached for Part 2 & Part 3
    const withImage = matches.find((t) => !!t.payloadJson);
    const chosen = withImage || matches[0];
    if (chosen) {
      this.selectedSpeakingTask.set(chosen);
    }
  }

  speakingFramework(part: number): { title: string; target: string; steps: string[]; frames: string } {
    switch (part) {
      case 1:
        return {
          title: 'Speaking Part 1',
          target: '30 giây/câu · ~65–75 từ',
          steps: [
            'Trả lời thẳng câu hỏi ngay câu đầu (Direct answer).',
            'Nêu 1–2 lý do ngắn gọn (because / since / mainly because).',
            'Thêm 1 ví dụ cá nhân hoặc thói quen cụ thể (For example, last week / usually...).',
            'Chốt ngắn 1 câu cảm nhận nếu còn 5 giây.'
          ],
          frames: '• Well, I usually... mainly because...\n• For example, every weekend I...\n• Personally, I find it really helpful/enjoyable.'
        };
      case 2:
        return {
          title: 'Speaking Part 2',
          target: '45 giây/câu · ~90–105 từ',
          steps: [
            'Q1 (Mô tả ảnh — 5 bước): Bối cảnh chung → Chủ thể chính & hành động (Hiện tại tiếp diễn) → Trang phục/cảm xúc → Hậu cảnh (In the background) → Suy đoán (They look / It seems...).',
            'Q2 (Liên hệ bản thân): Kể 1 trải nghiệm cá nhân (Quá khứ đơn: khi nào, ở đâu, chuyện gì xảy ra, cảm xúc).',
            'Q3 (Quan điểm): Nêu ý kiến rõ + 2 lý do + 1 ví dụ thực tế.'
          ],
          frames: '• In this picture, I can see... / This photo shows...\n• In the foreground, ... is/are V-ing, while in the background...\n• They look quite relaxed/focused, so I guess...\n• As for my own experience, last year I...'
        };
      case 3:
        return {
          title: 'Speaking Part 3',
          target: '45 giây/câu · ~95–110 từ',
          steps: [
            'Q1 (So sánh 2 ảnh): Nêu 1 điểm giống chung → Điểm khác biệt 1 (Ảnh A vs Ảnh B) → Điểm khác biệt 2 (không khí/chi phí/đối tượng) → Nhận xét tổng thể.',
            'Q2 (Đối tượng / Ưu điểm): Phân tích ai hợp Ảnh A, ai hợp Ảnh B và tại sao.',
            'Q3 (Lựa chọn cá nhân): Chọn rõ 1 phương án + 2 lý do thuyết phục + thừa nhận 1 ưu điểm của phương án còn lại (Although...).'
          ],
          frames: '• Both pictures show..., but in very different settings.\n• In the first picture..., whereas in the second one...\n• The main difference is that... looks more..., while... seems...\n• Personally, I would prefer... because..., although...'
        };
      default:
        return {
          title: 'Speaking Part 4',
          target: '1 phút nháp · 2 phút nói trọn 3 câu (~220–250 từ)',
          steps: [
            '1 phút nháp: Ghi 3 gạch đầu dòng ngắn (Q1: Kỷ niệm/Trải nghiệm | Q2: 2 lý do phân tích | Q3: Quan điểm cân bằng + giải pháp).',
            'Chia đều ~40 giây cho mỗi câu hỏi, nói liền mạch không dừng lại chờ máy chuyển câu.',
            'Dùng từ chuyển ý rõ ràng giữa 3 phần để giám khảo dễ theo dõi.'
          ],
          frames: '• To begin with, one memorable experience I had was... (Q1 — Quá khứ đơn)\n• Turning to the second question, I think there are two main reasons... Firstly,... Secondly,... (Q2)\n• Finally, regarding whether..., I believe it has both benefits and drawbacks. On the one hand..., on the other hand... Overall,... (Q3)'
        };
    }
  }

  topicLabel(topic?: string | null): string {
    const map: Record<string, string> = {
      education: 'Education (Giáo dục)',
      work: 'Work (Công việc)',
      health: 'Health (Sức khỏe)',
      travel: 'Travel (Du lịch)',
      food: 'Food (Ẩm thực)',
      shopping: 'Shopping & Money',
      environment: 'Environment (Môi trường)',
      technology: 'Technology (Công nghệ)',
      housing: 'Housing & City Life',
      hobbies: 'Hobbies & Sport',
      family: 'Family & Celebrations',
      society: 'Society & Community',
      transport: 'Transport (Giao thông)',
      community: 'Community (Cộng đồng)',
      daily_life: 'Daily Life (Đời sống)'
    };
    const key = (topic || '').toLowerCase();
    return map[key] || (topic ? topic.charAt(0).toUpperCase() + topic.slice(1) : 'Chung');
  }

  speakingStateLabel(): string {
    if (this.uploadingAudio() || this.transcribing() || this.gradingSpeaking()) return 'Đang xử lý';
    if (this.recording()) return 'Đang ghi âm';
    if (this.localAudioUrl() || this.currentSpeakingSub()) return 'Hoàn thành ghi âm';
    return 'Chuẩn bị';
  }

  speakingStateClass(): string {
    if (this.recording()) return 'status-badge--error';
    if (this.uploadingAudio() || this.transcribing() || this.gradingSpeaking()) return 'status-badge--accent';
    if (this.localAudioUrl() || this.currentSpeakingSub()) return 'status-badge--teal';
    return 'status-badge--primary';
  }

  loadQuota(): void {
    this.api.getAiQuota().subscribe((q) => this.quota.set(q));
  }

  acceptConsent(): void {
    this.auth.updateAiConsent(true).subscribe();
  }

  selectWritingTask(t: TaskSummary): void {
    this.selectedWritingTask.set(t);
    this.startNewWritingDraft();
  }

  startNewWritingDraft(): void {
    this.currentWritingId.set(null);
    this.writingContent = '';
    this.writingStatusMsg.set('Bản nháp mới');
  }

  countWords(text: string): number {
    if (!text || !text.trim()) return 0;
    return text.trim().split(/\s+/).length;
  }

  saveWriting(submit: boolean): void {
    const task = this.selectedWritingTask();
    if (!task) return;
    this.savingWriting.set(true);
    this.errorMsg.set(null);
    const id = this.currentWritingId();
    const obs = id
      ? this.api.updateWritingSubmission(id, { questionId: task.questionId, content: this.writingContent, submit })
      : this.api.createWritingSubmission({ questionId: task.questionId, content: this.writingContent, submit });

    obs.subscribe({
      next: (sub) => {
        this.savingWriting.set(false);
        this.currentWritingId.set(sub.id);
        this.writingStatusMsg.set(submit ? 'Đã nộp lúc ' + new Date().toLocaleTimeString() : 'Đã lưu nháp lúc ' + new Date().toLocaleTimeString());
        this.api.getMyWritingSubmissions().subscribe((list) => this.writingHistory.set(list));
      },
      error: (err) => {
        this.savingWriting.set(false);
        this.errorMsg.set(err?.error?.message || 'Không thể lưu bài viết.');
      }
    });
  }

  saveAndGradeWriting(): void {
    const task = this.selectedWritingTask();
    if (!task) return;
    this.gradingWriting.set(true);
    this.errorMsg.set(null);

    const id = this.currentWritingId();
    const saveObs = id
      ? this.api.updateWritingSubmission(id, { questionId: task.questionId, content: this.writingContent, submit: true })
      : this.api.createWritingSubmission({ questionId: task.questionId, content: this.writingContent, submit: true });

    saveObs.subscribe({
      next: (sub) => {
        // Clear draft ID after submit so editing and re-submitting creates a new version without 409 conflict
        this.currentWritingId.set(null);
        this.activeWritingSubmission.set(sub);
        this.writingStatusMsg.set('Đã nộp lúc ' + new Date().toLocaleTimeString() + ' — lần sửa tiếp theo sẽ tạo bài nộp mới');
        this.api.gradeWriting(sub.id, `writing-${sub.id}-${Date.now()}`).subscribe({
          next: () => {
            this.gradingWriting.set(false);
            this.loadQuota();
            this.loadWritingFeedback(sub);
            this.api.getMyWritingSubmissions().subscribe((list) => this.writingHistory.set(list));
          },
          error: (err) => {
            this.gradingWriting.set(false);
            this.errorMsg.set(err?.error?.message || 'Không thể chấm bài AI.');
          }
        });
      },
      error: (err) => {
        this.gradingWriting.set(false);
        this.errorMsg.set(err?.error?.message || 'Không thể nộp bài viết.');
      }
    });
  }

  loadWritingFeedback(sub: WritingSubmission): void {
    this.activeWritingSubmission.set(sub);
    this.api.getWritingFeedback(sub.id).subscribe((list) => {
      if (list.length > 0) {
        this.activeWritingFeedback.set({ record: list[0], parsed: JSON.parse(list[0].feedbackJson) });
      } else {
        this.activeWritingFeedback.set(null);
      }
    });
  }

  async checkMicrophone(): Promise<void> {
    this.micError.set(null);
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      stream.getTracks().forEach((tr) => tr.stop());
      this.micStatus.set('Microphone hoạt động ổn định và đã được cấp quyền.');
    } catch {
      this.micError.set('Không thể truy cập Microphone. Vui lòng kiểm tra thiết bị và cấp quyền trong cài đặt trình duyệt.');
    }
  }

  async startRecording(): Promise<void> {
    this.micError.set(null);
    this.errorMsg.set(null);
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      this.audioChunks = [];
      this.mediaRecorder = new MediaRecorder(stream);
      this.mediaRecorder.ondataavailable = (e) => {
        if (e.data.size > 0) this.audioChunks.push(e.data);
      };
      this.mediaRecorder.onstop = () => {
        stream.getTracks().forEach((tr) => tr.stop());
        const mime = this.mediaRecorder?.mimeType || 'audio/webm';
        this.recordedBlob = new Blob(this.audioChunks, { type: mime });
        this.localAudioUrl.set(URL.createObjectURL(this.recordedBlob));
      };
      this.mediaRecorder.start();
      this.recording.set(true);
      this.recordSeconds.set(0);
      this.recordTimer = setInterval(() => this.recordSeconds.update((s) => s + 1), 1000);
      this.micStatus.set('Đang ghi âm câu trả lời...');
    } catch {
      this.micError.set('Chưa được cấp quyền Microphone hoặc ghi âm thất bại.');
    }
  }

  stopRecording(): void {
    if (this.mediaRecorder && this.recording()) {
      this.mediaRecorder.stop();
      this.recording.set(false);
      if (this.recordTimer) clearInterval(this.recordTimer);
      this.micStatus.set('Đã dừng ghi âm. Bản ghi được giữ cục bộ cho đến khi tải lên thành công.');
    }
  }

  uploadRecordedAudio(): void {
    const task = this.selectedSpeakingTask();
    if (!task || !this.recordedBlob) return;
    this.uploadingAudio.set(true);
    this.errorMsg.set(null);
    this.api.uploadSpeakingAudio(task.questionId, this.recordedBlob, 'speaking.webm', 'STUDY', this.recordSeconds()).subscribe({
      next: (sub) => {
        this.uploadingAudio.set(false);
        this.currentSpeakingSub.set(sub);
        this.editableTranscript = sub.editedTranscript || sub.originalTranscript || '';
        this.micStatus.set('Đã tải bản ghi lên kho lưu trữ riêng tư.');
      },
      error: (err) => {
        this.uploadingAudio.set(false);
        this.errorMsg.set(err?.error?.message || 'Lỗi tải tệp âm thanh. Bản ghi cục bộ vẫn được giữ.');
      }
    });
  }

  transcribeCurrentSpeaking(): void {
    const sub = this.currentSpeakingSub();
    if (!sub) return;
    this.transcribing.set(true);
    this.api.transcribeSpeaking(sub.id).subscribe({
      next: (updated) => {
        this.transcribing.set(false);
        this.currentSpeakingSub.set(updated);
        this.editableTranscript = updated.editedTranscript || updated.originalTranscript || '';
      },
      error: (err) => {
        this.transcribing.set(false);
        this.errorMsg.set(err?.error?.message || 'Phiên âm STT thất bại.');
      }
    });
  }

  saveEditedTranscript(): void {
    const sub = this.currentSpeakingSub();
    if (!sub) return;
    this.api.updateSpeakingTranscript(sub.id, this.editableTranscript).subscribe((updated) => {
      this.currentSpeakingSub.set(updated);
    });
  }

  gradeCurrentSpeaking(): void {
    const sub = this.currentSpeakingSub();
    if (!sub) return;
    this.gradingSpeaking.set(true);
    this.errorMsg.set(null);
    this.api.gradeSpeaking(sub.id, `speaking-${sub.id}-${Date.now()}`).subscribe({
      next: () => {
        this.gradingSpeaking.set(false);
        this.loadQuota();
        this.api.getSpeakingFeedback(sub.id).subscribe((list) => {
          if (list.length > 0) {
            this.activeSpeakingFeedback.set({ record: list[0], parsed: JSON.parse(list[0].feedbackJson) });
          }
        });
      },
      error: (err) => {
        this.gradingSpeaking.set(false);
        this.errorMsg.set(err?.error?.message || 'Không thể chấm Speaking AI.');
      }
    });
  }

  deleteCurrentAudio(): void {
    const sub = this.currentSpeakingSub();
    if (!sub) return;
    this.api.deleteSpeakingAudio(sub.id).subscribe(() => {
      this.currentSpeakingSub.set({ ...sub, audioAssetId: undefined });
      this.localAudioUrl.set(null);
      this.micStatus.set('Đã xóa tệp âm thanh riêng tư.');
    });
  }

  reportFeedback(feedbackId: number): void {
    this.api.reportAiFeedback(feedbackId, 'Người học báo nhận xét chưa hợp lý').subscribe(() => {
      const wf = this.activeWritingFeedback();
      if (wf && wf.record.id === feedbackId) {
        this.activeWritingFeedback.set({ ...wf, record: { ...wf.record, userReportedInaccurate: true } });
      }
      const sf = this.activeSpeakingFeedback();
      if (sf && sf.record.id === feedbackId) {
        this.activeSpeakingFeedback.set({ ...sf, record: { ...sf.record, userReportedInaccurate: true } });
      }
    });
  }
}
