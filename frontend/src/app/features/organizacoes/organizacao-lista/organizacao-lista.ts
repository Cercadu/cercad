
import {
  Component,
  OnInit,
  ChangeDetectorRef,
  DestroyRef,
  inject
} from '@angular/core';

import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import {
  Subject,
  EMPTY,
  debounceTime,
  switchMap,
  catchError
} from 'rxjs';

import { takeUntilDestroyed } from '@angular/core/rxjs-interop';

import { OrganizacaoFormulario } from
    '../organizacao-formulario/organizacao-formulario';

import {
  Organizacao,
  OrganizacaoService
} from '../../../core/services/organizacao';

@Component({
  selector: 'app-organizacao-lista',
  standalone: true,
  imports: [
    CommonModule,
    FormsModule,
    OrganizacaoFormulario
  ],
  templateUrl: './organizacao-lista.html',
  styleUrl: './organizacao-lista.scss'
})
export class OrganizacaoLista implements OnInit {

  private readonly organizacaoService =
    inject(OrganizacaoService);

  private readonly cdr = inject(ChangeDetectorRef);
  private readonly destroyRef = inject(DestroyRef);

  private readonly buscar$ = new Subject<void>();

  organizacoes: Organizacao[] = [];

  carregando = false;
  erro = '';
  mensagemSucesso = '';

  mostrarFormulario = false;
  organizacaoSelecionada: Organizacao | null = null;

  excluindoId: number | null = null;

  filtroPesquisa = '';
  filtroTipo = '';

  ngOnInit(): void {

    this.buscar$.pipe(

      debounceTime(300),

      switchMap(() =>
        this.organizacaoService.listar(
          this.filtroPesquisa,
          this.filtroTipo
        ).pipe(
          catchError(erro => {
            console.error(
              'Erro ao listar organizações:',
              erro
            );

            this.erro =
              'Não foi possível carregar as organizações.';

            this.carregando = false;
            this.cdr.markForCheck();

            return EMPTY;
          })
        )
      ),

      takeUntilDestroyed(this.destroyRef)

    ).subscribe(dados => {

      this.organizacoes = dados;
      this.carregando = false;
      this.cdr.markForCheck();

    });

    this.carregarOrganizacoes();
  }

  carregarOrganizacoes(): void {
    this.carregando = true;
    this.erro = '';

    this.buscar$.next();
  }

  limparFiltros(): void {
    this.filtroPesquisa = '';
    this.filtroTipo = '';

    this.carregarOrganizacoes();
  }

  abrirFormulario(): void {
    this.organizacaoSelecionada = null;
    this.mostrarFormulario = true;
    this.mensagemSucesso = '';
  }

  editarOrganizacao(organizacao: Organizacao): void {
    this.organizacaoSelecionada = organizacao;
    this.mostrarFormulario = true;
    this.mensagemSucesso = '';
  }

  fecharFormulario(): void {
    this.mostrarFormulario = false;
    this.organizacaoSelecionada = null;
  }

  aoCadastrar(): void {
    const foiEdicao =
      this.organizacaoSelecionada !== null;

    this.fecharFormulario();

    this.mensagemSucesso = foiEdicao
      ? 'Organização atualizada com sucesso!'
      : 'Organização cadastrada com sucesso!';

    this.carregarOrganizacoes();
  }

  excluirOrganizacao(organizacao: Organizacao): void {

    if (this.excluindoId !== null) {
      return;
    }

    const confirmou = window.confirm(
      `Deseja realmente excluir a organização "${organizacao.nome}"?`
    );

    if (!confirmou) {
      return;
    }

    this.excluindoId = organizacao.id;
    this.erro = '';
    this.mensagemSucesso = '';

    this.organizacaoService.excluir(organizacao.id)
      .subscribe({

        next: () => {

          this.organizacoes =
            this.organizacoes.filter(
              item => item.id !== organizacao.id
            );

          this.excluindoId = null;

          this.mensagemSucesso =
            'Organização excluída com sucesso!';

          this.cdr.markForCheck();
        },

        error: erro => {

          console.error(
            'Erro ao excluir organização:',
            erro
          );

          this.excluindoId = null;

          this.erro = erro.status === 404
            ? 'Organização não encontrada. Atualize a listagem.'
            : 'Não foi possível excluir a organização.';

          this.cdr.markForCheck();
        }
      });
  }
}
