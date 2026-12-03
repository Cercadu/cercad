package com.cercad.cercad.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;


@RestController
public class StatusController {

    @GetMapping("/api/status")
    public String verificaStatus() {
        return "Cercad api funcionando!";
    }
}
