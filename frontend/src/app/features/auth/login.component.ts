import { Component, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { NzFormModule } from 'ng-zorro-antd/form';
import { NzInputModule } from 'ng-zorro-antd/input';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzAlertModule } from 'ng-zorro-antd/alert';
import { AuthService } from '../../core/auth.service';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [CommonModule, FormsModule, NzFormModule, NzInputModule, NzButtonModule, NzAlertModule],
  styles: [`
    .login-container {
      min-height: 100vh;
      background-color: var(--color-bg);
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      padding: 24px 16px;
    }
    .login-box {
      width: 100%;
      max-width: 420px;
      background-color: var(--color-surface);
      border: 1px solid var(--color-border);
      border-top: 4px solid var(--color-primary);
      border-radius: var(--radius-lg);
      padding: 32px 28px;
      box-shadow: var(--shadow-xs);
    }
    .brand-header {
      margin-bottom: 24px;
    }
    .brand-title {
      font-size: 22px;
      font-weight: 700;
      color: var(--color-primary);
      margin: 0 0 4px 0;
    }
    .brand-desc {
      font-size: 13.5px;
      color: var(--color-text-secondary);
      margin: 0;
    }
    .field-input {
      height: 40px !important;
    }
    .login-btn {
      height: 42px !important;
      font-size: 15px !important;
      margin-top: 4px;
    }
    .helper-row {
      margin-top: 20px;
      padding-top: 16px;
      border-top: 1px solid var(--color-border-light);
      font-size: 12.5px;
      color: var(--color-text-secondary);
    }
    .quick-fill {
      display: flex;
      gap: 8px;
      flex-wrap: wrap;
      margin-top: 8px;
    }
    .quick-btn {
      background-color: var(--color-bg);
      border: 1px solid var(--color-border);
      border-radius: var(--radius-pill);
      padding: 4px 12px;
      font-size: 12px;
      color: var(--color-primary);
      cursor: pointer;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    .quick-btn:hover {
      border-color: var(--color-primary);
      background-color: var(--color-primary-subtle);
    }
    .login-footnote {
      max-width: 420px;
      text-align: center;
      margin-top: 16px;
      font-size: 12px;
      color: var(--color-text-secondary);
      line-height: 1.5;
    }
  `],
  template: `
    <div class="login-container">
      <div class="login-box">
        <div class="brand-header">
          <h1 class="brand-title">Aptis Study</h1>
          <p class="brand-desc">Hệ thống tự học Aptis ESOL General (B1–B2) dành cho nhóm học</p>
        </div>

        <nz-alert
          *ngIf="error()"
          nzType="error"
          [nzMessage]="error()!"
          nzShowIcon
          style="margin-bottom:16px;"
        ></nz-alert>

        <form (ngSubmit)="submit()" nz-form nzLayout="vertical">
          <nz-form-item>
            <nz-form-label nzRequired nzFor="email">Email tài khoản</nz-form-label>
            <nz-form-control>
              <input
                nz-input
                class="field-input"
                id="email"
                name="email"
                type="email"
                [(ngModel)]="email"
                placeholder="lananh&#64;aptisstudy.local"
                autocomplete="email"
                required
              />
            </nz-form-control>
          </nz-form-item>

          <nz-form-item>
            <nz-form-label nzRequired nzFor="password">Mật khẩu</nz-form-label>
            <nz-form-control>
              <div style="display:flex;gap:8px;">
                <input
                  nz-input
                  class="field-input"
                  id="password"
                  name="password"
                  [type]="showPassword() ? 'text' : 'password'"
                  [(ngModel)]="password"
                  placeholder="Nhập mật khẩu được cấp"
                  autocomplete="current-password"
                  required
                />
                <button
                  nz-button
                  type="button"
                  class="field-input"
                  (click)="showPassword.set(!showPassword())"
                >
                  {{ showPassword() ? 'Ẩn' : 'Hiện' }}
                </button>
              </div>
            </nz-form-control>
          </nz-form-item>

          <button nz-button nzType="primary" nzBlock class="login-btn" [nzLoading]="loading()" type="submit">
            Đăng nhập
          </button>
        </form>

        <div class="helper-row">
          Tài khoản do quản trị viên cấp (dùng địa chỉ email đầy đủ). Điền nhanh email mẫu:
          <div class="quick-fill">
            <button type="button" class="quick-btn" (click)="email = 'lananh@aptisstudy.local'">lananh&#64;aptisstudy.local</button>
            <button type="button" class="quick-btn" (click)="email = 'admin@aptisstudy.local'">admin&#64;aptisstudy.local</button>
          </div>
        </div>
      </div>

      <p class="login-footnote">
        Ứng dụng luyện tập độc lập, không phải sản phẩm hay điểm thi chính thức của British Council.
      </p>
    </div>
  `
})
export class LoginComponent {
  private readonly auth = inject(AuthService);
  private readonly router = inject(Router);

  email = '';
  password = '';
  showPassword = signal(false);
  loading = signal(false);
  error = signal<string | null>(null);

  submit(): void {
    const trimmedEmail = this.email.trim();
    if (!trimmedEmail || !this.password) {
      this.error.set('Vui lòng nhập đầy đủ email và mật khẩu.');
      return;
    }
    if (!trimmedEmail.includes('@')) {
      this.error.set('Email chưa đúng định dạng. Vui lòng nhập đầy đủ (ví dụ: admin@aptisstudy.local).');
      return;
    }
    this.loading.set(true);
    this.error.set(null);
    this.auth.login(trimmedEmail, this.password).subscribe({
      next: () => {
        this.loading.set(false);
        this.router.navigate(['/dashboard']);
      },
      error: (err) => {
        this.loading.set(false);
        this.error.set(err?.error?.message || 'Email hoặc mật khẩu không đúng. Vui lòng kiểm tra lại.');
      }
    });
  }
}
