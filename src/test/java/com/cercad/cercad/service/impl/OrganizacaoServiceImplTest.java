
package com.cercad.cercad.service.impl;

import com.cercad.cercad.dto.CriarOrganizacaoRequest;
import com.cercad.cercad.model.Organizacao;
import com.cercad.cercad.repository.OrganizacaoRepository;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;

import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class OrganizacaoServiceImplTest {

    @Mock
    private OrganizacaoRepository organizacaoRepository;

    @InjectMocks
    private OrganizacaoServiceImpl organizacaoService;

    @Test
    void deveCadastrarOrganizacao() {

        CriarOrganizacaoRequest request = new CriarOrganizacaoRequest();
        request.setNome("Paroquia Sao Jose");
        request.setTipo("IGREJA");

        Organizacao organizacaoSalva =
                new Organizacao(1L, "Paroquia Sao Jose", "IGREJA");

        when(organizacaoRepository.save(any(Organizacao.class)))
                .thenReturn(organizacaoSalva);

        Organizacao resultado = organizacaoService.cadastrar(request);

        assertEquals(1L, resultado.getId());
        assertEquals("Paroquia Sao Jose", resultado.getNome());
        assertEquals("IGREJA", resultado.getTipo());

        verify(organizacaoRepository).save(any(Organizacao.class));
    }
}
