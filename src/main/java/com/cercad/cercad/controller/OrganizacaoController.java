package com.cercad.cercad.controller;

import com.cercad.cercad.dto.CriarOrganizacaoRequest;
import com.cercad.cercad.model.Organizacao;
import com.cercad.cercad.service.OrganizacaoService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;

import java.util.List;

@RestController
@RequestMapping("/api/organizacoes")
public class OrganizacaoController {

    private final OrganizacaoService organizacaoService;

    public OrganizacaoController(OrganizacaoService organizacaoService) {
        this.organizacaoService = organizacaoService;
    }

    @PostMapping
    public ResponseEntity<Organizacao> cadastrar(
            @Valid @RequestBody CriarOrganizacaoRequest request) {

        Organizacao organizacao = organizacaoService.cadastrar(request);

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(organizacao);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Organizacao> buscarPorId(@PathVariable Long id) {
        Organizacao organizacao = organizacaoService.buscarPorId(id);

        return ResponseEntity.ok(organizacao);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Organizacao> atualizar(
            @PathVariable Long id,
            @Valid @RequestBody CriarOrganizacaoRequest request
    ) {
        Organizacao organizacao = organizacaoService.atualizar(id, request);

        return ResponseEntity.ok(organizacao);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> excluir(@PathVariable Long id) {
        organizacaoService.excluir(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping
    public ResponseEntity<List<Organizacao>> buscarComFiltros(
            @RequestParam(required = false) String nome,
            @RequestParam(required = false) String tipo) {

        List<Organizacao> organizacoes =
                organizacaoService.buscarComFiltros(nome, tipo);

        return ResponseEntity.ok(organizacoes);
    }
}
