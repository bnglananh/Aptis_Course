import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NzTabsModule } from 'ng-zorro-antd/tabs';
import { NzTableModule } from 'ng-zorro-antd/table';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzSelectModule } from 'ng-zorro-antd/select';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { NzCheckboxModule } from 'ng-zorro-antd/checkbox';
import { NzModalModule } from 'ng-zorro-antd/modal';
import { ApiService } from '../../core/api.service';
import { LessonSummary, UserProfile } from '../../core/models';
import { PageHeaderComponent } from '../../shared/page-header.component';

@Component({
  selector: 'app-admin',
  standalone: true,
  imports: [CommonModule, FormsModule, NzTabsModule, NzTableModule, NzButtonModule, NzInputModule, NzSelectModule, NzAlertModule, NzCheckboxModule, NzModalModule, PageHeaderComponent],
  styles: [`
    .admin-stack {
      display: flex;
      flex-direction: column;
      gap: 20px;
    }
    .table-scroll-wrap {
      width: 100%;
      overflow-x: auto;
    }
    .role-badges {
      display: flex;
      flex-wrap: wrap;
      gap: 6px;
      align-items: center;
    }
    .action-btns {
      display: flex;
      flex-wrap: nowrap;
      gap: 6px;
      align-items: center;
    }
    .admin-form-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 14px;
    }
    @media (max-width: 720px) {
      .admin-form-grid {
        grid-template-columns: 1fr;
      }
    }
  `],
  template: `
    <app-page-header
      title="Quản trị nội dung & Tài khoản"
      subtitle="Quản lý danh sách thành viên, vòng đời nội dung (Bản nháp → Đã duyệt → Đã xuất bản) và hạn mức AI."
      breadcrumb="Quản trị"
    ></app-page-header>

    <div class="notice-bar">
      <strong>Nguyên tắc riêng tư:</strong> Quản trị viên chỉ quản lý tài khoản, nội dung và thống kê sử dụng AI — không truy cập bài làm hay bản ghi âm riêng tư của người học.
    </div>

    <nz-alert *ngIf="msg()" nzType="success" [nzMessage]="msg()!" nzShowIcon nzCloseable (nzOnClose)="msg.set(null)" style="margin-bottom:14px;"></nz-alert>

    <nz-tabset>
      <!-- LESSONS CMS -->
      <nz-tab nzTitle="Quản lý bài học">
        <div class="admin-stack">
          <section class="surface-panel">
            <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;margin-bottom:12px;flex-wrap:wrap;">
              <h2 class="section-heading" style="margin:0;">Danh sách bài học</h2>
              <div style="display:flex;gap:8px;flex-wrap:wrap;">
                <input nz-input [(ngModel)]="lessonSearch" placeholder="Tìm tiêu đề..." style="width:220px;" />
                <nz-select [(ngModel)]="lessonStatusFilter" nzPlaceHolder="Trạng thái" nzAllowClear style="width:150px;">
                  <nz-option nzValue="DRAFT" nzLabel="Bản nháp"></nz-option>
                  <nz-option nzValue="REVIEW" nzLabel="Đã duyệt"></nz-option>
                  <nz-option nzValue="PUBLISHED" nzLabel="Đã xuất bản"></nz-option>
                  <nz-option nzValue="ARCHIVED" nzLabel="Lưu trữ"></nz-option>
                </nz-select>
              </div>
            </div>

            <div class="table-scroll-wrap">
              <nz-table #lTbl [nzData]="filteredLessons()" [nzPageSize]="8" nzSize="small">
              <thead>
                <tr>
                  <th>Tiêu đề</th>
                  <th>Kỹ năng</th>
                  <th>Trạng thái</th>
                  <th>Cập nhật</th>
                </tr>
              </thead>
              <tbody>
                <tr *ngFor="let l of lTbl.data">
                  <td style="font-weight:500;">{{ l.title }}</td>
                  <td>{{ l.skill }} P{{ l.partNumber }}</td>
                  <td>
                    <span class="status-badge"
                          [ngClass]="{
                            'status-badge--teal': l.status === 'PUBLISHED',
                            'status-badge--accent': l.status === 'DRAFT' || l.status === 'REVIEW',
                            'status-badge--neutral': l.status === 'ARCHIVED'
                          }">
                      {{ statusLabel(l.status) }}
                    </span>
                  </td>
                  <td style="white-space:nowrap;">
                    <button
                      nz-button
                      nzSize="small"
                      [disabled]="l.status === 'REVIEW' || l.status === 'PUBLISHED'"
                      (click)="setLessonStatus(l.id, 'REVIEW')"
                      style="margin-right:4px;"
                    >Duyệt</button>
                    <button
                      nz-button
                      nzSize="small"
                      nzType="primary"
                      [disabled]="l.status === 'PUBLISHED'"
                      (click)="setLessonStatus(l.id, 'PUBLISHED')"
                      style="margin-right:4px;"
                    >Xuất bản</button>
                    <button
                      nz-button
                      nzSize="small"
                      [disabled]="l.status === 'ARCHIVED'"
                      (click)="setLessonStatus(l.id, 'ARCHIVED')"
                    >Lưu trữ</button>
                  </td>
                </tr>
              </tbody>
              </nz-table>
            </div>
          </section>

          <section class="surface-panel">
            <h2 class="section-heading">Tạo bài học mới (Bản nháp)</h2>
            <div style="display:flex;flex-direction:column;gap:12px;">
              <div class="admin-form-grid">
                <div>
                  <label style="display:block;font-size:13px;font-weight:600;margin-bottom:4px;">Tiêu đề bài học</label>
                  <input nz-input [(ngModel)]="newLesson.title" placeholder="Ví dụ: Chiến lược làm Reading Part 3" />
                </div>
                <div style="display:grid;grid-template-columns:1fr 1fr;gap:10px;">
                  <div>
                    <label style="display:block;font-size:13px;font-weight:600;margin-bottom:4px;">Kỹ năng</label>
                    <nz-select [(ngModel)]="newLesson.skill" style="width:100%;">
                      <nz-option nzValue="GRAMMAR_VOCAB" nzLabel="Grammar & Vocab"></nz-option>
                      <nz-option nzValue="READING" nzLabel="Reading"></nz-option>
                      <nz-option nzValue="LISTENING" nzLabel="Listening"></nz-option>
                      <nz-option nzValue="WRITING" nzLabel="Writing"></nz-option>
                      <nz-option nzValue="SPEAKING" nzLabel="Speaking"></nz-option>
                    </nz-select>
                  </div>
                  <div>
                    <label style="display:block;font-size:13px;font-weight:600;margin-bottom:4px;">Chủ đề</label>
                    <input nz-input [(ngModel)]="newLesson.topic" placeholder="education" />
                  </div>
                </div>
              </div>
              <div>
                <label style="display:block;font-size:13px;font-weight:600;margin-bottom:4px;">Mục tiêu bài học</label>
                <textarea nz-input rows="3" [(ngModel)]="newLesson.summary" placeholder="Mô tả ngắn gọn mục tiêu bài học..."></textarea>
              </div>
              <div>
                <button nz-button nzType="primary" (click)="createLesson()">Lưu bản nháp</button>
              </div>
            </div>
          </section>
        </div>
      </nz-tab>

      <!-- USERS -->
      <nz-tab nzTitle="Quản lý tài khoản">
        <div class="admin-stack">
          <section class="surface-panel">
            <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;margin-bottom:12px;flex-wrap:wrap;">
              <h2 class="section-heading" style="margin:0;">Thành viên nhóm học</h2>
              <input nz-input [(ngModel)]="userSearch" placeholder="Tìm tên hoặc email..." style="width:240px;" />
            </div>

            <div class="table-scroll-wrap">
              <nz-table #uTbl [nzData]="filteredUsers()" [nzPageSize]="10" nzSize="small">
                <thead>
                  <tr>
                    <th>Họ tên</th>
                    <th>Email</th>
                    <th>Vai trò</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                  </tr>
                </thead>
                <tbody>
                  <tr *ngFor="let u of uTbl.data">
                    <td style="font-weight:500;">{{ u.fullName }}</td>
                    <td>{{ u.email }}</td>
                    <td>
                      <div class="role-badges">
                        <span *ngFor="let r of u.roles" class="status-badge" [ngClass]="r === 'ADMIN' ? 'status-badge--primary' : 'status-badge--neutral'">
                          {{ r }}
                        </span>
                      </div>
                    </td>
                    <td>
                      <span class="status-badge" [ngClass]="u.active ? 'status-badge--teal' : 'status-badge--error'">
                        {{ u.active ? 'Hoạt động' : 'Đã khóa' }}
                      </span>
                    </td>
                    <td>
                      <div class="action-btns">
                        <button nz-button nzSize="small" (click)="openResetPassword(u)">Đặt lại MK</button>
                        <button nz-button nzSize="small" (click)="toggleUser(u)">{{ u.active ? 'Khóa' : 'Mở khóa' }}</button>
                      </div>
                    </td>
                  </tr>
                </tbody>
              </nz-table>
            </div>
          </section>

          <section class="surface-panel">
            <h2 class="section-heading">Tạo tài khoản nội bộ mới</h2>
            <div class="admin-form-grid" style="margin-bottom:12px;">
              <input nz-input [(ngModel)]="newUser.fullName" placeholder="Họ và tên" />
              <input nz-input [(ngModel)]="newUser.email" placeholder="Email (vd: ban3@aptisstudy.local)" />
              <input nz-input type="password" [(ngModel)]="newUser.password" placeholder="Mật khẩu tạm (tối thiểu 8 ký tự)" />
              <nz-select [(ngModel)]="newUser.targetLevel" style="width:100%;">
                <nz-option nzValue="B1" nzLabel="Mục tiêu B1"></nz-option>
                <nz-option nzValue="B2" nzLabel="Mục tiêu B2"></nz-option>
              </nz-select>
            </div>
            <div style="display:flex;justify-content:space-between;align-items:center;gap:12px;flex-wrap:wrap;">
              <label nz-checkbox [(ngModel)]="newUser.admin">Cấp quyền Quản trị viên</label>
              <button nz-button nzType="primary" (click)="createUser()">Tạo tài khoản</button>
            </div>
          </section>
        </div>
      </nz-tab>

      <!-- AI USAGE -->
      <nz-tab nzTitle="Giám sát sử dụng AI">
        <section class="surface-panel" *ngIf="aiUsage() as u">
          <h2 class="section-heading">Thống kê 30 ngày gần nhất</h2>
          <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin-bottom:18px;">
            <div style="padding:12px;border:1px solid var(--color-border-light);border-radius:var(--radius-md);">
              <div class="muted-text">Nhà cung cấp & Model</div>
              <strong>{{ u['provider'] }} · {{ u['model'] }}</strong>
            </div>
            <div style="padding:12px;border:1px solid var(--color-border-light);border-radius:var(--radius-md);">
              <div class="muted-text">Tổng lượt gọi (Lỗi)</div>
              <strong>{{ u['last30DaysRequests'] }} lượt ({{ u['last30DaysFailedRequests'] }} lỗi)</strong>
            </div>
            <div style="padding:12px;border:1px solid var(--color-border-light);border-radius:var(--radius-md);">
              <div class="muted-text">Token & Audio STT</div>
              <strong>In {{ u['last30DaysInputTokens'] }} / Out {{ u['last30DaysOutputTokens'] }} · {{ u['last30DaysAudioSeconds'] }}s</strong>
            </div>
          </div>

          <p class="muted-text" style="margin-bottom:14px;">
            Hạn mức cấu hình mỗi người/ngày: Writing {{ u['dailyWritingQuota'] }} lượt · Speaking {{ u['dailySpeakingQuota'] }} lượt.
          </p>

          <button nz-button [nzDanger]="!!u['globalAiEnabled']" [nzType]="u['globalAiEnabled'] ? 'default' : 'primary'" (click)="toggleAi(!u['globalAiEnabled'])">
            {{ u['globalAiEnabled'] ? 'Tạm tắt AI toàn hệ thống (bảo vệ ngân sách)' : 'Bật lại dịch vụ AI toàn hệ thống' }}
          </button>
        </section>
      </nz-tab>
    </nz-tabset>

    <!-- Admin Reset Password Modal -->
    <nz-modal
      [nzVisible]="!!resetTarget()"
      nzTitle="Đặt lại mật khẩu người dùng"
      (nzOnCancel)="closeResetModal()"
      (nzOnOk)="confirmResetPassword()"
      nzOkText="Lưu mật khẩu mới"
      nzCancelText="Hủy"
      [nzOkLoading]="resettingPassword()"
    >
      <ng-container *nzModalContent>
        <div *ngIf="resetTarget() as target" style="display:flex;flex-direction:column;gap:12px;">
          <p style="margin:0;font-size:14px;">
            Đặt lại mật khẩu cho <strong>{{ target.fullName }}</strong>
            <span class="muted-text">({{ target.email }})</span>
          </p>
          <nz-alert *ngIf="resetError()" nzType="error" [nzMessage]="resetError()!" nzShowIcon></nz-alert>
          <div>
            <label for="adminNewPassword" style="display:block;font-size:13px;font-weight:600;margin-bottom:6px;">
              Mật khẩu mới (tối thiểu 8 ký tự)
            </label>
            <input
              id="adminNewPassword"
              nz-input
              type="text"
              [(ngModel)]="resetNewPassword"
              placeholder="Nhập mật khẩu mới (vd: Aptis@2026)"
              (keyup.enter)="confirmResetPassword()"
            />
          </div>
          <div style="display:flex;justify-content:space-between;align-items:center;gap:8px;">
            <span class="muted-text" style="font-size:12px;">Mật khẩu mới có hiệu lực ngay ở lần đăng nhập tiếp theo.</span>
            <button nz-button nzSize="small" (click)="resetNewPassword = 'Learner@123456'">Dùng mặc định</button>
          </div>
        </div>
      </ng-container>
    </nz-modal>
  `
})
export class AdminComponent implements OnInit {
  private readonly api = inject(ApiService);
  users = signal<UserProfile[]>([]);
  lessons = signal<LessonSummary[]>([]);
  aiUsage = signal<Record<string, unknown> | null>(null);
  msg = signal<string | null>(null);

