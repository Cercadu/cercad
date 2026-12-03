
package com.cercad.cercad.service.impl;

import com.cercad.cercad.dto.CriarOrganizacaoRequest;
import com.cercad.cercad.exception.OrganizacaoNaoEncontradaException;
import com.cercad.cercad.model.Organizacao;
import com.cercad.cercad.repository.OrganizacaoRepository;
import com.cercad.cercad.service.OrganizacaoService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class OrganizacaoServiceImpl implements OrganizacaoService {

    private final OrganizacaoRepository organizacaoRepository;

    public OrganizacaoServiceImpl(
            OrganizacaoRepository organizacaoRepository) {
        this.organizacaoRepository = organizacaoRepository;
    }

    @Override
    public Organizacao cadastrar(CriarOrganizacaoRequest request) {

        Organizacao organizacao = new Organizacao(
                null,
                request.getNome(),
                request.getTipo()
        );

        return organizacaoRepository.save(organizacao);
    }

    @Override
    public List<Organizacao> listar() {
        return organizacaoRepository.findAll();
    }

    @Override
    public Organizacao buscarPorId(Long id) {
        return organizacaoRepository.findById(id)
                .orElseThrow(() -> new OrganizacaoNaoEncontradaException(id));
    }


    @Override
    public Organizacao atualizar(
            Long id,
            CriarOrganizacaoRequest request
    ) {
        Organizacao organizacao = buscarPorId(id);

        organizacao.setNome(request.getNome());
        organizacao.setTipo(request.getTipo());

        return organizacaoRepository.save(organizacao);
    }

    @Override
    public void excluir(Long id) {
        Organizacao organizacao = buscarPorId(id);

        organizacaoRepository.delete(organizacao);
    }

    @Override
    public List<Organizacao> buscarComFiltros(String nome, String tipo) {
        return organizacaoRepository.buscarComFiltros(nome, tipo);
    }

}
