import { Routes } from '@angular/router';

export const routes: Routes = [
  {
    path: '',
    redirectTo: 'organizacoes',
    pathMatch: 'full'
  },
  {
    path: 'organizacoes',
    loadComponent: () =>
      import('./features/organizacoes/organizacao-lista/organizacao-lista')
        .then(m => m.OrganizacaoLista)
  },
  {
    path: '**',
    redirectTo: 'organizacoes'
  }
];
