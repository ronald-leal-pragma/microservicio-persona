package com.pragma.persona.domain.ports.out;

import com.pragma.persona.domain.models.Persona;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

public interface IPersonaPersistencePort {
    Mono<Persona> savePersona(Persona persona);
    Mono<Persona> findById(Long id);
    Mono<Persona> findByEmail(String email);
    Mono<Persona> findByDocumento(String documento);
    Flux<Persona> findAll();
}
