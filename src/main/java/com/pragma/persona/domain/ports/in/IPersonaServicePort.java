package com.pragma.persona.domain.ports.in;

import com.pragma.persona.domain.models.Persona;
import reactor.core.publisher.Mono;
import reactor.core.publisher.Flux;

public interface IPersonaServicePort {
    Mono<Persona> createPersona(Persona persona);
    Mono<Persona> getPersonaById(Long id);
    Mono<Persona> getPersonaByEmail(String email);
    Mono<Persona> getPersonaByDocumento(String documento);
    Flux<Persona> getAllPersonas();
}
