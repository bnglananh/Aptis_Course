import { Component, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NavigationEnd, NavigationError, Router, RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { filter } from 'rxjs/operators';
import { NzButtonModule } from 'ng-zorro-antd/button';
import { NzDrawerModule } from 'ng-zorro-antd/drawer';
import { AuthService } from './core/auth.service';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet, RouterLink, RouterLinkActive, NzButtonModule, NzDrawerModule],
  templateUrl: './app.html',
  styleUrl: './app.scss'
})
export class App {
  readonly auth = inject(AuthService);
  private readonly router = inject(Router);

  sidebarCollapsed = signal(false);
  mobileMenuOpen = signal(false);
  isFocusMode = signal(false);

  constructor() {
    this.router.events
      .pipe(filter((e): e is NavigationEnd => e instanceof NavigationEnd))
      .subscribe((e) => {
        this.isFocusMode.set(e.urlAfterRedirects.startsWith('/exams/attempt/'));
        this.mobileMenuOpen.set(false);
      });

    // Auto-recover if a lazy route chunk hash became stale after a rebuild/deploy
    this.router.events
      .pipe(filter((e): e is NavigationError => e instanceof NavigationError))
      .subscribe((e) => {
        const msg = String(e.error?.message || e.error || '');
        if (msg.includes('Failed to fetch dynamically imported module') || msg.includes('ChunkLoadError')) {
          const reloadKey = 'aptis_chunk_reload';
          if (sessionStorage.getItem(reloadKey) !== e.url) {
            sessionStorage.setItem(reloadKey, e.url);
            window.location.href = e.url;
          }
        }
      });
  }

  toggleSidebar(): void {
    this.sidebarCollapsed.update((v) => !v);
  }
}
