# Ballerina

Proyectos en **Ballerina**, un lenguaje de programación open-source que compila a bytecode Java y se ejecuta sobre la JVM.

Usa el framework de pruebas integrado `ballerina/test` con anotaciones (`@test:Config`) y descubrimiento automático de tests via `bal test`.

---

## 📂 Módulos / Modules

| Módulo | Descripción |
|--------|-------------|
| [`core/foundations/`](core/foundations/) | **Fase 0 — Fundamentos**: `hello_world`, `hello_user`, `calculator`, `numbers` |
| [`core/algorithms/`](core/algorithms/) | **Fase 1 — Algoritmos Puros**: `naive_sort`, `data_structures_basics`, `data_structures_advanced`, `efficient_sort`, `distributed_sort` |

---

### ▶️ Comenzar / Getting Started

```bash
# Hello, World!
cd core/foundations/helloworld && bal run hello_world.bal

# Hello, User!
cd core/foundations/hellouser && bal run hello_user.bal

# Calculator Tests
cd core/foundations/unit_test/calculator && bal test

# Numbers Tests
cd core/foundations/numbers && bal test

# Naive Sort Tests
cd core/algorithms/naive_sort && bal test

# Data Structures Basics Tests
cd core/algorithms/data_structures_basics && bal test

# Data Structures Advanced Tests
cd core/algorithms/data_structures_advanced && bal test

# Efficient Sort Tests
cd core/algorithms/efficient_sort && bal test

# Distributed Sort Tests
cd core/algorithms/distributed_sort && bal test
```

---

### 📦 Requisitos / Requirements

| Herramienta | Instalación |
|-------------|-------------|
| [Ballerina](https://ballerina.io/downloads/) | `winget install Ballerina.Ballerina` (Windows) / Descargar desde ballerina.io (Linux/macOS) |

```bash
# Verificar instalación
bal version
```

---

---

### 🌐 Otras implementaciones / Other implementations

Este proyecto también está implementado en otros lenguajes. Explora el [repositorio principal](https://github.com/yorche3/programming_languages) para ver todas las versiones.

---

*🌐 [github.com/yorche3/programming_languages](https://github.com/yorche3/programming_languages) · [GitHub Pages](https://yorche3.github.io/programming_languages/)*