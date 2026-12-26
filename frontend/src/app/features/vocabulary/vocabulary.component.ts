import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NzTabsModule } from 'ng-zorro-antd/tabs';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzRadioModule } from 'ng-zorro-antd/radio';
import { ApiService } from '../../core/api.service';
import { Topic, UserVocabulary, VocabularyEntry } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-vocabulary',
  standalone: true,
  imports: [CommonModule, FormsModule, NzTabsModule, NzButtonModule, NzInputModule, NzSelectModule, NzRadioModule, PageHeaderComponent],
  styles: [`
    .flashcard-box {
      max-width: 640px;
      margin: 12px auto;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-top: 4px solid var(--color-primary);
      border-radius: var(--radius-lg);
      padding: 28px 24px;
    }
    .flashcard-term {
      font-size: 28px;
      font-weight: 700;
      color: var(--color-primary);
      margin: 0 0 6px;
    }
    .vocab-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 14px;
    }
    @media (max-width: 820px) {
      .vocab-grid { grid-template-columns: 1fr; }
    }
    .vocab-entry {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      padding: 16px 18px;
    }
  `],
  template: `
    <app-page-header
      title="Từ vựng & Ôn tập SRS"
      subtitle="Học từ theo chủ đề, phân biệt nhiều nghĩa theo ngữ cảnh và ôn theo chu kỳ 1 / 3 / 7 / 14 / 30 ngày."
      breadcrumb="Từ vựng"
    ></app-page-header>

    <nz-tabset>
      <!-- DUE FLASHCARDS (simple, readable, no gimmicky 3D flip) -->
      <nz-tab [nzTitle]="'Cần ôn hôm nay (' + dueList().length + ')'">
        <div *ngIf="dueList().length === 0" class="surface-panel">
          <p style="margin:0 0 6px;font-weight:600;color:var(--color-primary);">Chưa có từ nào đến hạn ôn.</p>
          <p class="muted-text" style="margin:0;">
            Chuyển sang tab <strong>Kho từ vựng theo chủ đề</strong> để thêm các từ bạn muốn luyện vào danh sách cá nhân.
          </p>
        </div>

        <div *ngIf="dueList().length > 0">
          <div style="max-width:640px;margin:0 auto 12px;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:8px;">
            <nz-radio-group [(ngModel)]="flashcardMode" (ngModelChange)="showAnswer.set(false)">
              <label nz-radio-button nzValue="FLASHCARD_EN_VI">Anh → Việt</label>
              <label nz-radio-button nzValue="FLASHCARD_VI_EN">Việt → Anh</label>
            </nz-radio-group>
            <span class="status-badge status-badge--accent">
              Còn {{ dueList().length }} từ · Mức SRS: {{ dueList()[0].srsLevel }}/4
            </span>
          </div>

          <div *ngIf="dueList()[0] as current" class="flashcard-box">
            <div style="text-align:center;">
              <div *ngIf="flashcardMode === 'FLASHCARD_EN_VI'">
                <div class="flashcard-term">{{ current.entry.headword }}</div>
                <div class="muted-text">({{ current.entry.partOfSpeech }}) {{ current.entry.ipa }}</div>
              </div>
              <div *ngIf="flashcardMode === 'FLASHCARD_VI_EN'">
                <div class="flashcard-term" style="font-size:22px;">{{ current.entry.senses[0]?.meaningVi }}</div>
                <div class="muted-text">({{ current.entry.partOfSpeech }}) {{ current.entry.senses[0]?.contextNote }}</div>
              </div>

              <div *ngIf="!showAnswer()" style="margin-top:22px;">
                <button nz-button nzType="primary" (click)="showAnswer.set(true)">Xem đáp án & ví dụ</button>
              </div>
            </div>

            <div *ngIf="showAnswer()" style="margin-top:20px;padding-top:16px;border-top:1px solid var(--color-border-light);">
              <div *ngIf="flashcardMode === 'FLASHCARD_VI_EN'" style="font-size:18px;font-weight:700;color:var(--color-primary);margin-bottom:10px;">
                {{ current.entry.headword }} <span class="muted-text" style="font-weight:400;">{{ current.entry.ipa }}</span>
              </div>

              <div *ngFor="let s of current.entry.senses" style="margin-bottom:10px;font-size:14px;">
                <strong>Nghĩa {{ s.senseOrder }}:</strong> {{ s.meaningVi }}
                <span *ngIf="s.contextNote" class="muted-text"> ({{ s.contextNote }})</span>
                <div style="margin-top:2px;color:var(--color-text-secondary);">Ví dụ: {{ s.exampleEn }}</div>
                <div *ngIf="s.collocations" style="font-size:12.5px;color:var(--color-secondary-hover);">Cụm từ đi kèm: {{ s.collocations }}</div>
              </div>

              <div style="display:flex;gap:10px;justify-content:center;margin-top:18px;flex-wrap:wrap;">
                <button nz-button nzDanger (click)="answerReview(current.id, false)">Chưa nhớ (về mức 0, ôn ngày mai)</button>
                <button nz-button nzType="primary" (click)="answerReview(current.id, true)">Đã nhớ (tăng mức SRS)</button>
              </div>
            </div>
          </div>
        </div>
      </nz-tab>

      <!-- CATALOG BY TOPIC -->
      <nz-tab nzTitle="Kho từ vựng theo chủ đề">
        <div style="display:flex;gap:10px;margin-bottom:16px;flex-wrap:wrap;">
          <input nz-input [(ngModel)]="search" (ngModelChange)="loadVocab()" placeholder="Tìm từ tiếng Anh hoặc nghĩa tiếng Việt..." style="width:280px;" />
          <nz-select [(ngModel)]="selectedTopic" (ngModelChange)="loadVocab()" nzPlaceHolder="Lọc theo chủ đề" nzAllowClear style="width:210px;">
            <nz-option *ngFor="let t of topics()" [nzValue]="t.code" [nzLabel]="t.nameVi + ' (' + t.nameEn + ')'"></nz-option>
          </nz-select>
          <nz-select [(ngModel)]="selectedLevel" (ngModelChange)="loadVocab()" nzPlaceHolder="Mức độ" nzAllowClear style="width:120px;">
            <nz-option nzValue="B1" nzLabel="B1"></nz-option>
            <nz-option nzValue="B2" nzLabel="B2"></nz-option>
          </nz-select>
        </div>

        <div class="vocab-grid">
          <article *ngFor="let v of vocabList()" class="vocab-entry">
            <div style="display:flex;justify-content:space-between;align-items:flex-start;gap:10px;">
              <div>
                <div style="font-size:16px;font-weight:700;color:var(--color-primary);">
                  {{ v.headword }}
                  <span style="font-weight:400;font-size:13px;color:var(--color-text-secondary);">({{ v.partOfSpeech }}) {{ v.ipa }}</span>
                </div>
                <div style="display:flex;gap:6px;flex-wrap:wrap;margin-top:6px;">
                  <span class="status-badge status-badge--primary">{{ v.estimatedLevel }}</span>
                  <span *ngFor="let tp of v.topics" class="status-badge status-badge--neutral">{{ tp }}</span>
                </div>
              </div>

              <button nz-button nzSize="small" [nzType]="v.inMyDeck ? 'default' : 'primary'" [disabled]="v.inMyDeck" (click)="addToDeck(v.id)">
                {{ v.inMyDeck ? 'Đã lưu' : 'Lưu vào bộ ôn' }}
              </button>
            </div>

            <div style="margin-top:12px;">
              <div *ngFor="let s of v.senses" style="margin-bottom:8px;font-size:13.5px;">
                <strong>{{ s.senseOrder }}. {{ s.meaningVi }}</strong>
                <span *ngIf="s.contextNote" class="muted-text"> — {{ s.contextNote }}</span>
                <div style="color:var(--color-text-secondary);">{{ s.exampleEn }}</div>
                <div *ngIf="s.collocations" style="font-size:12.5px;color:var(--color-secondary-hover);">Collocations: {{ s.collocations }}</div>
              </div>
            </div>

            <div *ngIf="v.relations.length > 0" style="margin-top:10px;padding-top:8px;border-top:1px solid var(--color-border-light);font-size:12.5px;">
              <div *ngFor="let r of v.relations" style="margin-bottom:4px;">
                <span class="status-badge" [ngClass]="r.relationType === 'SYNONYM' ? 'status-badge--teal' : 'status-badge--error'">
                  {{ r.relationType === 'SYNONYM' ? 'Đồng nghĩa' : 'Trái nghĩa' }}
                </span>
                <strong style="margin-left:6px;">{{ r.relatedWord }}</strong>
                <span *ngIf="r.cautionNote" class="muted-text"> — {{ r.cautionNote }}</span>
              </div>
            </div>
          </article>
        </div>
      </nz-tab>

      <!-- SAVED DECK -->
      <nz-tab [nzTitle]="'Từ đã lưu (' + myDeck().length + ')'">
        <div *ngIf="myDeck().length === 0" class="surface-panel muted-text">
          Bạn chưa lưu từ nào vào bộ ôn cá nhân.
        </div>
        <div class="vocab-grid">
          <div *ngFor="let uv of myDeck()" class="vocab-entry">
            <div style="display:flex;justify-content:space-between;align-items:center;">
              <strong style="color:var(--color-primary);font-size:15px;">{{ uv.entry.headword }}</strong>
              <span class="status-badge status-badge--teal">Mức SRS: {{ uv.srsLevel }}/4</span>
            </div>
            <p style="margin:6px 0;font-size:13.5px;">{{ uv.entry.senses[0]?.meaningVi }}</p>
            <div class="muted-text" style="font-size:12.5px;">
              Lịch ôn tiếp theo: {{ uv.nextReviewAt | date:'dd/MM/yyyy HH:mm' }} · Chuỗi đúng: {{ uv.correctStreak }}
            </div>
          </div>
        </div>
      </nz-tab>
    </nz-tabset>
  `
})
export class VocabularyComponent implements OnInit {
  private readonly api = inject(ApiService);
  topics = signal<Topic[]>([]);
  vocabList = signal<VocabularyEntry[]>([]);
  myDeck = signal<UserVocabulary[]>([]);
  dueList = signal<UserVocabulary[]>([]);

  search = '';
  selectedTopic: string | null = null;
  selectedLevel: string | null = null;
  flashcardMode = 'FLASHCARD_EN_VI';
  showAnswer = signal(false);

  ngOnInit(): void {
    this.api.getTopics().subscribe((t) => this.topics.set(t));
    this.loadVocab();
    this.loadPersonal();
  }

  loadVocab(): void {
    this.api.getVocabulary({
      topic: this.selectedTopic ?? undefined,
      level: this.selectedLevel ?? undefined,
      search: this.search || undefined
    }).subscribe((list) => this.vocabList.set(list));
  }

  loadPersonal(): void {
    this.api.getMyVocabulary().subscribe((list) => this.myDeck.set(list));
    this.api.getDueReviews().subscribe((list) => {
      this.dueList.set(list);
      this.showAnswer.set(false);
    });
  }

  addToDeck(vocabId: number): void {
    this.api.addToMyVocabulary(vocabId).subscribe(() => {
      this.loadVocab();
      this.loadPersonal();
    });
  }

  answerReview(userVocabId: number, correct: boolean): void {
    this.api.submitReviewAnswer(userVocabId, correct, this.flashcardMode).subscribe(() => {
      this.loadPersonal();
    });
  }
}
