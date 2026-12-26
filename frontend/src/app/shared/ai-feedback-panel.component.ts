import { Component, EventEmitter, Input, Output } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { AiFeedbackRecord, ParsedAiFeedback } from '../core/models';

@Component({
  selector: 'app-ai-feedback-panel',
  standalone: true,
  imports: [CommonModule, NzButtonModule],
  styles: [`
    .crit-item {
      border: 1px solid var(--color-border-light);
      border-radius: var(--radius-md);
      padding: 12px 14px;
      margin-bottom: 10px;
      background-color: var(--color-surface-alt);
    }
    .crit-head {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 8px;
      margin-bottom: 6px;
    }
    .crit-evidence {
      font-size: 13px;
      color: var(--color-text-secondary);
      border-left: 3px solid var(--color-border);
      padding-left: 10px;
      margin: 6px 0;
    }
    .corr-item {
      border: 1px solid var(--color-error-border);
      background-color: var(--color-error-subtle);
      border-radius: var(--radius-md);
      padding: 10px 12px;
      margin-bottom: 8px;
      font-size: 13.5px;
    }
    .block-label {
      font-size: 13.5px;
      font-weight: 600;
      color: var(--color-primary);
      margin: 16px 0 8px;
    }
  `],
  template: `
    <div *ngIf="feedback as fb">
      <div class="notice-bar">
        <strong>Nhận xét của AI chỉ mang tính tham khảo, không phải điểm thi chính thức.</strong>
        <div style="margin-top:4px;">{{ fb.parsed.estimated_band_hint }}</div>
      </div>

      <div class="block-label" style="margin-top:0;">Đánh giá theo tiêu chí (Thang nội bộ 0–4)</div>
      <div *ngFor="let c of fb.parsed.criteria" class="crit-item">
        <div class="crit-head">
          <strong>{{ c.criterion }}</strong>
          <span class="status-badge status-badge--primary">Mức nội bộ: {{ c.internal_score }}/4</span>
        </div>
        <div class="crit-evidence">Trích dẫn từ bài: “{{ c.evidence }}”</div>
        <div style="font-size:13.5px;margin-bottom:4px;">{{ c.explanation_vi }}</div>
        <div style="font-size:13px;color:var(--color-secondary-hover);">
          <strong>Hướng cải thiện:</strong> {{ c.improvement }}
        </div>
      </div>

      <div *ngIf="fb.parsed.corrections && fb.parsed.corrections.length > 0">
        <div class="block-label">Lỗi cần chú ý và gợi ý sửa</div>
        <div *ngFor="let cor of fb.parsed.corrections" class="corr-item">
          <div>
            <del style="color:var(--color-error);">{{ cor.original }}</del>
            <span style="margin:0 6px;">→</span>
            <strong style="color:var(--color-secondary-hover);">{{ cor.suggestion }}</strong>
          </div>
          <div style="font-size:12.5px;color:var(--color-text-secondary);margin-top:4px;">{{ cor.reason }}</div>
        </div>
      </div>

      <div *ngIf="fb.parsed.improved_version_b1">
        <div class="block-label">Bài viết gợi ý mức B1 (giữ nguyên ý gốc)</div>
        <div class="reading-passage" style="font-size:13.5px;">{{ fb.parsed.improved_version_b1 }}</div>
      </div>

      <div *ngIf="fb.parsed.improved_version_b2">
        <div class="block-label">Gợi ý mở rộng mức B2 (tùy chọn)</div>
        <div class="reading-passage" style="font-size:13.5px;">{{ fb.parsed.improved_version_b2 }}</div>
      </div>

      <div *ngIf="fb.parsed.limitations && fb.parsed.limitations.length > 0">
        <div class="block-label">Giới hạn của đánh giá AI</div>
        <ul style="margin:0 0 14px;padding-left:18px;font-size:13px;color:var(--color-text-secondary);">
          <li *ngFor="let lim of fb.parsed.limitations">{{ lim }}</li>
        </ul>
      </div>

      <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:8px;padding-top:10px;border-top:1px solid var(--color-border-light);">
        <span class="muted-text" style="font-size:12px;">
          Rubric: {{ fb.record.rubricVersionCode }} · Model: {{ fb.record.modelName }}
        </span>
        <button
          nz-button
          nzSize="small"
          nzDanger
          [disabled]="fb.record.userReportedInaccurate"
          (click)="report.emit(fb.record.id)"
        >
          {{ fb.record.userReportedInaccurate ? 'Đã ghi nhận báo cáo' : 'Báo nhận xét chưa hợp lý' }}
        </button>
      </div>
    </div>
  `
})
export class AiFeedbackPanelComponent {
  @Input() feedback: { record: AiFeedbackRecord; parsed: ParsedAiFeedback } | null = null;
  @Output() report = new EventEmitter<number>();
}