  resetTarget = signal<UserProfile | null>(null);
  resetNewPassword = '';
  resetError = signal<string | null>(null);
  resettingPassword = signal(false);

  lessonSearch = '';
  lessonStatusFilter: string | null = null;
  userSearch = '';

  newUser = { fullName: '', email: '', password: '', targetLevel: 'B1', admin: false };
  newLesson = { title: '', skill: 'GRAMMAR_VOCAB', partNumber: 1, topic: 'education', estimatedLevel: 'B1', status: 'DRAFT', summary: '' };

  ngOnInit(): void {
    this.loadAll();
  }

  filteredLessons(): LessonSummary[] {
    const q = this.lessonSearch.trim().toLowerCase();
    return this.lessons().filter((l) => {
      const matchText = !q || l.title.toLowerCase().includes(q) || l.skill.toLowerCase().includes(q);
      const matchStatus = !this.lessonStatusFilter || l.status === this.lessonStatusFilter;
      return matchText && matchStatus;
    });
  }

  filteredUsers(): UserProfile[] {
    const q = this.userSearch.trim().toLowerCase();
    return this.users().filter((u) => !q || u.fullName.toLowerCase().includes(q) || u.email.toLowerCase().includes(q));
  }

  statusLabel(status: string): string {
    switch (status) {
      case 'DRAFT': return 'Bản nháp';
      case 'REVIEW': return 'Đã duyệt';
      case 'PUBLISHED': return 'Đã xuất bản';
      case 'ARCHIVED': return 'Lưu trữ';
      default: return status;
    }
  }

