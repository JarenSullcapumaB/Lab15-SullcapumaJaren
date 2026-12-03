import { Component, inject, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';

interface Alumno { id: number; nombre: string; carrera: string; }

@Component({
  selector: 'app-root',
  standalone: true,
  template: `
    <main>
      <h1>Listado de alumnos</h1>
      <p>{{ estado() }}</p>
      <table>
        <thead>
          <tr><th>ID</th><th>Nombre</th><th>Carrera</th></tr>
        </thead>
        <tbody>
          @for (a of alumnos(); track a.id) {
            <tr>
              <td>{{a.id}}</td>
              <td>{{a.nombre}}</td>
              <td>{{a.carrera}}</td>
            </tr>
          }
        </tbody>
      </table>
    </main>
  `
})
export class AppComponent {
  alumnos = signal<Alumno[]>([]);
  estado = signal('Cargando...');

  constructor() {
    inject(HttpClient).get<Alumno[]>('/api/alumnos').subscribe({
      next: datos => {
        this.alumnos.set(datos);
        this.estado.set(`${datos.length} alumnos`);
      },
      error: () => this.estado.set('No se pudo consultar la API')
    });
  }
}
