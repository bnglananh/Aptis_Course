import { Component, Input } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-page-header',
  standalone: true,
  imports: [CommonModule, RouterLink],
  styles: [`
    .ph-wrap {
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      gap: 16px;
      margin-bottom: 24px;
      padding-bottom: 16px;
      border-bottom: 1px solid var(--color-border-light);
      flex-wrap: wrap;
    }
    .ph-breadcrumb {
      font-size: 12.5px;
      color: var(--color-text-secondary);
      margin-bottom: 6px;
      display: flex;
      align-items: center;
      gap: 6px;
    }
    .ph-title {
      margin: 0 0 4px 0;
      font-size: var(--text-2xl);
      font-weight: 600;
      color: var(--color-primary);
      line-height: 1.3;
      letter-spacing: -0.015em;
    }
    .ph-sub {
      margin: 0;
      font-size: var(--text-sm);
      color: var(--color-text-secondary);
      max-width: 620px;
    }
    .ph-actions {
      display: flex;
      align-items: center;
      gap: 10px;
      flex-wrap: wrap;
    }
  `],
  template: `
    <header class="ph-wrap">
      <div>
        <nav class="ph-breadcrumb" aria-label="Breadcrumb" *ngIf="breadcrumb">
          <a routerLink="/dashboard">Tổng quan</a>
          <span aria-hidden="true">/</span>
          <span>{{ breadcrumb }}</span>
        </nav>
        <h1 class="ph-title">{{ title }}</h1>
        <p class="ph-sub" *ngIf="subtitle">{{ subtitle }}</p>
      </div>
      <div class="ph-actions">
        <ng-content></ng-content>
      </div>
    </header>
  `
})
export class PageHeaderComponent {
  @Input({ required: true }) title = '';
  @Input() subtitle?: string;
  @Input() breadcrumb?: string;
}
