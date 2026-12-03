
import { Injectable, inject } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

// Modelo dos dados recebidos da API
export interface Organizacao {
  id: number;
  nome: string;
  tipo: string;
}

export interface CriarOrganizacaoRequest {
  nome: string;
  tipo: string;
}

@Injectable({
  providedIn: 'root'
})
export class OrganizacaoService {

  private readonly http = inject(HttpClient);
  private readonly apiUrl = '/api/organizacoes';

  listar(nome?: string, tipo?: string): Observable<Organizacao[]> {
    let params = new HttpParams();

    if (nome?.trim()) {
      params = params.set('nome', nome.trim());
    }

    if (tipo?.trim()) {
      params = params.set('tipo', tipo);
    }

    return this.http.get<Organizacao[]>(this.apiUrl, { params });
  }

  cadastrar(request: CriarOrganizacaoRequest): Observable<Organizacao> {
    return this.http.post<Organizacao>(
      this.apiUrl,
      request
    );
  }

  atualizar(
    id: number,
    request: CriarOrganizacaoRequest
  ): Observable<Organizacao> {
    return this.http.put<Organizacao>(
      `${this.apiUrl}/${id}`,
      request
    );
  }

  excluir(id: number): Observable<void> {
    return this.http.delete<void>(
      `${this.apiUrl}/${id}`
    );
  }
}
