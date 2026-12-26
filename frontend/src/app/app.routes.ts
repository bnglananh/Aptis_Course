import { Routes } from '@angular/router';
import { adminGuard, authGuard } from './core/auth.guard';

export const routes: Routes = [
  {
    path: 'login',
    loadComponent: () => import('./features/auth/login.component').then((m) => m.LoginComponent)
  },
  {
    path: 'dashboard',
    canActivate: [authGuard],
    loadComponent: () => import('./features/progress/dashboard.component').then((m) => m.DashboardComponent)
  },
  {
    path: 'lessons',
    canActivate: [authGuard],
    loadComponent: () => import('./features/lessons/lessons.component').then((m) => m.LessonsComponent)
  },
  {
    path: 'reading-listening',
    canActivate: [authGuard],
    loadComponent: () =>
      import('./features/practice/reading-listening.component').then((m) => m.ReadingListeningComponent)
  },
  {
    path: 'practice',
    canActivate: [authGuard],
    loadComponent: () => import('./features/practice/practice.component').then((m) => m.PracticeComponent)
  },
  {
    path: 'exams',
    canActivate: [authGuard],
    loadComponent: () => import('./features/exams/exams.component').then((m) => m.ExamsComponent)
  },
  {
    path: 'exams/attempt/:id',
    canActivate: [authGuard],
    loadComponent: () => import('./features/exams/attempt-runner.component').then((m) => m.AttemptRunnerComponent)
  },
  {
    path: 'vocabulary',
    canActivate: [authGuard],
    loadComponent: () => import('./features/vocabulary/vocabulary.component').then((m) => m.VocabularyComponent)
  },
  {
    path: 'templates',
    canActivate: [authGuard],
    loadComponent: () => import('./features/lessons/templates.component').then((m) => m.TemplatesComponent)
  },
  {
    path: 'progress',
    canActivate: [authGuard],
    loadComponent: () => import('./features/progress/dashboard.component').then((m) => m.DashboardComponent)
  },
  {
    path: 'admin',
    canActivate: [adminGuard],
    loadComponent: () => import('./features/admin/admin.component').then((m) => m.AdminComponent)
  },
  { path: '', redirectTo: 'dashboard', pathMatch: 'full' },
  { path: '**', redirectTo: 'dashboard' }
];
