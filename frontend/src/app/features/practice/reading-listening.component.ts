import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ActivatedRoute, Router, RouterLink } from '@angular/router';
import { NzTabsModule } from 'ng-zorro-antd/tabs';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { ApiService } from '../../core/api.service';
import { ExamSummary } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

interface PartGuide {
  title: string;
  timing: string;
  steps: string[];
  tips: string;
}

@Component({
  selector: 'app-reading-listening',
  standalone: true,
  imports: [CommonModule, RouterLink, NzTabsModule, NzButtonModule, NzAlertModule, PageHeaderComponent],
  styles: [`
    .part-bar {
      display: grid;
      grid-template-columns: repeat(5, 1fr);
      gap: 8px;
      margin-bottom: 16px;
    }
    .part-btn {
      padding: 10px 10px;
      border: 1px solid var(--color-border);
      border-radius: var(--radius-md);
      background-color: var(--color-surface);
      text-align: center;
      cursor: pointer;
      font-size: 13px;
      font-weight: 600;
      color: var(--color-text);
      transition: border-color 0.15s ease, background-color 0.15s ease;
    }
    .part-btn:hover {
      border-color: var(--color-primary);
    }
    .part-btn.is-active {
      background-color: var(--color-primary);
      border-color: var(--color-primary);
      color: #FFFFFF;
    }
    .part-btn-sub {
      display: block;
      font-size: 11px;
      font-weight: 400;
      opacity: 0.85;
      margin-top: 2px;
    }
    .guide-box {
      margin-bottom: 18px;
      padding: 16px 18px;
      border: 1px solid #BFE0DC;
      border-left: 4px solid var(--color-secondary);
      border-radius: var(--radius-md);
      background-color: var(--color-secondary-subtle);
    }
    .guide-steps {
      margin: 10px 0 12px;
      padding-left: 20px;
      font-size: 14px;
      line-height: 1.7;
      color: var(--color-text);
    }
    .guide-steps li {
      margin-bottom: 4px;
    }
    .guide-tip {
      font-size: 13.5px;
      color: var(--color-text);
      background-color: var(--color-accent-subtle);
      border: 1px solid #EED096;
      border-left: 4px solid var(--color-accent);
      border-radius: var(--radius-sm);
      padding: 10px 12px;
      line-height: 1.55;
    }
    .drill-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 14px;
    }
    .drill-card {
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-lg);
      padding: 18px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 14px;
      transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }
    .drill-card:hover {
      border-color: var(--color-primary);
      box-shadow: var(--shadow-sm);
    }
    .drill-title {
      font-size: 15.5px;
      font-weight: 600;
      color: var(--color-primary);
      margin: 8px 0 6px;
      line-height: 1.4;
    }
    .drill-footer {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 10px;
      flex-wrap: wrap;
      padding-top: 12px;
      border-top: 1px solid var(--color-border-light);
    }
    @media (max-width: 900px) {
      .part-bar {
        grid-template-columns: repeat(3, 1fr);
      }
      .drill-grid {
        grid-template-columns: 1fr;
      }
    }
    @media (max-width: 560px) {
      .part-bar {
        grid-template-columns: repeat(2, 1fr);
      }
    }
  `],
  template: `
    <app-page-header
      title="Luyện Reading & Listening theo từng Part"
      subtitle="Làm quen từng dạng bài và chủ đề ở Chế độ Học (không áp lực đồng hồ, xem giải thích & script chi tiết sau khi nộp). Khi sẵn sàng thi tính giờ, chuyển sang Đề & Thi thử."
      breadcrumb="Reading & Listening"
    >
      <a routerLink="/exams" nz-button>Sang Đề &amp; Thi thử (Tính giờ)</a>
    </app-page-header>

    <nz-alert *ngIf="errorMsg()" nzType="error" [nzMessage]="errorMsg()!" nzShowIcon nzCloseable (nzOnClose)="errorMsg.set(null)" style="margin-bottom:14px;"></nz-alert>

    <nz-tabset [(nzSelectedIndex)]="selectedTabIndex">
      <!-- READING STUDIO -->
      <nz-tab [nzTitle]="'Luyện Reading (' + readingExams().length + ' bài)'">
        <div class="part-bar">
          <button type="button" class="part-btn" [class.is-active]="readingPart() === 0" (click)="readingPart.set(0)">
            Tất cả Part
            <span class="part-btn-sub">{{ readingExams().length }} bài luyện</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="readingPart() === 1" (click)="readingPart.set(1)">
            Part 1
            <span class="part-btn-sub">Chọn từ ngữ cảnh</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="readingPart() === 2" (click)="readingPart.set(2)">
            Part 2
            <span class="part-btn-sub">Sắp xếp 5 câu</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="readingPart() === 3" (click)="readingPart.set(3)">
            Part 3
            <span class="part-btn-sub">Ghép 4 ý kiến</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="readingPart() === 4" (click)="readingPart.set(4)">
            Part 4
            <span class="part-btn-sub">Ghép tiêu đề 7/8</span>
          </button>
        </div>

        <div class="guide-box" *ngIf="readingGuide(readingPart()) as g">
          <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;flex-wrap:wrap;">
            <strong style="font-size:13.5px;color:var(--color-primary);">Cách làm chuẩn — {{ g.title }} ({{ g.timing }})</strong>
            <div style="display:flex;gap:8px;">
              <a routerLink="/lessons" [queryParams]="{ skill: 'READING' }" nz-button nzSize="small">Xem bài lý thuyết</a>
              <button nz-button nzSize="small" (click)="showGuide.set(!showGuide())">
                {{ showGuide() ? 'Ẩn hướng dẫn' : 'Hiện hướng dẫn' }}
              </button>
            </div>
          </div>
          <ng-container *ngIf="showGuide()">
            <ol class="guide-steps">
              <li *ngFor="let s of g.steps">{{ s }}</li>
            </ol>
            <div class="guide-tip"><strong>Mẹo nhanh:</strong> {{ g.tips }}</div>
          </ng-container>
        </div>

        <div class="drill-grid">
          <div *ngIf="filteredReading().length === 0" class="surface-panel muted-text">
            Chưa có bài luyện cho Part này.
          </div>

          <article *ngFor="let item of filteredReading()" class="drill-card">
            <div>
              <div style="display:flex;gap:8px;flex-wrap:wrap;align-items:center;">
                <span class="status-badge status-badge--primary">{{ detectPartLabel(item) }}</span>
                <span class="status-badge status-badge--neutral">Mức {{ item.estimatedLevel }}</span>
                <span class="status-badge status-badge--teal">Chế độ Học</span>
              </div>
              <h3 class="drill-title">{{ item.title }}</h3>
              <p class="muted-text" style="margin:0;">{{ item.description }}</p>
            </div>

            <div class="drill-footer">
              <span style="font-size:13px;color:var(--color-text-secondary);">
                <strong>{{ item.questionCount }}</strong> câu · gợi ý {{ item.durationMinutes }} phút
              </span>
              <button
                nz-button
                nzType="primary"
                [nzLoading]="startingExamId() === item.id"
                (click)="startStudyDrill(item)"
              >
                Bắt đầu luyện
              </button>
            </div>
          </article>
        </div>
      </nz-tab>

      <!-- LISTENING STUDIO -->
      <nz-tab [nzTitle]="'Luyện Listening (' + listeningExams().length + ' bài)'">
        <div class="part-bar">
          <button type="button" class="part-btn" [class.is-active]="listeningPart() === 0" (click)="listeningPart.set(0)">
            Tất cả Part
            <span class="part-btn-sub">{{ listeningExams().length }} bài luyện</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="listeningPart() === 1" (click)="listeningPart.set(1)">
            Part 1
            <span class="part-btn-sub">Số liệu &amp; bẫy đổi ý</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="listeningPart() === 2" (click)="listeningPart.set(2)">
            Part 2
            <span class="part-btn-sub">4 người nói (6 chọn)</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="listeningPart() === 3" (click)="listeningPart.set(3)">
            Part 3
            <span class="part-btn-sub">Man / Woman / Both</span>
          </button>
          <button type="button" class="part-btn" [class.is-active]="listeningPart() === 4" (click)="listeningPart.set(4)">
            Part 4
            <span class="part-btn-sub">Thái độ bài nói dài</span>
          </button>
        </div>

        <div class="guide-box" *ngIf="listeningGuide(listeningPart()) as g">
          <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;flex-wrap:wrap;">
            <strong style="font-size:13.5px;color:var(--color-primary);">Cách nghe chuẩn — {{ g.title }} ({{ g.timing }})</strong>
            <div style="display:flex;gap:8px;">
              <a routerLink="/lessons" [queryParams]="{ skill: 'LISTENING' }" nz-button nzSize="small">Xem bài lý thuyết</a>
              <button nz-button nzSize="small" (click)="showGuide.set(!showGuide())">
                {{ showGuide() ? 'Ẩn hướng dẫn' : 'Hiện hướng dẫn' }}
              </button>
            </div>
          </div>
          <ng-container *ngIf="showGuide()">
            <ol class="guide-steps">
              <li *ngFor="let s of g.steps">{{ s }}</li>
            </ol>
            <div class="guide-tip"><strong>Mẹo nhanh:</strong> {{ g.tips }}</div>
          </ng-container>
        </div>

        <div class="drill-grid">
          <div *ngIf="filteredListening().length === 0" class="surface-panel muted-text">
            Chưa có bài luyện cho Part này.
          </div>

          <article *ngFor="let item of filteredListening()" class="drill-card">
            <div>
              <div style="display:flex;gap:8px;flex-wrap:wrap;align-items:center;">
                <span class="status-badge status-badge--primary">{{ detectPartLabel(item) }}</span>
                <span class="status-badge status-badge--neutral">Mức {{ item.estimatedLevel }}</span>
                <span class="status-badge status-badge--teal">Nghe lại không giới hạn</span>
              </div>
              <h3 class="drill-title">{{ item.title }}</h3>
              <p class="muted-text" style="margin:0;">{{ item.description }}</p>
            </div>

            <div class="drill-footer">
              <span style="font-size:13px;color:var(--color-text-secondary);">
                <strong>{{ item.questionCount }}</strong> câu · có script sau khi nộp
              </span>
              <button
                nz-button
                nzType="primary"
                [nzLoading]="startingExamId() === item.id"
                (click)="startStudyDrill(item)"
              >
                Bắt đầu luyện nghe
              </button>
            </div>
          </article>
        </div>
      </nz-tab>
    </nz-tabset>
  `
})
export class ReadingListeningComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly route = inject(ActivatedRoute);

  selectedTabIndex = 0;
  showGuide = signal(true);
  errorMsg = signal<string | null>(null);
  startingExamId = signal<number | null>(null);

  readingExams = signal<ExamSummary[]>([]);
  listeningExams = signal<ExamSummary[]>([]);
  readingPart = signal<number>(0);
  listeningPart = signal<number>(0);

  filteredReading = computed(() => this.filterByPart(this.readingExams(), this.readingPart()));
  filteredListening = computed(() => this.filterByPart(this.listeningExams(), this.listeningPart()));

  ngOnInit(): void {
    const tab = this.route.snapshot.queryParamMap.get('tab');
    if (tab === 'listening') this.selectedTabIndex = 1;

    this.api.getExams({ skill: 'READING' }).subscribe((list) =>
      this.readingExams.set(list.filter((e) => e.examKind !== 'FULL_MOCK'))
    );
    this.api.getExams({ skill: 'LISTENING' }).subscribe((list) =>
      this.listeningExams.set(list.filter((e) => e.examKind !== 'FULL_MOCK'))
    );
  }

  private filterByPart(list: ExamSummary[], part: number): ExamSummary[] {
    if (part === 0) return list;
    return list.filter((e) => {
      const text = `${e.code} ${e.title}`.toUpperCase();
      if (part === 1) return text.includes('PART 1') || text.includes('PART1') || text.includes('P1');
      if (part === 2) return text.includes('PART 2') || text.includes('PART2') || text.includes('P2');
      if (part === 3) return text.includes('PART 3') || text.includes('PART3') || text.includes('P3') || text.includes('PART23');
      if (part === 4) return text.includes('PART 4') || text.includes('PART4') || text.includes('P4');
      return true;
    });
  }

  detectPartLabel(e: ExamSummary): string {
    const text = `${e.code} ${e.title}`.toUpperCase();
    if (text.includes('PART23') || text.includes('PART 2 & 3')) return 'Part 2 & 3';
    if (text.includes('PART 1') || text.includes('PART1') || text.includes('P1')) return 'Part 1';
    if (text.includes('PART 2') || text.includes('PART2') || text.includes('P2')) return 'Part 2';
    if (text.includes('PART 3') || text.includes('PART3') || text.includes('P3')) return 'Part 3';
    if (text.includes('PART 4') || text.includes('PART4') || text.includes('P4')) return 'Part 4';
    return 'Tổng hợp';
  }

  startStudyDrill(exam: ExamSummary): void {
    this.startingExamId.set(exam.id);
    this.errorMsg.set(null);
    this.api.startAttempt(exam.id, 'STUDY').subscribe({
      next: (attempt) => {
        this.startingExamId.set(null);
        this.router.navigate(['/exams/attempt', attempt.id]);
      },
      error: (err) => {
        this.startingExamId.set(null);
        this.errorMsg.set(err?.error?.message || 'Không thể bắt đầu bài luyện.');
      }
    });
  }

  readingGuide(part: number): PartGuide {
    switch (part) {
      case 1:
        return {
          title: 'Reading Part 1 — Chọn từ trong văn bản ngắn',
          timing: 'Mục tiêu ~5 phút',
          steps: [
            'Đọc trọn câu chứa chỗ trống (không chỉ nhìn 1–2 từ sát bên) để bắt đúng ngữ pháp và thì động từ.',
            'Chú ý cụm cố định (collocation & phrasal verbs): do a favour, run out of, apologise for, fasten your seat belt.',
            'Loại nhanh đáp án sai loại từ (tính từ vs danh từ, V-ing vs to-V).'
          ],
          tips: 'Part 1 là phần dễ lấy điểm tuyệt đối nhất — đọc kỹ ngữ cảnh trước khi chọn.'
        };
      case 2:
        return {
          title: 'Reading Part 2 — Sắp xếp 5 câu liên kết',
          timing: 'Mục tiêu ~8 phút',
          steps: [
            'Đọc kỹ câu mở đầu cố định (Sentence 1) để xác định chủ thể và mốc thời gian.',
            'Tìm 4 manh mối vàng: Trình tự thời gian (First → Then → Finally), Đại từ thay thế (he/she/it/they), Mạo từ (a → the), Quan hệ nguyên nhân – kết quả (However, As a result).',
            'Dùng nút Lên / Xuống sắp xếp xong rồi đọc liền mạch cả 6 câu để kiểm tra độ trôi chảy.'
          ],
          tips: 'Không bao giờ đặt câu chứa "He / This / Luckily" lên trước khi đối tượng hoặc sự việc được nhắc tới.'
        };
      case 3:
        return {
          title: 'Reading Part 3 — Ghép 7 ý kiến với 4 người (A–D)',
          timing: 'Mục tiêu ~8 phút',
          steps: [
            'Đọc lần lượt từng người A → D và tóm tắt nhanh thái độ chính (ủng hộ / phản đối / lý do riêng).',
            'So sánh 7 câu hỏi bằng cách tìm từ đồng nghĩa (paraphrase), tránh chọn chỉ vì thấy trùng 1 từ khóa.',
            'Nhớ rằng 1 người có thể khớp với 2 hoặc 3 câu hỏi.'
          ],
          tips: 'Gạch chân các động từ thể hiện quan điểm: prefer, worry about, miss, complain, recommend.'
        };
      case 4:
        return {
          title: 'Reading Part 4 — Ghép tiêu đề cho 7 đoạn văn (8 tiêu đề, thừa 1)',
          timing: 'Mục tiêu ~12–14 phút',
          steps: [
            'Đọc lướt toàn bộ 8 tiêu đề trước để nắm khung ý chính của bài đọc.',
            'Với từng đoạn, đọc kỹ câu đầu tiên và câu cuối cùng để nắm ý chủ đạo (không sa đà vào chi tiết nhỏ).',
            'Làm các đoạn rõ ràng trước, sau đó dùng phương pháp loại trừ để tìm ra 1 tiêu đề thừa.'
          ],
          tips: 'Tiêu đề đúng bao quát cả đoạn văn; tiêu đề bẫy thường chỉ nhắc một chi tiết phụ hoặc từ trùng lặp.'
        };
      default:
        return {
          title: 'Lộ trình luyện Reading Aptis (Part 1 → Part 4)',
          timing: '35 phút trong bài thi thật',
          steps: [
            'Chọn từng Part phía trên để làm quen chắc từng dạng bài trước khi ghép vào bài thi thử 35 phút.',
            'Ở Chế độ Học, bạn không bị áp lực đồng hồ và được xem giải thích chi tiết từng câu ngay sau khi nộp.',
            'Ghi lại các cụm collocation mới vào sổ Từ vựng để ôn SRS hằng ngày.'
          ],
          tips: 'Luyện lần lượt Part 1 → Part 2 → Part 3 → Part 4 để giữ nhịp đọc ổn định.'
        };
    }
  }

  listeningGuide(part: number): PartGuide {
    switch (part) {
      case 1:
        return {
          title: 'Listening Part 1 — Bắt thông tin cụ thể & Bẫy đổi ý',
          timing: '2 lượt nghe trong thi thật',
          steps: [
            'Đọc câu hỏi trước khi bấm phát để biết cần bắt loại dữ liệu nào (số điện thoại, giờ, giá tiền, phòng hay địa điểm).',
            'Nghe hết câu — người nói rất hay đổi ý ở nửa sau bằng "actually", "sorry", "not ... anymore", "instead".',
            'Chú ý phép cộng/trừ nhẩm nhẹ (2 áo × £9 + 1 mũ £6 = £24; phòng £80 + bữa sáng £10 = £90).'
          ],
          tips: 'Trong Chế độ Học bạn được nghe lại không giới hạn và mở script đối chiếu ngay sau khi nộp.'
        };
      case 2:
        return {
          title: 'Listening Part 2 — Ghép 4 người nói với 6 lựa chọn (thừa 2)',
          timing: '4 người nói ngắn',
          steps: [
            'Đọc trước cả 6 lựa chọn và đoán trước các cách diễn đạt đồng nghĩa (paraphrase).',
            'Mỗi người nói chỉ khớp 1 lựa chọn chính phản ánh ý tổng thể, không chọn vội theo 1 từ lẻ.',
            'Có 2 lựa chọn thừa để gây nhiễu.'
          ],
          tips: 'Ví dụ nghe "watched tutorials without lessons" → khớp với "I learned it online".'
        };
      case 3:
        return {
          title: 'Listening Part 3 — Hội thoại Man / Woman / Both',
          timing: '4 nhận định cho mỗi hội thoại',
          steps: [
            'Đọc trước 4 nhận định để biết cần theo dõi quan điểm về vấn đề gì.',
            'Nếu người A nêu ý và người B đáp "I agree / True / That sounds fair / It will" → chọn BOTH.',
            'Nếu người B phản biện bằng "but / though / I\'d rather / I don\'t mind" → chỉ chọn người nêu ý ban đầu.'
          ],
          tips: 'Tập trung vào câu phản hồi ngay sau ý kiến để phân biệt 1 người nói hay cả 2 cùng đồng tình.'
        };
      case 4:
        return {
          title: 'Listening Part 4 — Bài nói dài (Thái độ & Mục đích)',
          timing: '2 câu hỏi / bài nói',
          steps: [
            'Câu hỏi thường xoay quanh: mục đích gọi/thông báo (Why...), thái độ người nói (How do they feel...), hoặc lời khuyên (What does the speaker recommend...).',
            'Chú ý giọng điệu tổng thể và câu chốt ở cuối đoạn (So my advice is... / Still, I\'d say...).',
            'Sau khi nộp, đọc lại script để gạch chân câu chứa đáp án và câu bẫy.'
          ],
          tips: 'Đáp án đúng ở Part 4 thường là câu tóm gọn ý chính hoặc lời khuyên ở nửa cuối bài nói.'
        };
      default:
        return {
          title: 'Lộ trình luyện Listening Aptis (Part 1 → Part 4)',
          timing: '40 phút trong bài thi thật',
          steps: [
            'Chọn từng Part phía trên để rèn tai theo từng dạng bẫy riêng (số liệu, ghép người nói, Man/Woman/Both, bài nói dài).',
            'Trong Chế độ Học, bạn có thể nghe lại nhiều lần rồi bấm Nộp bài để mở toàn bộ script & giải thích tiếng Việt.',
            'Khi đã quen dạng, sang mục Đề & Thi thử để luyện giới hạn tối đa 2 lượt nghe như thi thật.'
          ],
          tips: 'Hãy thử nghe trọn lượt 1 để nắm ý, lượt 2 để chốt đáp án trước khi xem script.'
        };
    }
  }
}
