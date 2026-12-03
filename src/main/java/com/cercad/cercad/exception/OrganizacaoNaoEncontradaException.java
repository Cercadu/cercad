package com.cercad.cercad.exception;

public class OrganizacaoNaoEncontradaException extends RuntimeException {

    public OrganizacaoNaoEncontradaException(Long id) {
        super("Organização não encontrada para o ID: " + id);
    }
}