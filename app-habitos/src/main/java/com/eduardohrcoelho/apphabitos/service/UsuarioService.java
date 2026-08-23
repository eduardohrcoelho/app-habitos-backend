package com.eduardohrcoelho.apphabitos.service;

import com.eduardohrcoelho.apphabitos.model.Usuario;
import com.eduardohrcoelho.apphabitos.repository.UsuarioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class UsuarioService {

    @Autowired
    private UsuarioRepository usuarioRepository;

    public Usuario cadastrarUsuario(Usuario novoUsuario){
        // Regra de negócio: verificar se o email já está em uso
        Optional<Usuario> usuarioExistente = usuarioRepository.findByEmail(novoUsuario.getEmail());

        if(usuarioExistente.isPresent()){
            throw new RuntimeException("Já existe um usuário cadastrado com este e-mail.");
        }

        // Se o e-mail estiver livre, manda o Repository salvar no banco
        return usuarioRepository.save(novoUsuario);
    }

}
