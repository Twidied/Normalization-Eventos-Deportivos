# 🏋️‍♂️ Normalización de Base de Datos  
## Gestión de Entrenamientos y Eventos Deportivos  

Este proyecto implementa una **base de datos normalizada** (hasta la **3FN**) para un **club de fútbol amateur**, con el fin de gestionar entrenamientos, jugadores, sedes y eventos deportivos.  

El sistema busca garantizar la **integridad y organización** de los datos, evitando redundancias y representando adecuadamente las relaciones entre jugadores, programas, eventos, patrocinadores y voluntarios.  

---

## ⚽ Objetivos  
- Registrar jugadores, programas y sesiones de entrenamiento.  
- Controlar asistencia y rendimiento individual.  
- Organizar eventos deportivos y sus sedes.  
- Vincular jugadores, patrocinadores y voluntarios a los eventos.  
- Mantener relaciones claras mediante claves foráneas y tablas intermedias (N–M).  

---

## 🧩 Estructura Principal de Tablas  
- **jugadores:** datos personales.  
- **programas_entrenamiento:** información de programas.  
- **jugadores_programas:** relación N–M entre jugadores y programas.  
- **sesiones_entrenamiento:** calendario y tipo de sesiones.  
- **rendimiento_jugador:** métricas de desempeño.  
- **sedes:** ubicación y capacidad de canchas.  
- **eventos_deportivos:** información general de torneos o partidos.  
- **participaciones_evento:** jugadores y resultados.  
- **patrocinadores:** entidades colaboradoras.  
- **voluntarios:** personal de apoyo en eventos.  

---

## 🗃️ Normalización  
La base cumple con la **Tercera Forma Normal (3FN)**:  
- Sin redundancias.  
- Dependencias solo de la clave primaria.  
- Relaciones bien definidas.  

---

## 📄 Rúbrica (Resumen)  
| Criterio | Ponderación |
|-----------|-------------|
| Entidades y Atributos | 35 % |
| Relaciones y Cardinalidades | 20 % |
| Normalización (3FN) | 20 % |
| Diagrama ER (StarUML) | 25 % |

---

## 👨🏻‍💻 Hecho por  
**Diego Díaz**  
📚 Taller de Normalización — 2025  
