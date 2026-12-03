package com.utp.backend;

import jakarta.persistence.*;

@Entity
@Table(name = "alumnos")
public class Alumno {
    @Id
    private Long id;
    private String nombre;
    private String carrera;

    protected Alumno() {} // Requerido por JPA

    public Long getId() { return id; }
    public String getNombre() { return nombre; }
    public String getCarrera() { return carrera; }
}
