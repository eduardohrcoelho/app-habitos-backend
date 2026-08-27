package com.eduardohrcoelho.apphabitos.controller;

import com.eduardohrcoelho.apphabitos.model.Usuario;
import com.eduardohrcoelho.apphabitos.service.UsuarioService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

public class UsuarioController {

    @Autowired
    private UsuarioService usuarioService;

    // Método para cadastrar
    @PostMapping
    public ResponseEntity<Usuario> cadastrar(@RequestBody Usuario novoUsuario){
        Usuario usuarioSalvo = usuarioService.cadastrarUsuario(novoUsuario);

        return ResponseEntity.status(HttpStatus.CREATED).body(usuarioSalvo);
    }

}
