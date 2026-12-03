import {
  Component,
  EventEmitter,
  Input,
  OnChanges,
  Output,
  SimpleChanges,
  inject,
  ChangeDetectorRef
} from '@angular/core';
import { CommonModule } from '@angular/common';
import {
  FormBuilder,
  ReactiveFormsModule,
  Validators
} from '@angular/forms';
import {
  Organizacao,
  OrganizacaoService
} from '../../../core/services/organizacao';

@Component({
  selector: 'app-organizacao-formulario',
  standalone: true,
  imports: [CommonModule, ReactiveFormsModule],
  templateUrl: './organizacao-formulario.html',
  styleUrl: './organizacao-formulario.scss'
})
export class OrganizacaoFormulario implements OnChanges {

  private readonly fb = inject(FormBuilder);
  private readonly organizacaoService = inject(OrganizacaoService);
  private readonly cdr = inject(ChangeDetectorRef);

  @Output() cadastrado = new EventEmitter<void>();
  @Output() cancelar = new EventEmitter<void>();
  @Input() organizacao: Organizacao | null = null;

  salvando = false;
  erro = '';

  ngOnChanges(changes: SimpleChanges): void {
    if (changes['organizacao'] && this.organizacao) {
      this.formulario.patchValue({
        nome: this.organizacao.nome,
        tipo: this.organizacao.tipo
      });
    }
  }

  formulario = this.fb.nonNullable.group({
    nome: ['', Validators.required],
    tipo: ['', Validators.required]
  });

  salvar(): void {
    if (this.formulario.invalid || this.salvando) {
      this.formulario.markAllAsTouched();
      return;
    }

    this.salvando = true;
    this.erro = '';

    const dados = this.formulario.getRawValue();

    const requisicao = this.organizacao
      ? this.organizacaoService.atualizar(this.organizacao.id, dados)
      : this.organizacaoService.cadastrar(dados);

    requisicao.subscribe({
      next: () => {
        this.salvando = false;
        this.cadastrado.emit();
        this.cdr.markForCheck();
      },
      error: (erro) => {
        console.error('Erro ao salvar organização:', erro);
        this.erro = 'Não foi possível salvar a organização.';
        this.salvando = false;
        this.cdr.markForCheck();
      }
    });
  }
}
