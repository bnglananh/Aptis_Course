import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { ApiService } from '../../core/api.service';
import { StudyTemplate } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-templates',
  standalone: true,
  imports: [CommonModule, FormsModule, NzSelectModule, NzButtonModule, PageHeaderComponent],
  styles: [`
    .template-list {
      display: flex;
      flex-direction: column;
      gap: 18px;
    }
    .template-head {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      gap: 12px;
      flex-wrap: wrap;
      margin-bottom: 14px;
      padding-bottom: 12px;
      border-bottom: 1px solid var(--color-border-light);
    }
    .sub-label {
      display: inline-flex;
      align-items: center;
      font-size: 11.5px;
      font-weight: 700;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      line-height: 1.3;
      padding: 5px 11px 4px;
      border-radius: var(--radius-sm);
      margin: 14px 0 8px;
    }
    .sub-label--navy {
      background-color: var(--color-primary);
      color: #FFFFFF;
    }
    .sub-label--teal {
      background-color: var(--color-secondary);
      color: #FFFFFF;
    }
    .sub-label--amber {
      background-color: #B47B1B;
      color: #FFFFFF;
    }
    .structure-box {
      background-color: var(--color-primary-subtle);
      border: 1px solid #CBD7E6;
      border-left: 4px solid var(--color-primary);
      border-radius: var(--radius-md);
      padding: 12px 14px;
      white-space: pre-line;
      font-size: 14px;
      line-height: 1.65;
      color: var(--color-text);
    }
    .frame-box {
      background-color: var(--color-surface-alt);
      border: 1px solid var(--color-border);
      border-left: 4px solid var(--color-secondary);
      border-radius: var(--radius-md);
      padding: 13px 15px;
      white-space: pre-line;
      font-size: 14px;
      line-height: 1.7;
      color: var(--color-primary);
      font-weight: 500;
    }
    .tip-card-teal {
      margin-top: 12px;
      background-color: var(--color-secondary-subtle);
      border: 1px solid #BFE0DC;
      border-left: 4px solid var(--color-secondary);
      border-radius: var(--radius-md);
      padding: 10px 13px;
      font-size: 13.5px;
      line-height: 1.6;
      color: var(--color-text);
    }
  `],
  template: `
    <app-page-header
      title="Khung sườn Speaking & Writing"
      subtitle="Phân loại theo kỹ năng, part và mục đích sử dụng. Luôn điều chỉnh khung theo nội dung đề và ý tưởng cá nhân."
      breadcrumb="Khung sườn"
    >
      <nz-select [(ngModel)]="skill" (ngModelChange)="load()" nzPlaceHolder="Tất cả kỹ năng" nzAllowClear style="width:155px;">
        <nz-option nzValue="SPEAKING" nzLabel="Speaking"></nz-option>
        <nz-option nzValue="WRITING" nzLabel="Writing"></nz-option>
      </nz-select>
      <nz-select [(ngModel)]="level" (ngModelChange)="load()" nzPlaceHolder="Mức độ" nzAllowClear style="width:120px;">
        <nz-option nzValue="B1" nzLabel="B1"></nz-option>
        <nz-option nzValue="B2" nzLabel="B2"></nz-option>
      </nz-select>
    </app-page-header>

    <div class="notice-bar">
      <strong>Lưu ý học tập:</strong> Khung sườn giúp bạn tổ chức ý mạch lạc hơn khi mới luyện B1–B2. Không học thuộc máy móc; hãy luôn thay đổi chi tiết và lập luận khớp với yêu cầu cụ thể của đề.
    </div>

    <div class="template-list">
      <article *ngFor="let t of templates()" class="surface-panel">
        <div class="template-head">
          <div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;margin-bottom:6px;">
              <span class="status-badge status-badge--primary">{{ t.skill }} · Part {{ t.partNumber }}</span>
              <span class="status-badge status-badge--teal">Mức {{ t.estimatedLevel }}</span>
              <span class="status-badge status-badge--neutral">{{ t.purpose }}</span>
            </div>
            <h2 style="margin:0;font-size:17px;color:var(--color-primary);">{{ t.title }}</h2>
          </div>

          <button nz-button nzSize="small" (click)="copyFrame(t)">
            {{ copiedId() === t.id ? 'Đã sao chép khung' : 'Sao chép khung câu' }}
          </button>
        </div>

        <div class="split-layout">
          <div>
            <div class="sub-label sub-label--navy" style="margin-top:0;">Bố cục cần nhớ</div>
            <div class="structure-box">{{ t.structureVi }}</div>

            <div class="sub-label sub-label--teal">Khung câu áp dụng (Điền ý cá nhân)</div>
            <div class="frame-box">{{ t.fillInFramesEn }}</div>
          </div>

          <div>
            <div class="sub-label sub-label--teal" style="margin-top:0;">Bài mẫu minh họa hoàn chỉnh</div>
            <div style="background-color:var(--color-surface);border:1px solid #BFE0DC;border-left:4px solid var(--color-secondary);border-radius:var(--radius-md);padding:13px 15px;white-space:pre-line;font-size:14px;line-height:1.7;">
              {{ t.sampleEn }}
            </div>

            <div *ngIf="t.mistakesToAvoidVi" style="margin-top:12px;font-size:13.5px;color:var(--color-text);background-color:var(--color-accent-subtle);border:1px solid #EED096;border-left:4px solid var(--color-accent);border-radius:var(--radius-md);padding:11px 13px;line-height:1.6;">
              <div><span class="sub-label sub-label--amber" style="margin:0 0 6px;">Lỗi cần tránh</span></div>
              <div>{{ t.mistakesToAvoidVi }}</div>
            </div>
            <div *ngIf="t.personalizationTipVi" class="tip-card-teal">
              <strong style="color:var(--color-secondary-hover);">Mẹo cá nhân hóa ghi điểm:</strong> {{ t.personalizationTipVi }}
            </div>
          </div>
        </div>
      </article>
    </div>
  `
})
export class TemplatesComponent implements OnInit {
  private readonly api = inject(ApiService);
  templates = signal<StudyTemplate[]>([]);
  copiedId = signal<number | null>(null);
  skill: string | null = null;
  level: string | null = null;

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getTemplates({ skill: this.skill ?? undefined, level: this.level ?? undefined })
      .subscribe((list) => this.templates.set(list));
  }

  copyFrame(t: StudyTemplate): void {
    if (navigator.clipboard) {
      navigator.clipboard.writeText(t.fillInFramesEn).then(() => {
        this.copiedId.set(t.id);
        setTimeout(() => {
          if (this.copiedId() === t.id) this.copiedId.set(null);
        }, 2000);
      });
    }
  }
}
