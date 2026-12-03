package com.utp.backend;

import java.util.List;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/alumnos")
public class AlumnoController {
    private final AlumnoRepository repository;

    public AlumnoController(AlumnoRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public List<Alumno> listar() {
        return repository.findAll(Sort.by("id"));
    }
}
