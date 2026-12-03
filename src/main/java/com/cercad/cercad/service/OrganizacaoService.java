
package com.cercad.cercad.service;

import com.cercad.cercad.dto.CriarOrganizacaoRequest;
import com.cercad.cercad.model.Organizacao;

import java.util.List;

public interface OrganizacaoService {

    Organizacao cadastrar(CriarOrganizacaoRequest request);

    List<Organizacao> listar();

    Organizacao buscarPorId(Long id);

    Organizacao atualizar(Long id, CriarOrganizacaoRequest request);

    void excluir(Long id);

    List<Organizacao> buscarComFiltros(String nome, String tipo);

}
