package com.cercad.cercad.repository;

import com.cercad.cercad.model.Organizacao;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface OrganizacaoRepository extends JpaRepository<Organizacao, Long> {

    @Query("""
        SELECT o
        FROM Organizacao o
        WHERE (:nome IS NULL OR :nome = ''
            OR LOWER(o.nome) LIKE LOWER(CONCAT('%', :nome, '%')))
        AND (:tipo IS NULL OR :tipo = ''
            OR o.tipo = :tipo)
        ORDER BY o.nome
        """)
    List<Organizacao> buscarComFiltros(
            @Param("nome") String nome,
            @Param("tipo") String tipo
    );
}