  loadAll(): void {
    this.api.adminListUsers().subscribe((u) => this.users.set(u));
    this.api.adminListLessons().subscribe((l) => this.lessons.set(l));
    this.api.adminGetAiUsage().subscribe((a) => this.aiUsage.set(a));
  }

  createUser(): void {
    this.api.adminCreateUser(this.newUser).subscribe(() => {
      this.msg.set('Đã tạo tài khoản thành công.');
      this.newUser = { fullName: '', email: '', password: '', targetLevel: 'B1', admin: false };
      this.loadAll();
    });
  }

  toggleUser(u: UserProfile): void {
    this.api.adminToggleUserActive(u.id, !u.active).subscribe(() => this.loadAll());
  }

  openResetPassword(u: UserProfile): void {
    this.resetTarget.set(u);
    this.resetNewPassword = '';
    this.resetError.set(null);
  }

  closeResetModal(): void {
    this.resetTarget.set(null);
    this.resetNewPassword = '';
    this.resetError.set(null);
  }

  confirmResetPassword(): void {
    const target = this.resetTarget();
    if (!target) return;
    const pwd = this.resetNewPassword.trim();
    if (pwd.length < 8) {
      this.resetError.set('Mật khẩu mới cần tối thiểu 8 ký tự.');
      return;
    }
    this.resettingPassword.set(true);
    this.resetError.set(null);
    this.api.adminResetUserPassword(target.id, pwd).subscribe({
      next: () => {
        this.resettingPassword.set(false);
        this.msg.set(`Đã đặt lại mật khẩu mới cho ${target.fullName} (${target.email}).`);
        this.closeResetModal();
      },
      error: (err) => {
        this.resettingPassword.set(false);
        this.resetError.set(err?.error?.message || 'Không thể đặt lại mật khẩu lúc này.');
      }
    });
  }

  createLesson(): void {
    this.api.adminCreateLesson({ ...this.newLesson, sections: [] }).subscribe(() => {
      this.msg.set('Đã tạo bài học bản nháp.');
      this.newLesson.title = '';
      this.newLesson.summary = '';
      this.loadAll();
    });
  }

  setLessonStatus(id: number, status: string): void {
    this.api.adminUpdateLessonStatus(id, status).subscribe(() => {
      this.msg.set('Đã cập nhật trạng thái thành ' + this.statusLabel(status));
      this.loadAll();
    });
  }

  toggleAi(enabled: boolean): void {
    this.api.adminToggleGlobalAi(enabled).subscribe(() => {
      this.msg.set(enabled ? 'Đã bật lại dịch vụ AI.' : 'Đã tạm tắt dịch vụ AI để bảo vệ ngân sách.');
      this.loadAll();
    });
  }
}
